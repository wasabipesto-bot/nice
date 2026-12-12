//! X6b driver. Modes:
//!   x6b b64 <threads> <check 0|1> <verify 0|1> <pip>...   one line per slice
//!   x6b small <b> <k0> <k1> <q0> <f0> <k>                 exhaustive checks at a small base
use nice_common::midout::arith::unique_digits;
use nice_common::midout::coord::Coord;
use nice_common::midout::cpu::x6b::*;
use nice_common::midout::cpu::*;
use std::collections::{HashMap, HashSet};
use std::time::Instant;

fn main() {
    let a: Vec<String> = std::env::args().collect();
    match a[1].as_str() {
        "b64" => b64(&a[2..]),
        "small" => small(&a[2..]),
        _ => panic!("mode"),
    }
}

fn b64(a: &[String]) {
    let threads: usize = a[0].parse().unwrap();
    let check = a[1] == "1";
    let verify = a[2] == "1";
    let coord = Coord::for_base(64).unwrap();
    let base = Base::new(&coord);
    let sh = Shape::for_coord(&coord);
    eprintln!("shape {sh:?} range [{}, {}) l {}", base.start, base.end, base.l);
    for p in &a[3..] {
        let pip: u128 = p.parse().unwrap();
        let t0 = Instant::now();
        let xs = x_slice::<u64>(&base, sh, pip, threads, check);
        let tx = t0.elapsed().as_secs_f64();
        let mut line = format!(
            "SLICE pip={pip} secs={tx:.1} tops={} tested={} parents={} children={} chunks={} flat={} pieces={} bnd={} trans={} deadfrac_n={:.4} dead3_per_top={:.2}",
            xs.tops,
            xs.cn.tops_tested,
            xs.cn.parents,
            xs.cn.children,
            xs.cn.chunks,
            xs.cn.flat,
            xs.pieces,
            xs.bnd,
            xs.trans,
            xs.dead_n as f64 / xs.width_n as f64,
            xs.dead3_digits as f64 / xs.tops as f64
        );
        for (o, v) in ORDERS.iter().zip(&xs.v) {
            line += &format!(" | {o:?}: plain={} kept={} piece={}", v.kept_plain, v.kept, v.kept_piece);
        }
        // per-top distributions: kept today per top, and ratio today / variant for tops with kept today > 0
        let mut k0: Vec<u32> = xs.per_top.iter().map(|x| x.0).collect();
        k0.sort_unstable();
        if !k0.is_empty() {
            let q = |f: f64| k0[((k0.len() - 1) as f64 * f) as usize];
            line += &format!(" | pertop_kept_today p10={} p50={} p90={} mean={:.1}", q(0.1), q(0.5), q(0.9),
                k0.iter().map(|&x| f64::from(x)).sum::<f64>() / k0.len() as f64);
        }
        line += &format!(" | pertop_sum key={} khd41={} min_key_khd41={}",
            xs.per_top.iter().map(|x| u64::from(x.0)).sum::<u64>(),
            xs.per_top.iter().map(|x| u64::from(x.2)).sum::<u64>(),
            xs.per_top.iter().map(|x| u64::from(x.0.min(x.2))).sum::<u64>());
        for (name, sel) in [("Dig1", 1usize), ("KHD41", 2usize)] {
            let mut r: Vec<f64> = xs
                .per_top
                .iter()
                .filter(|x| x.0 > 0)
                .map(|x| f64::from(x.0) / f64::from((if sel == 1 { x.1 } else { x.2 }).max(1)))
                .collect();
            r.sort_by(|x, y| x.partial_cmp(y).unwrap());
            if !r.is_empty() {
                let q = |f: f64| r[((r.len() - 1) as f64 * f) as usize];
                line += &format!(" | pertop_ratio_{name} p10={:.2} p50={:.2} p90={:.2}", q(0.1), q(0.5), q(0.9));
            }
        }
        if check {
            line += &format!(
                " | CHECK surv_i={} sum_i={} seen_ii={} sum_ii={} surv_ii_word={} surv_ii_bit={} removed_not_dead={} nice={:?}",
                xs.surv_i, xs.surv_sum, xs.seen_ii, xs.seen_ii_sum, xs.surv_ii_word, xs.surv_ii_bit, xs.removed_not_dead, xs.nice
            );
        }
        if verify {
            let t1 = Instant::now();
            let mut cnt = 0u64;
            let mut sum = 0u128;
            let c = slice_join_threads::<u64>(&base, sh, pip, threads, |_, n, _| {
                cnt += 1;
                sum = sum.wrapping_add(n);
            });
            line += &format!(
                " | VERIFY({:.1}s) code: children={} chunks={} flat={} kept={} survivors={} sum={} | match_counts={}",
                t1.elapsed().as_secs_f64(),
                c.children,
                c.chunks,
                c.flat,
                c.kept,
                c.survivors,
                sum,
                c.children == xs.cn.children
                    && c.chunks == xs.cn.chunks
                    && c.flat == xs.cn.flat
                    && c.kept == xs.v[0].kept_plain
                    && c.tops == xs.tops
                    && (!check || (c.survivors == xs.surv_i && sum == xs.surv_sum))
            );
            let _ = cnt;
        }
        println!("{line}");
    }
}

