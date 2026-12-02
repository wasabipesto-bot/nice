//! The audit harness of the middle-out join's device path: a parity sweep
//! of the device against the CPU reference on many real base-64 slices.
//! Tests only (the tiers: `midout` module docs).
//!
//! - tier (a), ordinary: `audit_coord_slices_partition` (CPU);
//! - tier (c), feature `midout-box-tests`: everything else (a CUDA card,
//!   minutes to hours of CPU).
//!
//! Environment of the tier-(c) tests: `AUDIT_SLICES` (comma list of
//! slices, digits 4-8) or `AUDIT_SEED` + `AUDIT_N` (seeded uniform slices
//! over the base); `AUDIT_THREADS` CPU workers (5); `AUDIT_OUT` the
//! JSON-lines file the sweep and the tops scan write (required by them).

use super::*;
#[cfg_attr(
    not(all(feature = "cubecl-cuda", feature = "midout-box-tests")),
    allow(unused_imports)
)]
use crate::midout::cpu::{Base, Counts, parents, slice_join};
#[cfg(feature = "midout-box-tests")]
use std::io::Write;
#[cfg(feature = "midout-box-tests")]
use std::sync::atomic::{AtomicUsize, Ordering};
#[cfg(all(feature = "cubecl-cuda", feature = "midout-box-tests"))]
use std::sync::mpsc;
#[cfg(all(feature = "cubecl-cuda", feature = "midout-box-tests"))]
use std::time::Instant;

#[cfg(feature = "midout-box-tests")]
fn env_u64(k: &str, d: u64) -> u64 {
    std::env::var(k).ok().map_or(d, |s| s.parse().unwrap())
}

fn splitmix(x: &mut u64) -> u64 {
    *x = x.wrapping_add(0x9E37_79B9_7F4A_7C15);
    let mut z = *x;
    z = (z ^ (z >> 30)).wrapping_mul(0xBF58_476D_1CE4_E5B9);
    z = (z ^ (z >> 27)).wrapping_mul(0x94D0_49BB_1331_11EB);
    z ^ (z >> 31)
}

/// The slices of a run: `AUDIT_SLICES`, else `AUDIT_N` seeded by `AUDIT_SEED`.
#[cfg(feature = "midout-box-tests")]
fn audit_slices() -> Vec<u64> {
    if let Ok(s) = std::env::var("AUDIT_SLICES") {
        return s
            .split(',')
            .filter(|x| !x.is_empty())
            .map(|x| x.trim().parse().unwrap())
            .collect();
    }
    let mut st = env_u64("AUDIT_SEED", 20_261_118);
    (0..env_u64("AUDIT_N", 300))
        .map(|_| splitmix(&mut st) & ((1 << 30) - 1))
        .collect()
}

/// An order-independent hash of a set of n (count, wrapping sum, xor of a mix).
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
#[cfg(all(feature = "cubecl-cuda", feature = "midout-box-tests"))]
struct SetHash(u64, u64, u64);

#[cfg(all(feature = "cubecl-cuda", feature = "midout-box-tests"))]
impl SetHash {
    fn add(&mut self, n: u128) {
        let mut x = (n as u64) ^ ((n >> 64) as u64).rotate_left(17);
        let h = splitmix(&mut x);
        self.0 += 1;
        self.1 = self.1.wrapping_add(h);
        self.2 ^= h.rotate_left(29);
    }
}

/// What the CPU reference says about a slice.
#[cfg(all(feature = "cubecl-cuda", feature = "midout-box-tests"))]
struct Ref {
    pip: u64,
    st: SliceTops,
    pass: Vec<u128>,
    all: SetHash,
    cn: Counts,
    cls_max: usize,
    cls_min: usize,
    bucket_max: usize,
    probe_min: u32,
    zero_jobs: u32,
    cpu_s: f64,
}

