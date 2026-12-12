//! X6b instrumentation (research copy only, not part of the code base):
//! cell excision of tops against the middle-out chunk order.
#![allow(clippy::all, clippy::pedantic, missing_docs)]

use super::*;
use crate::midout::arith::{NL, U384};

/// Per-top excision data.
#[derive(Clone, Debug, Default)]
pub struct TopX {
    /// Bit e set: every n of the top with digit f0 − 1 equal to e lies in a dead piece (or none is in the top).
    pub dead3: u128,
    /// Dead runs (merged dead pieces) as inclusive offsets from p·b^f0.
    pub runs: Vec<(u128, u128)>,
    pub pieces: u32,
    /// Distinct cell boundaries inside the top (n² and n³ together).
    pub bnd: u32,
    /// Boundaries between a dead and a live piece (the evaluations an implementation needs).
    pub trans: u32,
    /// Number of n in dead pieces.
    pub dead_n: u128,
    pub width: u128,
    /// Digit values with at least one dead n.
    pub pdead3: u128,
}

pub fn pow_e(n: u128, e: u32) -> U384 {
    let x = U384::from_u128(n);
    let s = x.mul(&x);
    if e == 2 { s } else { s.mul(&x) }
}

/// Digit `pos` of `x` in base `b`.
pub fn digit_at(x: &U384, pos: u32, b: u32) -> u32 {
    if b.is_power_of_two() {
        let lb = b.trailing_zeros();
        let sh = lb * pos;
        let limb = (sh / 64) as usize;
        let off = sh % 64;
        if limb >= NL {
            return 0;
        }
        let mut v = x.0[limb] >> off;
        if off + lb > 64 && limb + 1 < NL {
            v |= x.0[limb + 1] << (64 - off);
        }
        (v & u64::from(b - 1)) as u32
    } else {
        let mut y = *x;
        for _ in 0..pos {
            y.divrem_small(u64::from(b));
        }
        y.divrem_small(u64::from(b)) as u32
    }
}

/// Certificate of [a, c] at positions >= kpos with the break positions: (mask, [break of n², break of n³]).
/// A break is the highest position (>= kpos) where the two ends differ; None if the power's length
/// changes or every position >= kpos is constant. Same rule as `top_cert_split`.
pub fn cert_breaks<M: Mask>(base: &Base, a: u128, c: u128, kpos: u32) -> Option<(M, [Option<(u32, u32, u32)>; 2])> {
    let b = u64::from(base.b);
    let mut mask = M::default();
    let mut br = [None, None];
    for (i, e) in [2u32, 3].into_iter().enumerate() {
        let (dp, dq) = (pow_e(a, e).digits(b), pow_e(c, e).digits(b));
        if dp.len() != dq.len() {
            continue;
        }
        let mut j = dp.len();
        while j > kpos as usize {
            j -= 1;
            if dp[j] != dq[j] {
                br[i] = Some((j as u32, u32::from(dp[j]), u32::from(dq[j])));
                break;
            }
            let bit = M::bit(u32::from(dp[j]));
            if !(mask & bit).is_zero() {
                return None;
            }
            mask |= bit;
        }
    }
    Some((mask, br))
}

