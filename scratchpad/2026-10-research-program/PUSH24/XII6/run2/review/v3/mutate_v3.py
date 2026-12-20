#!/usr/bin/env python3
"""q1-q8 of the v2 review applied to v3, plus q9 (a value-preserving, non-canonical digit: the blind spot of any
modular check).  usage: mutate_v3.py SRC OUTDIR -> OUTDIR/<tag>/c12x_v3.c"""
import sys, os

MUT = [
    ("q1", "X b^k - X: top digit of the shifted copy dropped", "u64 sh = (i >= k && i - k < lx) ? X[i - k] : 0",
     "u64 sh = (i >= k && i - k < lx - 1) ? X[i - k] : 0"),
    ("q2", "n^3 leading-zero strip starts one digit low", "XLC2 = 3 * L; while", "XLC2 = 3 * L - 1; while"),
    ("q3", "division by m skips the top digit", "for (int i = lt - 1; i >= 0; i--) { u64 cur = rem * b",
     "for (int i = lt - 2; i >= 0; i--) { u64 cur = rem * b"),
    ("q4", "final carry loop one cell short", "for (int i = 0; i < lp; i++) { u64 cur = P[i] + carry;",
     "for (int i = 0; i < lp - 1; i++) { u64 cur = P[i] + carry;"),
    ("q5", "accumulate by assignment", "P[i + off] += mult * WD[i];", "P[i + off] = mult * WD[i];"),
    ("q6", "verdict ignores the top digit of n^2 (lenient)",
     "for (int i = 0; i < XLS2; i++) if (++XCNT[XS2[i]] > 1) return 0;\n    for (int i = 0; i < XLC2;",
     "for (int i = 0; i < XLS2 - 1; i++) if (++XCNT[XS2[i]] > 1) return 0;\n    for (int i = 0; i < XLC2;"),
    ("q7", "n^3 from the trimmed n^2 (equivalent)", "times_n(XS2, 2 * L, (u64)a, (u64)c, u, v, XC2);",
     "times_n(XS2, XLS2, (u64)a, (u64)c, u, v, XC2);"),
    ("q8", "verdict ignores the top digit of n^3 (lenient)",
     "for (int i = 0; i < XLC2; i++) if (++XCNT[XC2[i]] > 1) return 0;",
     "for (int i = 0; i < XLC2 - 1; i++) if (++XCNT[XC2[i]] > 1) return 0;"),
    ("q9", "carry loop leaves one middle digit >= b (same integer value)",
     "for (int i = 0; i < lp; i++) { u64 cur = P[i] + carry; P[i] = cur % b; carry = cur / b; }",
     "for (int i = 0; i < lp; i++) { u64 cur = P[i] + carry; P[i] = cur % b; carry = cur / b;"
     " if (i == lp / 2 && carry >= 1) { P[i] += b; carry -= 1; } }"),
]
src = open(sys.argv[1]).read()
for tag, desc, old, new in MUT:
    n = src.count(old)
    if n != 1:
        raise SystemExit("%s: %d occurrences" % (tag, n))
    d = os.path.join(sys.argv[2], tag)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, "c12x_v3.c"), "w").write(src.replace(old, new))
    open(os.path.join(d, "DESC"), "w").write(desc + "\n")
print("wrote", len(MUT))