#[cfg(all(feature = "cubecl-cuda", feature = "midout-box-tests"))]
fn reference(base: &Base, roots: &[u32], pip: u64) -> Ref {
    let t0 = Instant::now();
    let st = slice_tops(pip, roots);
    let mut pass = Vec::new();
    let mut all = SetHash::default();
    let cn = slice_join::<u64>(base, Shape { f0: 4, k: 10 }, u128::from(pip), |_, n, p| {
        all.add(n);
        if p {
            pass.push(n);
        }
    });
    pass.sort_unstable();
    // class sizes (the main kernel's pending parent index is 16 bits) and the device's sort buckets (class, key)
    let ps = parents::<u64>(base, Shape { f0: 4, k: 10 }, u128::from(pip));
    let mut cls = vec![0usize; 63];
    let mut bk = std::collections::HashMap::<u32, usize>::new();
    for p in &ps {
        cls[p.cls as usize] += 1;
        let mut k8 = 0u32;
        for (i, &v) in st.rank.iter().enumerate() {
            k8 |= (((p.mask >> v) & 1) as u32) << (7 - i);
        }
        *bk.entry(p.cls * 256 + (255 - k8)).or_default() += 1;
    }
    let mut probe_min = u32::MAX;
    let mut zero_jobs = 0;
    for c in 0..63u32 {
        for d in 0..64u32 {
            let cc = (c + d) % M;
            let mut n = 0;
            for &r in &ROOTS {
                let ct = (r + M - cc) % M;
                let s = ((d * M + ct) * 2) as usize;
                n += st.tseg[s + 1] - st.tseg[s];
            }
            probe_min = probe_min.min(n);
            zero_jobs += u32::from(n == 0);
        }
    }
    Ref {
        pip,
        cls_max: *cls.iter().max().unwrap(),
        cls_min: *cls.iter().min().unwrap(),
        bucket_max: bk.values().copied().max().unwrap_or(0),
        st,
        pass,
        all,
        cn,
        probe_min,
        zero_jobs,
        cpu_s: t0.elapsed().as_secs_f64(),
    }
}

#[cfg(all(feature = "cubecl-cuda", feature = "midout-box-tests"))]
fn cuda_client() -> cubecl::prelude::ComputeClient<cubecl::cuda::CudaRuntime> {
    match crate::cubecl_backend::CubeclContext::new_cuda(0).expect("a CUDA device") {
        crate::cubecl_backend::CubeclContext::Cuda { client, .. } => client,
        #[allow(unreachable_patterns)]
        crate::cubecl_backend::CubeclContext::Wgpu { .. } => panic!("not CUDA"),
    }
}