/// Cell pieces of one certified top [lo, hi] (shape `sh`).
pub fn analyze_top<M: Mask>(base: &Base, sh: Shape, lo: u128, hi: u128) -> TopX {
    let b = base.b;
    let wf = base.pw[sh.f0 as usize];
    let p0 = (lo / wf) * wf;
    let (mask, br) = cert_breaks::<M>(base, lo, hi, sh.k).expect("certified top");
    // boundaries: (n, power index)
    let mut bnds: Vec<(u128, usize)> = Vec::new();
    let mut d0 = [0u32; 2];
    for (i, e) in [2u32, 3].into_iter().enumerate() {
        if let Some((j, da, dc)) = br[i] {
            d0[i] = da;
            for v in da + 1..=dc {
                // smallest n in (lo, hi] with digit_j(n^e) >= v
                let (mut l, mut h) = (lo, hi);
                while l < h {
                    let mid = l + (h - l) / 2;
                    if digit_at(&pow_e(mid, e), j, b) >= v {
                        h = mid;
                    } else {
                        l = mid + 1;
                    }
                }
                bnds.push((l, i));
            }
        }
    }
    bnds.sort_unstable();
    let mut starts: Vec<u128> = vec![lo];
    for &(n, _) in &bnds {
        if *starts.last().unwrap() != n {
            starts.push(n);
        }
    }
    let has = |d: u32| !(mask & M::bit(d)).is_zero();
    let mut tx = TopX { width: hi - lo + 1, pieces: starts.len() as u32, bnd: (starts.len() - 1) as u32, ..Default::default() };
    let mut cur = d0;
    let mut bi = 0;
    let mut prev_dead: Option<bool> = None;
    for (pi, &s) in starts.iter().enumerate() {
        while bi < bnds.len() && bnds[bi].0 <= s {
            cur[bnds[bi].1] += 1;
            bi += 1;
        }
        let t = if pi + 1 < starts.len() { starts[pi + 1] - 1 } else { hi };
        let mut dead = false;
        if br[0].is_some() && has(cur[0]) {
            dead = true;
        }
        if br[1].is_some() && has(cur[1]) {
            dead = true;
        }
        if br[0].is_some() && br[1].is_some() && cur[0] == cur[1] {
            dead = true;
        }
        if let Some(pd) = prev_dead {
            if pd != dead {
                tx.trans += 1;
            }
        }
        if dead {
            tx.dead_n += t - s + 1;
            match (prev_dead, tx.runs.last_mut()) {
                (Some(true), Some(r)) => r.1 = t - p0,
                _ => tx.runs.push((s - p0, t - p0)),
            }
        }
        prev_dead = Some(dead);
    }
    // digit resolution
    let w3 = base.pw[(sh.f0 - 1) as usize];
    for e in 0..u128::from(b) {
        let (a, z) = ((p0 + e * w3).max(lo), (p0 + (e + 1) * w3 - 1).min(hi));
        let dead = if a > z {
            true
        } else {
            in_runs(&tx.runs, a - p0, z - p0)
        };
        if dead {
            tx.dead3 |= 1u128 << e;
        }
        if a <= z {
            let i = tx.runs.partition_point(|r| r.1 < a - p0);
            if i < tx.runs.len() && tx.runs[i].0 <= z - p0 {
                tx.pdead3 |= 1u128 << e;
            }
        }
    }
    tx
}

/// Whether [a, z] (offsets) lies inside one dead run (runs are merged, so inside the union).
pub fn in_runs(runs: &[(u128, u128)], a: u128, z: u128) -> bool {
    let i = runs.partition_point(|r| r.1 < a);
    i < runs.len() && runs[i].0 <= a && runs[i].1 >= z
}

/// Independent per-n check: digit (break) of n² and n³ below the top's certificate repeats.
pub fn dead_direct(base: &Base, sh: Shape, n: u128) -> bool {
    let b = u64::from(base.b);
    let w = base.pw[sh.f0 as usize];
    let p = n / w;
    let (a, c) = ((p * w).max(base.start), (p * w + w - 1).min(base.end - 1));
    let mut mask = 0u128;
    let mut nd = [None, None];
    for (i, e) in [2u32, 3].into_iter().enumerate() {
        let (dp, dq, dn) = (pow_e(a, e).digits(b), pow_e(c, e).digits(b), pow_e(n, e).digits(b));
        if dp.len() != dq.len() {
            continue;
        }
        for j in (sh.k as usize..dp.len()).rev() {
            if dp[j] != dq[j] {
                nd[i] = Some(dn[j]);
                break;
            }
            mask |= 1u128 << dp[j];
        }
    }
    let rep = |d: Option<u8>| d.is_some_and(|d| mask >> d & 1 == 1);
    rep(nd[0]) || rep(nd[1]) || (nd[0].is_some() && nd[0] == nd[1])
}

/// Orders of a class bucket.
#[derive(Clone, Copy, Debug)]
pub enum Order {
    /// Today's: key (descending), ties by r.
    Key,
    /// (digit f0 − 1 of m div g, key).
    Dig(u32),
    /// m itself.
    M,
    /// (top `bits` bits of the key, digit div g, key).
    KHD(u32, u32),
}