fn small(a: &[String]) {
    let v: Vec<u32> = a.iter().map(|x| x.parse().unwrap()).collect();
    let (b, k0, k1, q0, f0, k) = (v[0], v[1], v[2], v[3], v[4], v[5]);
    let coord = Coord::with_digits(b, k0, k1, q0).unwrap();
    let base = Base::new(&coord);
    let sh = Shape { f0, k };
    let (start, end) = (coord.start(), coord.end());
    // 1. excision soundness and exactness against every n
    let w = base.pw[f0 as usize];
    let w3 = base.pw[(f0 - 1) as usize];
    let mut cache: HashMap<u128, Option<TopX>> = HashMap::new();
    let (mut n_all, mut n_dead, mut n_dead3, mut n_inrun, mut bad_run, mut bad3, mut dead_nice, mut dead_norepeat) =
        (0u64, 0u64, 0u64, 0u64, 0u64, 0u64, 0u64, 0u64);
    let mut nice = Vec::new();
    for n in start..end {
        n_all += 1;
        let p = n / w;
        let tx = cache.entry(p).or_insert_with(|| {
            let (lo, hi) = ((p * w).max(start), (p * w + w - 1).min(end - 1));
            top_cert::<u64>(&base, lo, hi, k).map(|_| analyze_top::<u64>(&base, sh, lo, hi))
        });
        let (u, isnice) = unique_digits(n, b);
        if isnice {
            nice.push(n);
        }
        let Some(tx) = tx else { continue };
        let off = n - p * w;
        let inrun = in_runs(&tx.runs, off, off);
        let d3 = tx.dead3 >> (off / w3) & 1 == 1;
        let dd = dead_direct(&base, sh, n);
        n_dead += u64::from(dd);
        n_inrun += u64::from(inrun);
        n_dead3 += u64::from(d3);
        if inrun != dd {
            bad_run += 1;
        }
        if d3 && !dd {
            bad3 += 1;
        }
        if dd && isnice {
            dead_nice += 1;
        }
        if dd && u == b {
            dead_norepeat += 1;
        }
    }
    println!(
        "SMALL b={b} shape=({f0},{k}) n={n_all} certified-top n dead_direct={n_dead} in_runs={n_inrun} dead3={n_dead3} | run!=direct: {bad_run} dead3&!direct: {bad3} dead&nice: {dead_nice} dead&no_repeat: {dead_norepeat} | nice={nice:?}"
    );
    // 2. the join with excision against brute force
    let nq = (coord.v_end() - start) / coord.quantum();
    let mut all = Vec::new();
    let mut exc = Vec::new();
    let (mut rnd, mut si, mut sw, mut sb, mut seen) = (0u64, 0u64, 0u64, 0u64, 0u64);
    let mut kept = [0u64; 3];
    for t in 0..nq {
        for pip in sh.slices_of(&coord, t) {
            all.extend(survivor_set_bucketwise::<u64>(&base, sh, pip, false));
            exc.extend(survivor_set_bucketwise::<u64>(&base, sh, pip, true));
            let xs = x_slice::<u64>(&base, sh, pip, 1, true);
            rnd += xs.removed_not_dead;
            si += xs.surv_i;
            sw += xs.surv_ii_word;
            sb += xs.surv_ii_bit;
            seen += xs.seen_ii;
            kept[0] += xs.v[0].kept_plain;
            kept[1] += xs.v[1].kept;
            kept[2] += xs.v[1].kept_plain;
        }
    }
    all.sort_unstable();
    exc.sort_unstable();
    let want: Vec<u128> = (start..end).filter(|&n| q_shape::<u64>(&base, sh, n)).collect();
    let want_exc: Vec<u128> = want
        .iter()
        .copied()
        .filter(|&n| {
            let p = n / w;
            let tx = cache[&p].as_ref().unwrap();
            tx.dead3 >> ((n - p * w) / w3) & 1 == 0
        })
        .collect();
    let exc_set: HashSet<u128> = exc.iter().copied().collect();
    let removed_bad = want.iter().filter(|n| !exc_set.contains(n) && !dead_direct(&base, sh, **n)).count();
    println!(
        "JOIN b={b} survivors(brute)={} join_all={} equal={} | excised join={} equal_to_brute_minus_dead3={} removed_not_dead_direct={removed_bad} | x_slice: surv_i={si} seen_ii={seen} word={sw} bit={sb} removed_not_dead={rnd} | kept Key={} Dig1+dead={} Dig1 plain={}",
        want.len(),
        all.len(),
        all == want,
        exc.len(),
        exc == want_exc,
        kept[0],
        kept[1],
        kept[2]
    );
}