/// The parity sweep: for every slice, the device (production kernels, device tops) against the CPU reference:
/// device tops = host tops; the prefiltered list = the reference's, n for n; with the prefilter off (`F_NOPF`), the
/// whole survivor set = the reference's (count and an order-independent hash); children, chunks, flat, survivors,
/// checked equal. One JSON line per slice with the limits' observed values. Fails at the end if any slice differs.
#[cfg(all(feature = "cubecl-cuda", feature = "midout-box-tests"))]
#[test]
#[ignore = "needs CUDA and hours of CPU"]
fn audit_sweep() {
    let pips = audit_slices();
    let threads = env_u64("AUDIT_THREADS", 5) as usize;
    let out_path = std::env::var("AUDIT_OUT").expect("AUDIT_OUT: the JSON-lines file to append to");
    let mut out = std::fs::OpenOptions::new()
        .create(true)
        .append(true)
        .open(&out_path)
        .unwrap();
    let client = cuda_client();
    let gj = GpuJoin::new(client.clone(), Caps::b64(63)).unwrap();
    let mut gn = GpuJoin::new(client, Caps::b64(63)).unwrap();
    gn.set_fault(F_NOPF);
    let coord = Coord::for_base(64).unwrap();
    let base = Base::new(&coord);
    let roots = gj.roots().to_vec();
    let next = AtomicUsize::new(0);
    let (tx, rx) = mpsc::sync_channel::<Ref>(threads);
    let mut bad = Vec::new();
    std::thread::scope(|s| {
        for _ in 0..threads {
            let tx = tx.clone();
            let (next, pips, base, roots) = (&next, &pips, &base, &roots);
            s.spawn(move || {
                loop {
                    let i = next.fetch_add(1, Ordering::Relaxed);
                    if i >= pips.len() {
                        break;
                    }
                    if tx.send(reference(base, roots, pips[i])).is_err() {
                        break;
                    }
                }
            });
        }
        drop(tx);
        let mut k = 0;
        for r in rx {
            k += 1;
            let t0 = Instant::now();
            let pip = r.pip;
            let mut why = Vec::new();
            // production kernels, device tops
            let (dc, mut got, mut tops) = match gj.run_slice_dev(pip, &r.st.rank, usize::MAX) {
                Ok(x) => x,
                Err(e) => {
                    why.push(format!("device error: {e}"));
                    (DevCounts::default(), Vec::new(), Vec::new())
                }
            };
            let mut htops: Vec<(u32, u64)> =
                r.st.thd
                    .iter()
                    .copied()
                    .zip(r.st.tmask.iter().copied())
                    .collect();
            htops.sort_unstable();
            tops.sort_unstable();
            if tops != htops {
                why.push(format!(
                    "tops differ: device {} host {}",
                    tops.len(),
                    htops.len()
                ));
            }
            got.sort_unstable();
            if got != r.pass {
                let gs: std::collections::HashSet<u128> = got.iter().copied().collect();
                let ws: std::collections::HashSet<u128> = r.pass.iter().copied().collect();
                let miss: Vec<u128> = ws.difference(&gs).copied().take(5).collect();
                let extra: Vec<u128> = gs.difference(&ws).copied().take(5).collect();
                why.push(format!(
                    "prefiltered lists differ: device {} cpu {}; missing {miss:?} extra {extra:?}",
                    got.len(),
                    r.pass.len()
                ));
            }
            let cn = &r.cn;
            if (dc.children, dc.chunks, dc.flat, dc.survivors, dc.checked)
                != (cn.children, cn.chunks, cn.flat, cn.survivors, cn.checked)
            {
                why.push(format!(
                    "counts differ: device {:?} cpu {:?}",
                    (dc.children, dc.chunks, dc.flat, dc.survivors, dc.checked),
                    (cn.children, cn.chunks, cn.flat, cn.survivors, cn.checked)
                ));
            }
            // the whole survivor set, prefilter off
            let mut ah = SetHash::default();
            let mut dn = DevCounts::default();
            match gn.run_slice_dev(pip, &r.st.rank, usize::MAX) {
                Ok((d2, all, _)) => {
                    for &n in &all {
                        ah.add(n);
                    }
                    dn = d2;
                }
                Err(e) => why.push(format!("device (no prefilter) error: {e}")),
            }
            if ah != r.all {
                why.push(format!(
                    "survivor sets differ: device {ah:?} cpu {:?}",
                    r.all
                ));
            }
            if dn.checked != cn.survivors {
                why.push(format!(
                    "no-prefilter checked {} != survivors {}",
                    dn.checked, cn.survivors
                ));
            }
            let ok = why.is_empty();
            let line = format!(
                "{{\"pip\":{pip},\"ok\":{ok},\"why\":{:?},\"tops\":{},\"tested\":{},\"maxpop\":{},\"maxprobe\":{},\"probe_min\":{},\"zero_jobs\":{},\"parents\":{},\"cls_max\":{},\"cls_min\":{},\"bucket_max\":{},\"children\":{},\"chunks\":{},\"flat\":{},\"kept_dev\":{},\"kept_cpu\":{},\"survivors\":{},\"checked\":{},\"slabs_max\":{},\"list_max\":{},\"list_max_nopf\":{},\"slabs_max_nopf\":{},\"flat_d_max\":{},\"surv_d_max\":{},\"cpu_s\":{:.1},\"dev_s\":{:.2}}}",
                why.join(" | "),
                r.st.tmask.len(),
                dc.tested,
                r.st.maxpop,
                r.st.maxprobe,
                r.probe_min,
                r.zero_jobs,
                cn.parents,
                r.cls_max,
                r.cls_min,
                r.bucket_max,
                cn.children,
                cn.chunks,
                cn.flat,
                dc.kept,
                cn.kept,
                cn.survivors,
                cn.checked,
                dc.slabs_max,
                dc.list_max,
                dn.list_max,
                dn.slabs_max,
                dc.flat_d_max,
                dc.surv_d_max,
                r.cpu_s,
                t0.elapsed().as_secs_f64()
            );
            writeln!(out, "{line}").unwrap();
            out.flush().unwrap();
            println!(
                "[{k}/{}] slice {pip}: {}",
                pips.len(),
                if ok {
                    "equal".to_string()
                } else {
                    why.join(" | ")
                }
            );
            if !ok {
                bad.push(pip);
            }
        }
    });
    assert!(bad.is_empty(), "slices that differ: {bad:?}");
}