pub const ORDERS: &[Order] = &[
    Order::Key,
    Order::Dig(1),
    Order::Dig(4),
    Order::Dig(16),
    Order::M,
    Order::KHD(1, 1),
    Order::KHD(2, 1),
    Order::KHD(3, 1),
    Order::KHD(4, 1),
    Order::KHD(5, 1),
    Order::KHD(6, 1),
    Order::KHD(7, 1),
    Order::KHD(3, 4),
    Order::KHD(4, 4),
    Order::KHD(5, 4),
];

/// Whether every offset of `ms` (sorted) lies in a dead run.
pub fn all_in_runs(ms: &[u128], runs: &[(u128, u128)]) -> bool {
    let mut j = 0;
    for &x in ms {
        while j < runs.len() && runs[j].1 < x {
            j += 1;
        }
        if j == runs.len() || runs[j].0 > x {
            return false;
        }
    }
    true
}

#[derive(Clone, Copy, Debug, Default)]
pub struct VCount {
    pub chunks: u64,
    pub flat: u64,
    /// Kept by the common-mask skip alone (no excision).
    pub kept_plain: u64,
    /// Kept with the digit-resolution dead-chunk skip and the common-mask skip.
    pub kept: u64,
    /// Kept with piece resolution (exact runs; Order::M only meaningful).
    pub kept_piece: u64,
}

impl VCount {
    fn add(&mut self, o: &VCount) {
        self.chunks += o.chunks;
        self.flat += o.flat;
        self.kept_plain += o.kept_plain;
        self.kept += o.kept;
        self.kept_piece += o.kept_piece;
    }
}

#[derive(Clone, Debug, Default)]
pub struct XSlice {
    pub cn: Counts,
    pub v: Vec<VCount>,
    pub tops: u64,
    pub pieces: u64,
    pub bnd: u64,
    pub trans: u64,
    pub dead_n: u128,
    pub width_n: u128,
    pub dead3_digits: u64,
    /// Kept probes per top (today), summed, for the per-top distribution: (kept today, kept Dig(1)) per top.
    pub per_top: Vec<(u32, u32, u32)>,
    /// Exactness (when checked): survivors today, word-level (ii), bit-level (ii), removed n failing dead_direct.
    pub surv_i: u64,
    pub surv_ii_word: u64,
    pub surv_ii_bit: u64,
    pub removed_not_dead: u64,
    pub ii_not_subset: u64,
    pub surv_sum: u128,
    pub dead_direct_in_surv: u64,
    pub nice: Vec<u128>,
    pub seen_ii: u64,
    pub seen_ii_sum: u128,
}

