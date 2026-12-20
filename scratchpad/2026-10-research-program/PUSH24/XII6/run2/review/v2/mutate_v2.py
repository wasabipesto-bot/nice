#!/usr/bin/env python3
"""Mutants of c12x v2 for the review: the three that v1's detectors missed (m02, m15, m18) and new ones in the linear
word check.  usage: mutate_v2.py SRC OUTDIR  -> OUTDIR/<tag>/c12x_v2.c (one directory per mutant)."""
import sys, os

MUT = [
    ("m02", "low square period test off by one (>=)", "if (E - 2 > W.Mm) return 0;", "if (E - 2 >= W.Mm) return 0;"),
    ("m15", "second high pass condition strict", "if (nL && (i64)maxJ >= (i64)L - 3 - (i64)Hc)",
     "if (nL && (i64)maxJ > (i64)L - 3 - (i64)Hc)"),
    ("m18", "schoolbook exact: leading zeros of n^2 kept", "XLS = 2 * L; while (XLS > 0 && XS[XLS - 1] == 0) XLS--;",
     "XLS = 2 * L;"),
    ("q1", "X b^k - X: top digit of the shifted copy dropped", "u64 sh = (i >= k && i - k < lx) ? X[i - k] : 0",
     "u64 sh = (i >= k && i - k < lx - 1) ? X[i - k] : 0"),
    ("q2", "n^3 leading-zero strip starts one digit low", "XLC2 = 3 * L; while", "XLC2 = 3 * L - 1; while"),
    ("q3", "division by m skips the top digit", "for (int i = lt - 1; i >= 0; i--) { u64 cur = rem * b",
     "for (int i = lt - 2; i >= 0; i--) { u64 cur = rem * b"),
    ("q4", "final carry loop one cell short", "for (int i = 0; i < lp; i++) { u64 cur = P[i] + carry;",
     "for (int i = 0; i < lp - 1; i++) { u64 cur = P[i] + carry;"),
    ("q5", "accumulate by assignment (second term overwrites)", "P[i + off] += mult * WD[i];", "P[i + off] = mult * WD[i];"),
    ("q6", "verdict ignores the top digit of n^2 (lenient)",
     "for (int i = 0; i < XLS2; i++) if (++XCNT[XS2[i]] > 1) return 0;\n    for (int i = 0; i < XLC2;",
     "for (int i = 0; i < XLS2 - 1; i++) if (++XCNT[XS2[i]] > 1) return 0;\n    for (int i = 0; i < XLC2;"),
    ("q7", "n^3 from the trimmed n^2 (lx = XLS2): stale cells above lp", "times_n(XS2, 2 * L, (u64)a, (u64)c, u, v, XC2);",
     "times_n(XS2, XLS2, (u64)a, (u64)c, u, v, XC2);"),
    ("q8", "verdict ignores the top digit of n^3 (lenient)",
     "for (int i = 0; i < XLC2; i++) if (++XCNT[XC2[i]] > 1) return 0;", "for (int i = 0; i < XLC2 - 1; i++) if (++XCNT[XC2[i]] > 1) return 0;"),
]
src = open(sys.argv[1]).read()
for tag, desc, old, new in MUT:
    n = src.count(old)
    if n != 1:
        raise SystemExit("%s: %d occurrences" % (tag, n))
    d = os.path.join(sys.argv[2], tag)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, "c12x_v2.c"), "w").write(src.replace(old, new))
    open(os.path.join(d, "DESC"), "w").write(desc + "\n")
print("wrote", len(MUT))
