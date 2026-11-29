//! Audit harness (scratch branch `aud/mo-brute-real`, not for merging): runs
//! the CPU reference's slice join (`midout::cpu::slice_join_threads`, unchanged)
//! on every slice that meets an interval `[lo, hi)` of n, and writes each
//! survivor in the interval as `n pass` (pass = 1 if it passes the prefilter),
//! sorted by n. CPU only.
//!
//! Usage: `mo_brute_ref <base> <lo> <hi> <threads> <out>`

use nice_common::midout::coord::Coord;
use nice_common::midout::cpu::{Base, Counts, Shape, slice_join_threads};
use nice_common::midout::mask::Mask;
use std::io::Write;

fn run<M: Mask>(base: &Base, sh: Shape, lo: u128, hi: u128, threads: usize) -> (Vec<(u128, bool)>, Counts, Vec<u128>) {
    let b = u128::from(base.b);
    let w = b.pow(sh.f0);
    let span = b.pow(sh.k - 1 - sh.f0);
    let mut pips = Vec::new();
    let mut blk = lo / w;
    while blk * w < hi {
        let pip = blk % span;
        if !pips.contains(&pip) {
            pips.push(pip);
        }
        blk += 1;
    }
    let mut out = Vec::new();
    let mut total = Counts::default();
    for (i, &pip) in pips.iter().enumerate() {
        let t = std::time::Instant::now();
        let c = slice_join_threads::<M>(base, sh, pip, threads, |_, n, pass| {
            if n >= lo && n < hi {
                out.push((n, pass));
            }
        });
        total.add(&c);
        eprintln!(
            "slice {}/{} pip {pip}: survivors {} checked {} clipped {} ({:.1} s)",
            i + 1,
            pips.len(),
            c.survivors,
            c.checked,
            c.clipped,
            t.elapsed().as_secs_f64()
        );
    }
    out.sort_unstable();
    (out, total, pips)
}

fn main() -> anyhow::Result<()> {
    let a: Vec<String> = std::env::args().collect();
    anyhow::ensure!(a.len() == 6, "usage: mo_brute_ref <base> <lo> <hi> <threads> <out>");
    let b: u32 = a[1].parse()?;
    let lo: u128 = a[2].parse()?;
    let hi: u128 = a[3].parse()?;
    let threads: usize = a[4].parse()?;
    let coord = Coord::for_base(b)?;
    let sh = Shape::for_coord(&coord);
    let base = Base::new(&coord);
    anyhow::ensure!(lo >= base.start && hi <= base.end && lo < hi, "interval outside the range");
    eprintln!("base {b} range [{}, {}) shape {sh:?}", base.start, base.end);
    let (out, cn, pips) = if b <= 64 {
        run::<u64>(&base, sh, lo, hi, threads)
    } else {
        run::<u128>(&base, sh, lo, hi, threads)
    };
    let mut f = std::io::BufWriter::new(std::fs::File::create(&a[5])?);
    writeln!(f, "# base {b} lo {lo} hi {hi} shape {sh:?} slices {} start {} end {}", pips.len(), base.start, base.end)?;
    writeln!(f, "# slice totals: {cn:?}")?;
    for (n, p) in &out {
        writeln!(f, "{n} {}", u8::from(*p))?;
    }
    eprintln!("in interval: survivors {} prefiltered {}", out.len(), out.iter().filter(|x| x.1).count());
    Ok(())
}