/// One slice: today's join counts plus every order's kept probes; `check`: survivor sets.
pub fn x_slice<M: Mask>(base: &Base, sh: Shape, pip: u128, threads: usize, check: bool) -> XSlice {
    let mut cn = Counts::default();
    let sj = SliceSetup::<M>::new(base, sh, pip, threads, &mut cn);
    let b = base.b as usize;
    // key per parent (same rule as SliceSetup::new)
    let digit_count = |it: &mut dyn Iterator<Item = M>| -> Vec<u64> {
        let mut f = vec![0u64; b];
        for mut x in it {
            while !x.is_zero() {
                f[x.trailing_zeros() as usize] += 1;
                x = x.clear_lowest();
            }
        }
        f
    };
    let fp = digit_count(&mut sj.ps.iter().map(|p| p.mask));
    let ft = digit_count(&mut sj.tops_by_d.iter().flatten().map(|t| t.mask));
    let rank = key_digits(base.b, &fp, &ft);
    let keys: Vec<u8> = sj
        .ps
        .iter()
        .map(|p| {
            let mut kk = 0u8;
            for (i, &v) in rank.iter().enumerate() {
                kk |= u8::from(!(p.mask & M::bit(v)).is_zero()) << (7 - i);
            }
            kk
        })
        .collect();
    // sanity: ps is sorted by (cls, 255 - key)
    for i in 1..sj.ps.len() {
        assert!((sj.ps[i - 1].cls, 255 - keys[i - 1]) <= (sj.ps[i].cls, 255 - keys[i]), "parent order");
    }
    // per-top excision data
    let tx: Vec<Vec<TopX>> = par_map(threads, b, |d| {
        sj.tops_by_d[d].iter().map(|t| analyze_top::<M>(base, sh, t.lo, t.hi)).collect()
    });
    let mut xs = XSlice { v: vec![VCount::default(); ORDERS.len()], ..Default::default() };
    for v in &tx {
        for t in v {
            xs.tops += 1;
            xs.pieces += u64::from(t.pieces);
            xs.bnd += u64::from(t.bnd);
            xs.trans += u64::from(t.trans);
            xs.dead_n += t.dead_n;
            xs.width_n += t.width;
            xs.dead3_digits += u64::from(t.dead3.count_ones());
        }
    }
    let m = sj.m;
    let parts = par_map(threads, m, |c| x_class(&sj, &keys, &tx, c, check));
    // per-top kept accumulators
    let mut pt: Vec<Vec<(u32, u32, u32)>> = tx.iter().map(|v| vec![(0, 0, 0); v.len()]).collect();
    for p in parts {
        cn.add(&p.cn);
        for (a, o) in xs.v.iter_mut().zip(&p.v) {
            a.add(o);
        }
        for (d, ti, a, bb, cc) in p.per_top {
            pt[d][ti].0 += a;
            pt[d][ti].1 += bb;
            pt[d][ti].2 += cc;
        }
        xs.surv_i += p.surv_i;
        xs.surv_ii_word += p.surv_ii_word;
        xs.surv_ii_bit += p.surv_ii_bit;
        xs.removed_not_dead += p.removed_not_dead;
        xs.ii_not_subset += p.ii_not_subset;
        xs.surv_sum = xs.surv_sum.wrapping_add(p.surv_sum);
        xs.dead_direct_in_surv += p.dead_direct_in_surv;
        xs.nice.extend(p.nice);
        xs.seen_ii += p.seen_ii;
        xs.seen_ii_sum = xs.seen_ii_sum.wrapping_add(p.seen_ii_sum);
    }
    xs.per_top = pt.into_iter().flatten().collect();
    xs.cn = cn;
    xs
}


struct ClassOut {
    cn: Counts,
    v: Vec<VCount>,
    per_top: Vec<(usize, usize, u32, u32, u32)>,
    surv_i: u64,
    surv_ii_word: u64,
    surv_ii_bit: u64,
    removed_not_dead: u64,
    ii_not_subset: u64,
    surv_sum: u128,
    dead_direct_in_surv: u64,
    nice: Vec<u128>,
    seen_ii: u64,
    seen_ii_sum: u128,
}

