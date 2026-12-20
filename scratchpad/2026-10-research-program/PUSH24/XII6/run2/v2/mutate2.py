#!/usr/bin/env python3
"""v2 fault injection: the reviewer's 22 single-point mutations (review/mutate.py, applied unchanged to v2) plus 11 of
the new word check.  Usage: mutate2.py SRC OUTDIR"""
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
    ("n01", "v2: zero-remainder check removed", 'if (rem) wfail("division remainder");', ""),
    ("n02", "v2: term a placed one position too high (off = v + 1)", "off = term == 0 ? v : 0;", "off = term == 0 ? v + 1 : 0;"),
    ("n03", "v2: borrow lost in X b^k - X", "WT[i] = sh + b - need; borrow = 1;", "WT[i] = sh + b - need; borrow = 0;"),
    ("n04", "v2: carry-out check removed", 'if (carry) wfail("carry out");', ""),
    ("n05", "v2: leading zeros of n^2 not stripped", "XLS2 = 2 * L; while (XLS2 > 0 && XS2[XLS2 - 1] == 0) XLS2--;", "XLS2 = 2 * L;"),
    ("n06", "v2: leading zeros of n^3 not stripped", "XLC2 = 3 * L; while (XLC2 > 0 && XC2[XLC2 - 1] == 0) XLC2--;", "XLC2 = 3 * L;"),
    ("n07", "v2: length condition dropped from the verdict", "    if (XLS2 + XLC2 != B) return 0;\n    memset(XCNT, 0, sizeof(int) * B);\n    for (int i = 0; i < XLS2;", "    memset(XCNT, 0, sizeof(int) * B);\n    for (int i = 0; i < XLS2;"),
    ("n08", "v2: digits of n^3 not tested", "    for (int i = 0; i < XLC2; i++) if (++XCNT[XC2[i]] > 1) return 0;\n    return 1;\n}", "    return 1;\n}"),
    ("n09", "v2: digits a and c swapped in the product", "u64 mult = term == 0 ? a : c;", "u64 mult = term == 0 ? c : a;"),
    ("n10", "v2: production cross-check (L <= 20000) disabled", "if (g_wtest || Lr <= g_xlimit) {", "if (g_wtest) {"),
    ("n11", "v2: division remainder discarded (rem = 0)", "rem = cur - WD[i] * m;", "rem = 0;"),
]

src = open(sys.argv[1]).read(); out = sys.argv[2]; os.makedirs(out, exist_ok=True)
with open(os.path.join(out, "MUTATIONS.txt"), "w") as f:
    for tag, desc, old, rep in MUT:
        n = src.count(old)
        if n != 1: raise SystemExit("%s: old string occurs %d times" % (tag, n))
        open(os.path.join(out, tag + ".c"), "w").write(src.replace(old, rep)); f.write("%s\t%s\n" % (tag, desc))
open(os.path.join(out, "m00.c"), "w").write(src)
print("wrote", len(MUT) + 1)