/// The host's tops of many slices only (no join): the distribution of the limits that depend on the tops (tops per
/// slice, popcount, probes per job), to pick the extreme slices for the sweep. One JSON line per slice.
#[cfg(feature = "midout-box-tests")]
#[test]
#[ignore = "minutes of CPU"]
fn audit_tops_scan() {
    let pips = audit_slices();
    let threads = env_u64("AUDIT_THREADS", 5) as usize;
    let out_path = std::env::var("AUDIT_OUT").expect("AUDIT_OUT: the JSON-lines file to write");
    let next = AtomicUsize::new(0);
    let lines = Mutex::new(Vec::new());
    std::thread::scope(|s| {
        for _ in 0..threads {
            s.spawn(|| {
                loop {
                    let i = next.fetch_add(1, Ordering::Relaxed);
                    if i >= pips.len() {
                        break;
                    }
                    let st = slice_tops(pips[i], &[]);
                    let mut pmin = u32::MAX;
                    let mut zero = 0;
                    let mut segmax = 0;
                    for c in 0..63u32 {
                        for d in 0..64u32 {
                            let cc = (c + d) % M;
                            let mut n = 0;
                            for &r in &ROOTS {
                                let ct = (r + M - cc) % M;
                                let s = ((d * M + ct) * 2) as usize;
                                n += st.tseg[s + 1] - st.tseg[s];
                                segmax = segmax.max(st.tseg[s + 1] - st.tseg[s]);
                            }
                            pmin = pmin.min(n);
                            zero += u32::from(n == 0);
                        }
                    }
                    lines.lock().unwrap().push(format!(
                        "{{\"pip\":{},\"tops\":{},\"maxpop\":{},\"maxprobe\":{},\"probe_min\":{pmin},\"zero_jobs\":{zero},\"segmax\":{segmax}}}",
                        st.pip,
                        st.tmask.len(),
                        st.maxpop,
                        st.maxprobe
                    ));
                }
            });
        }
    });
    let mut f = std::fs::File::create(&out_path).unwrap();
    for l in lines.into_inner().unwrap() {
        writeln!(f, "{l}").unwrap();
    }
}