fn x_class<M: Mask>(sj: &SliceSetup<M>, keys: &[u8], tx: &[Vec<TopX>], c: usize, check: bool) -> ClassOut {
    let base = sj.base;
    let sh = sj.sh;
    let b = base.b as usize;
    let m = sj.m;
    let wf = base.pw[sh.f0 as usize];
    let w3 = base.pw[(sh.f0 - 1) as usize];
    let bk1 = base.pw[(sh.k - 1) as usize];
    let bkk = base.pw[sh.k as usize];
    let mut out = ClassOut {
        cn: Counts::default(),
        v: vec![VCount::default(); ORDERS.len()],
        per_top: Vec::new(),
        surv_i: 0,
        surv_ii_word: 0,
        surv_ii_bit: 0,
        removed_not_dead: 0,
        ii_not_subset: 0,
        surv_sum: 0,
        dead_direct_in_surv: 0,
        nice: Vec::new(),
        seen_ii: 0,
        seen_ii_sum: 0,
    };
    let mut ptk: std::collections::HashMap<(usize, usize), (u32, u32, u32)> = std::collections::HashMap::new();
    let mut probes: Vec<usize> = Vec::new();
    let mut cm: Vec<M> = Vec::new();
    let mut cp: Vec<usize> = Vec::new();
    let mut ord: Vec<usize> = Vec::new();
    for d in 0..b {
        let cc = (c + d) % m;
        probes.clear();
        for &rt in &base.roots {
            let ct = (rt as usize + m - cc) % m;
            probes.extend_from_slice(&sj.tseg[d][ct]);
        }
        cm.clear();
        cp.clear();
        for (p, par) in sj.ps.iter().enumerate().take(sj.pseg[c + 1]).skip(sj.pseg[c]) {
            let x = child_mask(base.b, par, d as u32);
            if !x.is_zero() {
                cm.push(x);
                cp.push(p);
            }
        }
        out.cn.children += cm.len() as u64;
        out.cn.pairs += cm.len() as u64 * probes.len() as u64;
        let nch = cm.len().div_ceil(64);
        out.cn.chunks += nch as u64;
        out.cn.flat += (nch * probes.len()) as u64;
        let tv = &sj.tops_by_d[d];
        let txd = &tx[d];
        let mof = |i: usize| sj.ps[cp[i]].r % wf;
        let dig = |i: usize| ((sj.ps[cp[i]].r % wf) / w3) as u32;
        for (vi, &o) in ORDERS.iter().enumerate() {
            ord.clear();
            ord.extend(0..cm.len());
            match o {
                Order::Key => {}
                Order::Dig(g) => ord.sort_by_key(|&i| dig(i) / g),
                Order::M => ord.sort_by_key(|&i| mof(i)),
                Order::KHD(bits, g) => ord.sort_by_key(|&i| ((255 - keys[cp[i]]) >> (8 - bits), dig(i) / g)),
            }
            let vc = &mut out.v[vi];
            vc.chunks += nch as u64;
            vc.flat += (nch * probes.len()) as u64;
            let mut sl = vec![0u64; b];
            for qi in 0..nch {
                let n0 = qi * 64;
                let n = (cm.len() - n0).min(64);
                let mut common = !M::default();
                let mut digs = 0u128;
                let (mut mmin, mut mmax) = (u128::MAX, 0u128);
                for &i in &ord[n0..n0 + n] {
                    common &= cm[i];
                    digs |= 1u128 << dig(i);
                    let mm = mof(i);
                    mmin = mmin.min(mm);
                    mmax = mmax.max(mm);
                }
                let mut ms: Vec<u128> = ord[n0..n0 + n].iter().map(|&i| mof(i)).collect();
                ms.sort_unstable();
                let _ = (mmin, mmax);
                let do_check = check && matches!(o, Order::Key | Order::Dig(1));
                if do_check {
                    sl.fill(0);
                    for (bit, &i) in ord[n0..n0 + n].iter().enumerate() {
                        let mut y = cm[i];
                        while !y.is_zero() {
                            sl[y.trailing_zeros() as usize] |= 1u64 << bit;
                            y = y.clear_lowest();
                        }
                    }
                }
                let valid: u64 = if n == 64 { !0 } else { (1u64 << n) - 1 };
                for &ti in &probes {
                    let tp = &tv[ti];
                    let t = &txd[ti];
                    let plain = (common & tp.mask).is_zero();
                    let dead = digs & !t.dead3 == 0;
                    let dead_piece = dead || (digs & !t.pdead3 == 0 && all_in_runs(&ms, &t.runs));
                    if plain {
                        vc.kept_plain += 1;
                        if !dead {
                            vc.kept += 1;
                        }
                        if !dead_piece {
                            vc.kept_piece += 1;
                        }
                    }
                    if matches!(o, Order::Key) && plain {
                        ptk.entry((d, ti)).or_default().0 += 1;
                    }
                    if matches!(o, Order::Dig(1)) && plain && !dead {
                        ptk.entry((d, ti)).or_default().1 += 1;
                    }
                    if matches!(o, Order::KHD(4, 1)) && plain && !dead {
                        ptk.entry((d, ti)).or_default().2 += 1;
                    }
                    if do_check && plain {
                        let mut acc = 0u64;
                        let mut y = tp.mask;
                        while !y.is_zero() {
                            acc |= sl[y.trailing_zeros() as usize];
                            y = y.clear_lowest();
                        }
                        let mut w = !acc & valid;
                        let word_skipped = matches!(o, Order::Dig(1)) && dead;
                        while w != 0 {
                            let bit = w.trailing_zeros() as usize;
                            let i = ord[n0 + bit];
                            let nn = tp.h * bkk + d as u128 * bk1 + sj.ps[cp[i]].r;
                            w &= w - 1;
                            if nn < tp.lo || nn > tp.hi {
                                continue;
                            }
                            match o {
                                Order::Key => {
                                    out.surv_i += 1;
                                    out.surv_sum = out.surv_sum.wrapping_add(nn);
                                    // nice numbers in today's survivors (full check of all of them)
                                    if super::super::arith::unique_digits(nn, base.b).1 {
                                        out.nice.push(nn);
                                    }
                                }
                                _ => {
                                    // (ii): word-level skip, then bit-level excision at digit resolution
                                    out.seen_ii += 1;
                                    out.seen_ii_sum = out.seen_ii_sum.wrapping_add(nn);
                                    if word_skipped {
                                        // removed at word level: must be dead
                                        if !dead_direct(base, sh, nn) {
                                            out.removed_not_dead += 1;
                                        }
                                        continue;
                                    }
                                    out.surv_ii_word += 1;
                                    if t.dead3 >> dig(i) & 1 == 1 {
                                        if !dead_direct(base, sh, nn) {
                                            out.removed_not_dead += 1;
                                        }
                                        continue;
                                    }
                                    out.surv_ii_bit += 1;
                                }
                            }
                        }
                    }
                }
            }
        }
        // (ii) survivors are a subset of (i)'s by construction of the same words; check the
        // survivor totals instead: every (i) survivor is seen once under (ii) (kept, or removed and dead).
    }
    for ((d, ti), (a, bb, cc)) in ptk {
        out.per_top.push((d, ti, a, bb, cc));
    }
    out
}

