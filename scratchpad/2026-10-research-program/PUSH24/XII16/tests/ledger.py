#!/usr/bin/env python3
"""XII-16 ledger: every inequality in which the size of m (or of a cofactor) is used, with the least value at which
it holds (exact rational arithmetic).  Output: ledger.out"""
from fractions import Fraction as Fr
import math
CL = [(2, 1, 8), (2, 4, 4), (3, 1, 9), (4, 1, 8), (4, 1, 16), (4, 2, 16), (5, 1, 25), (6, 1, 36), (7, 1, 49),
      (8, 1, 64), (9, 1, 27), (9, 1, 54), (9, 2, 27), (9, 2, 54), (9, 3, 27)]
print("class      u  r0=4|t|+1  rH=2|t|+1  Nmin=2(4|t|+2)^2  H*=660 r0 Q/g+60   g*H* >= Nmin   10*H*^2")
mx = 0
for g, Q, t in CL:
    r0 = 4 * t + 1; rH = 2 * t + 1; Nmin = 2 * (4 * t + 2) ** 2
    Hs = Fr(660 * r0 * Q, g) + 60
    ok = g * Hs >= Nmin
    mx = max(mx, 10 * Hs * Hs)
    print("(%d;%d;%2d) %3d %6d %8d %12d %16.2f %12s %16.4g" % (g, Q, t, t // g, r0, rH, Nmin, float(Hs), ok, float(10 * Hs * Hs)))
print("largest 10 H*^2 (Step 2: H composite => m <= S H*^2 <= 10 H*^2):", float(mx))
# Proposition 6: 6 r eps < 1 follows from N >= Nmin
for g, Q, t in CL:
    r0 = 4 * t + 1; Nmin = 2 * (4 * t + 2) ** 2
    assert Nmin > 6 * r0 * t * Fr(Nmin + 1, Nmin)      # 6 r eps = 6 r |t| b/(m N) <= 6 r0 |t| (1+1/m)/N, m >= N
print("Prop 6: N >= Nmin implies 6 r eps < 1 and r^2|w| <= N/2: checked for the 15 classes")
# Step 1 inequality: y > 110 c1 + 60, sigma >= 11  =>  y + c1 sigma + 6 < sigma y / 10   (c1 = 6 r0 Q / g)
for g, Q, t in CL:
    c1 = Fr(6 * (4 * t + 1) * Q, g)
    for sig in list(range(11, 400)) + [10 ** 6, 10 ** 12]:
        y = 110 * c1 + 60 + Fr(1, 1000)
        assert y + c1 * sig + 6 < sig * y / 10
print("Step 1 inequality: checked for sigma = 11..399, 1e6, 1e12 at y = H* + 0.001 (it is linear in y)")


def least_m(f, lo=1, hi=10 ** 30):
    """least integer m in [lo, hi] with f(m') true for m' = m (f monotone)."""
    while lo < hi:
        mid = (lo + hi) // 2
        if f(mid): hi = mid
        else: lo = mid + 1
    return lo


rows = []
# Step 4 (half-integral walls with D = 1, QD = 1: lambda = 12; QD = 3: lambda = 18)
rows.append(("Step 4 (7;1;49), m odd: m/14 + 12 + 6 < m/10", least_m(lambda m: Fr(m, 14) + 18 < Fr(m, 10))))
rows.append(("Step 4 (8;1;64): m/16 + 12 + 6 < m/10", least_m(lambda m: Fr(m, 16) + 18 < Fr(m, 10))))
rows.append(("Step 4 (9;1;27),(9;1;54) at v3(m)=2, m odd: m/18 + 12 + 6 < m/10", least_m(lambda m: Fr(m, 18) + 18 < Fr(m, 10))))
rows.append(("Step 4 (9;3;27) at v3(m)=2, m odd: m/18 + 18 + 6 < m/10", least_m(lambda m: Fr(m, 18) + 24 < Fr(m, 10))))
rows.append(("Step 4 (6;1;36), D = 3: m/12 + 18 + 6 < m/10", least_m(lambda m: Fr(m, 12) + 24 < Fr(m, 10))))
rows.append(("Step 4: N = m (D = 1) >= Nmin, largest over (7;1;49),(8;1;64),(9;.;54)", 2 * (4 * 64 + 2) ** 2))
# Step 5
H3 = Fr(660 * 37, 3) + 60
rows.append(("Step 5 (3;1;9), D = p1 <= H*: m/15 + 3*19*H* + 6 < m/10", least_m(lambda m: Fr(m, 15) + 57 * H3 + 6 < Fr(m, 10))))
H7 = Fr(660 * 197, 7) + 60
rows.append(("Step 5 (7;1;49), D = p1 <= H*: m/21 + 3*99*H* + 6 < m/10", least_m(lambda m: Fr(m, 21) + 297 * H7 + 6 < Fr(m, 10))))
H9 = Fr(660 * 109 * 3, 9) + 60
rows.append(("Step 5 (9;1;27),(9;3;27), f = 2, D = p1 <= H*: m/45 + 3*55*3*H* + 6 < m/10", least_m(lambda m: Fr(m, 45) + 495 * H9 + 6 < Fr(m, 10))))
# f >= 3: W + 165 Q 3^(f-2) + 6 < W 3^f / 10  for W >= 2689, Q <= 3, every f >= 3
for f in range(3, 80):
    for Q in (1, 3):
        W = 2689
        assert W + 165 * Q * 3 ** (f - 2) + 6 < Fr(W * 3 ** f, 10)
rows.append(("Step 5 (9;1;27),(9;3;27), f >= 3, D = 3^(f-2): W + 165 Q 3^(f-2) + 6 < W 3^f/10 and 9W >= Nmin = 24200: least W", 2689))
H4 = Fr(660 * 33, 4) + 60
rows.append(("Step 5 (4;1;8), A odd, D = 1: m/16 + 12 + 6 < m/10", least_m(lambda m: Fr(m, 16) + 18 < Fr(m, 10))))
rows.append(("Step 5 (4;1;8), A even, D = p1 <= H*: m/24 + 3*17*H* + 6 < m/10", least_m(lambda m: Fr(m, 24) + 51 * H4 + 6 < Fr(m, 10))))
# (9;1;54), (9;2;54), m even: W/4 + 6*217*Q*3^(f-2) + 6 < W 3^f/10 (A odd), W/2 + 3*109*3^(f-2) + 6 < W 3^f/10 (A even)
for f in range(2, 80):
    W = 10561
    for Q in (1, 2):
        assert Fr(W, 4) + 6 * 217 * Q * 3 ** (f - 2) + 6 < Fr(W * 3 ** f, 10)
    assert Fr(W, 2) + 3 * 109 * 3 ** (f - 2) + 6 < Fr(W * 3 ** f, 10)
rows.append(("Step 5 (9;1;54),(9;2;54), 4 | m, D = 3^(f-2): bound < m/10 and 9W >= Nmin = 95048: least W", math.ceil(Fr(95048, 9))))
rows.append(("Step 5 (5;1;25), D = p1 <= H*: m/15 + 3*51*H* + 6 < m/10", least_m(lambda m: Fr(m, 15) + 153 * (Fr(660 * 101, 5) + 60) + 6 < Fr(m, 10))))
print()
for name, val in rows:
    print("%-110s %s" % (name, "{:,}".format(val)))
print()
print("Corollary 5 (small divisors), least m for a class digit with D = 1, q = Q:")
for g, Q, t in CL:
    # (b)/(c): type I ; (d)/(e): type H
    if Q >= 2:
        mI = least_m(lambda m: t * (4 * Q + 4 + Fr(4, m)) <= m)
    else:
        mI = least_m(lambda m: t * (12 + 6 + Fr(6, m)) <= m)
    print("  (%d;%d;%2d): type I pairs %s need m >= %d" % (g, Q, t, "(2,6)" if Q >= 2 else "(2,10)", mI))