/// The coordinate layer, base 64 and the padded base 65, in every coordinate each knows: the slices of all fields
/// are a partition of the slice keys (digits 4-8: each value in exactly one field t, the value of its digits
/// `[q0, k1)`, and once in it), and every n (the ends of the range, the ends of the padding, random n) lies in the
/// field its v names and in a slice of that field whose units and leads cover it. `fields`: every field (the
/// partition, about two minutes of CPU) or a sample of that many fields (each field's slices distinct and in it);
/// `nn` random n.
fn coord_slices_partition(fields: Option<usize>, nn: usize) {
    for (b, (k0, k1, q0)) in [64u32, 65]
        .into_iter()
        .flat_map(|b| [(4, 8, 5), (4, 9, 6)].map(|d| (b, d)))
    {
        let c = Coord::with_digits(b, k0, k1, q0).unwrap();
        assert!(c.is_known(), "b{b} ({k0}, {k1}, {q0})");
        let sh = Shape::for_coord(&c);
        let bb = u128::from(b);
        // the field's value t of the fixed digits [q0, k1) of x, whose digit 0 is n's digit `lo`
        let fixed = |x: u128, lo: u32| (x / bb.pow(q0 - lo)) % bb.pow(k1 - q0);
        let nkeys = bb.pow(5) as usize;
        let mut seen = vec![
            0u64;
            if fields.is_none() {
                nkeys.div_ceil(64)
            } else {
                0
            }
        ];
        let nt = (c.v_end() - c.start()) / c.quantum();
        assert_eq!(nt, bb.pow(3));
        let mut x = 0x5EED_u64;
        let ts: Vec<u128> = match fields {
            None => (0..nt).collect(),
            Some(k) => [0, nt - 1]
                .into_iter()
                .chain((0..k).map(|_| u128::from(splitmix(&mut x)) % nt))
                .collect(),
        };
        let mut count = 0usize;
        for &t in &ts {
            for p in sh.slices_of(&c, t) {
                assert_eq!(fixed(p, sh.f0), t, "b{b} {c:?}: slice {p} not in field {t}");
                let p = p as usize;
                assert!(p < nkeys);
                if fields.is_none() {
                    assert_eq!((seen[p / 64] >> (p % 64)) & 1, 0, "b{b} slice {p} twice");
                    seen[p / 64] |= 1 << (p % 64);
                }
                count += 1;
            }
            if fields.is_some() {
                // within the field: distinct, and a field's share of the keys
                let mut v: Vec<u128> = sh.slices_of(&c, t).collect();
                v.sort_unstable();
                v.dedup();
                assert_eq!(v.len(), nkeys / nt as usize, "b{b} field {t}");
            }
        }
        if fields.is_none() {
            assert_eq!(count, nkeys, "b{b}: slices of all fields");
        }
        let mut ns = vec![c.start(), c.start() + 1, c.end() - 1, c.end() - 2];
        for _ in 0..nn {
            let r = u128::from(splitmix(&mut x)) << 64 | u128::from(splitmix(&mut x));
            ns.push(c.start() + r % (c.end() - c.start()));
        }
        let (lead_lo, lead_hi) = (c.start() / bb.pow(10), (c.end() - 1) / bb.pow(10));
        for n in ns {
            let v = c.v_of_n(n);
            assert_eq!(c.n_of_v(v), Some(n));
            let t = (v - c.start()) / c.quantum();
            assert_eq!(
                c.field_digits(c.start() + t * c.quantum(), c.quantum())
                    .unwrap(),
                t..t + 1
            );
            assert_eq!(fixed(n, 0), t, "b{b} n {n}: field digits");
            let pip = (n / bb.pow(4)) % bb.pow(5);
            assert!(
                sh.slices_of(&c, t).any(|p| p == pip),
                "b{b} n {n}: slice not in its field"
            );
            // inside the slice: unit d = digit 9 < b, lead h = n div b^10 in the leads the tops enumerate
            let h = n / bb.pow(10);
            assert!(h >= lead_lo && h <= lead_hi);
            if b == 64 {
                assert!(
                    (H_LO as u128..H_HI as u128).contains(&h),
                    "b64 n {n}: lead {h} outside the device's"
                );
            }
        }
    }
}

/// Tier (a): [`coord_slices_partition`] on 16 fields per coordinate (and both range ends) and 2,000 n.
#[test]
fn coord_slices_partition_sampled() {
    coord_slices_partition(Some(16), 2_000);
}

/// Tier (c): [`coord_slices_partition`] on every field and 200,000 n (about two minutes of CPU).
#[cfg(feature = "midout-box-tests")]
#[test]
#[ignore = "minutes of CPU"]
fn audit_coord_slices_partition() {
    coord_slices_partition(None, 200_000);
}
