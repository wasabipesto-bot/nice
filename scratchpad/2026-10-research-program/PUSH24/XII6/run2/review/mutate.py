#!/usr/bin/env python3
"""Single-point mutations of c12x.c for the fault-injection table.  Usage: mutate.py SRC OUTDIR
Writes OUTDIR/mNN.c for every mutation; each old string must occur exactly once in SRC."""
import sys, os

MUT = [
    ("m01", "ap_hit window lengthened by one (p <= phi + 1)",
     "return p <= W->phi;", "return p <= W->phi + 1;"),
    ("m02", "low square period test off by one (>= instead of >)",
     "if (E - 2 > W.Mm) return 0;", "if (E - 2 >= W.Mm) return 0;"),
    ("m03", "high square window starts at a leading zero (plo = z2)",
     "W.plo = z2 + 1;", "W.plo = z2;"),
    ("m04", "high cube probes include a leading zero (j >= z3)",
     "if (j >= z3 + 1) { g_probes++;", "if (j >= z3) { g_probes++;"),
    ("m05", "low square residue A0 off by one",
     "W.A0 = (3 * s + 2 * m - q - 1) % m;", "W.A0 = (3 * s + 2 * m - q) % m;"),
    ("m06", "inverse off by one in ap_hit (unit case)",
     "u64 pr = r * W->inv;", "u64 pr = r * (W->inv + 1);"),
    ("m07", "digit class skipped: high pass stops at A21 instead of A31",
     "u64 amax = (need > 0 && E > 3) ? A31 : gm;", "u64 amax = (need > 0 && E > 3) ? A21 : gm;"),
    ("m08", "zthr: A31 one too small",
     "    A31 = a;\n", "    A31 = a - 1;\n"),
    ("m09", "cube recurrence: second difference dropped",
     "C->dh += C->ddh; if (C->dh >= gm) C->dh -= gm;", ""),
    ("m10", "HIGH margin 4 instead of 5 in the word loop (lo = L - P - 3)",
     "i64 t = (i64)L - (i64)HL[ia].e - 4;", "i64 t = (i64)L - (i64)HL[ia].e - 3;"),
    ("m11", "digit-sum residue wrong (+1)",
     "return (s2 + s3) % m == T;", "return (s2 + s3 + 1) % m == T;"),
    ("m12", "low square threshold +1",
     "W.thr = sq_thr(m - s);", "W.thr = sq_thr(m - s) + 1;"),
    ("m13", "high square threshold +1",
     "W.thr = sq_thr(s);", "W.thr = sq_thr(s) + 1;"),
    ("m14", "low cut one too high (L - 3 - maxP)",
     "i64 Lc_ = (i64)L - 4 - (i64)maxP;", "i64 Lc_ = (i64)L - 3 - (i64)maxP;"),
    ("m15", "second high pass condition strict (> instead of >=)",
     "if (nL && (i64)maxJ >= (i64)L - 3 - (i64)Hc)", "if (nL && (i64)maxJ > (i64)L - 3 - (i64)Hc)"),
    ("m16", "ap_hit: the threshold value d == thr no longer excluded",
     "if (d == W->thr) return 0;\n", ""),
    ("m17", "lowK cube step loses the -e term",
     "p3 = -q3 - e * Q3 - e;", "p3 = -q3 - e * Q3;"),
    ("m18", "exact: leading zeros of n^2 not stripped",
     "XLS = 2 * L; while (XLS > 0 && XS[XLS - 1] == 0) XLS--;", "XLS = 2 * L;"),
    ("m19", "highP: length rule never fires",
     "if (z2 >= 0 && z3 >= 0 && z2 + z3 != need) {", "if (0) {"),
    ("m20", "low sieve: cube loop window shortened by one at the top (i < E - 1) -- sound direction",
     "for (u64 i = 0; i < E; i++) {", "for (u64 i = 0; i + 1 < E; i++) {"),
    ("m21", "low sieve: cube loop window lengthened by one (i <= E)",
     "for (u64 i = 0; i < E; i++) {", "for (u64 i = 0; i <= E; i++) {"),
    ("m22", "AM rule: lo = L - 1 instead of L - 2 for a = m (drops v = L - 2: unsound)",
     "else { a = gm; lo = L >= 3 ? L - 2 : 1; }", "else { a = gm; lo = L >= 3 ? L - 1 : 1; }"),
]

src = open(sys.argv[1]).read()
out = sys.argv[2]
os.makedirs(out, exist_ok=True)
with open(os.path.join(out, "MUTATIONS.txt"), "w") as f:
    for tag, desc, old, new in MUT:
        n = src.count(old)
        if n != 1:
            raise SystemExit("%s: old string occurs %d times" % (tag, n))
        open(os.path.join(out, tag + ".c"), "w").write(src.replace(old, new))
        f.write("%s\t%s\n" % (tag, desc))
print("wrote", len(MUT))