/// Survivors under the Dig(1) order without any excision skip would be the same set as Key's
/// (order independence); `x_slice` with `check` lets the caller compare totals:
/// surv_i == surv_ii_word + removed_word, where removed counts are all dead.
pub fn survivor_set_bucketwise<M: Mask>(
    base: &Base,
    sh: Shape,
    pip: u128,
    excise: bool,
) -> Vec<u128> {
    // a full survivor list of the slice, order Dig(1), with bit-level excision at digit resolution if `excise`
    let mut cn = Counts::default();
    let sj = SliceSetup::<M>::new(base, sh, pip, 1, &mut cn);
    let b = base.b as usize;
    let m = sj.m;
    let wf = base.pw[sh.f0 as usize];
    let w3 = base.pw[(sh.f0 - 1) as usize];
    let bk1 = base.pw[(sh.k - 1) as usize];
    let bkk = base.pw[sh.k as usize];
    let tx: Vec<Vec<TopX>> =
        (0..b).map(|d| sj.tops_by_d[d].iter().map(|t| analyze_top::<M>(base, sh, t.lo, t.hi)).collect()).collect();
    let mut out = Vec::new();
    for c in 0..m {
        for d in 0..b {
            let cc = (c + d) % m;
            let mut probes = Vec::new();
            for &rt in &base.roots {
                let ct = (rt as usize + m - cc) % m;
                probes.extend_from_slice(&sj.tseg[d][ct]);
            }
            let mut ch: Vec<(u32, M, u128)> = Vec::new();
            for par in &sj.ps[sj.pseg[c]..sj.pseg[c + 1]] {
                let x = child_mask(base.b, par, d as u32);
                if !x.is_zero() {
                    ch.push((((par.r % wf) / w3) as u32, x, par.r));
                }
            }
            ch.sort_by_key(|x| x.0);
            for q in ch.chunks(64) {
                let mut common = !M::default();
                let mut digs = 0u128;
                for x in q {
                    common &= x.1;
                    digs |= 1u128 << x.0;
                }
                for &ti in &probes {
                    let tp = &sj.tops_by_d[d][ti];
                    let t = &tx[d][ti];
                    if !(common & tp.mask).is_zero() {
                        continue;
                    }
                    if excise && digs & !t.dead3 == 0 {
                        continue;
                    }
                    for x in q {
                        if !(x.1 & tp.mask).is_zero() {
                            continue;
                        }
                        if excise && t.dead3 >> x.0 & 1 == 1 {
                            continue;
                        }
                        let nn = tp.h * bkk + d as u128 * bk1 + x.2;
                        if nn >= tp.lo && nn <= tp.hi {
                            out.push(nn);
                        }
                    }
                }
            }
        }
    }
    out.sort_unstable();
    out
}
