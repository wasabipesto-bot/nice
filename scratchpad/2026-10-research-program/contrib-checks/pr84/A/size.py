# PR 84 referee A: the size condition m >= 2048(h^2+2)^2 in exact integer/rational arithmetic.
# For each h: m0 = least multiple of h with m0 >= 2048(W+2)^2, W = h^2. Checks, with rigorous sqrt bounds,
#  (S1) the proof's chain  eta + 2(K*+12)/m < 1/30, eta = W^2(n+2)/m, n = ceil(sqrt(2m)/W)+1 (exact n),
#       K* <= isqrt(2m)+1 + 3W + 1 (upper bound);
#  (S2) the proof's bound eta <= (W sqrt(2m) + 4W^2)/m and the displayed chain <= 1/32 + 4/2048 < 1/30;
#  (S3) K* + 5 < m/10 (cube window) and N = m/h > 2;
#  (S4) the least multiple of h at which (S1) holds (how much the constant 2048 leaves);
#  (S5) the headline numbers of NOTES.md.
from fractions import Fraction as Fr
from math import isqrt
import sys

def ceil_sqrt_div(M, W):  # ceil(sqrt(M)/W): least t with (t W)^2 >= M
    t = isqrt(M) // W
    while (t * W) ** 2 < M:
        t += 1
    while t > 0 and ((t - 1) * W) ** 2 >= M:
        t -= 1
    return t

def check(h, m):
    W = h * h
    n = ceil_sqrt_div(2 * m, W) + 1
    eta = Fr(W * W * (n + 2), m)
    s_up = isqrt(2 * m) + 1           # > sqrt(2m)
    Kup = s_up + 3 * W + 1
    lhs = eta + Fr(2 * (Kup + 12), m)
    s1 = lhs < Fr(1, 30)
    # (S2): eta <= (W sqrt(2m)+4W^2)/m  <=>  W^2(n+2) - 4W^2 <= W sqrt(2m)  <=> (W(n-2))^2 <= 2m when n>=2
    s2a = (W * (n - 2)) ** 2 <= 2 * m
    s3 = (10 * (Kup + 5) < m) and (m // h > 2)
    return s1, s2a, s3, lhs

def main():
    hs = list(range(2, 301))
    out = []
    worst = None
    for h in hs:
        W = h * h
        bound = 2048 * (W + 2) ** 2
        m0 = -(-bound // h) * h
        s1, s2a, s3, lhs = check(h, m0)
        # S2 displayed chain: (W+2) sqrt(2/m) <= 1/32 iff 2*32^2 (W+2)^2 <= m
        s2b = 2048 * (W + 2) ** 2 <= m0 and 4 * W * W + 6 * W + 26 <= 4 * (W + 2) ** 2
        ok = s1 and s2a and s2b and s3
        margin = Fr(1, 30) - lhs
        if worst is None or margin < worst[1]:
            worst = (h, margin, m0)
        # S4: least multiple of h where S1 holds (bisection over multiples; S1 is monotone enough: verify locally)
        lo, hi = 1, m0 // h
        while lo < hi:
            mid = (lo + hi) // 2
            if check(h, mid * h)[0]:
                hi = mid
            else:
                lo = mid + 1
        least = lo * h
        if h in (2, 3, 4, 5, 9, 24) or h % 50 == 0 or not ok:
            out.append(f"h={h} bound={bound} m0={m0} S1={s1} S2={s2a and s2b} S3={s3} "
                       f"1/30-lhs={float(margin):.3e} (exact {margin.numerator}/{margin.denominator if margin.denominator < 10**30 else '...'}) "
                       f"least multiple of h with S1: {least} ({float(least / m0):.3f} of m0)")
        if not ok:
            out.append(f"  FAIL at h={h}")
    print("\n".join(out))
    print(f"worst margin over h=2..300 at m0: h={worst[0]} m0={worst[2]} margin={float(worst[1]):.6e}")
    # monotonicity spot check of S1 above m0 for small h (all multiples up to 3 m0 for h <= 5, sampled for h=9)
    for h in (2, 3, 4, 5):
        W = h * h; bound = 2048 * (W + 2) ** 2; m0 = -(-bound // h) * h
        bad = [mm for mm in range(m0, 3 * m0, h) if not check(h, mm)[0]]
        print(f"h={h}: S1 fails at {len(bad)} multiples of h in [m0, 3m0)")
    # S5 headline numbers
    print("2048*(9^2+2)^2 =", 2048 * 83 ** 2)
    print("2048*(128^2+2)^2 =", 2048 * (128 ** 2 + 2) ** 2)
    print("2048*(257^2+2)^2 =", 2048 * (257 ** 2 + 2) ** 2, "< 9e12:", 2048 * (257 ** 2 + 2) ** 2 < 9 * 10 ** 12)
    print("2048*(258^2+2)^2 =", 2048 * (258 ** 2 + 2) ** 2, "< 9e12:", 2048 * (258 ** 2 + 2) ** 2 < 9 * 10 ** 12)
    print("2048*(24^2+2)^2 =", 2048 * (24 ** 2 + 2) ** 2)
    print("2048*(45^2+2)^2 =", 2048 * (45 ** 2 + 2) ** 2, "< 9e12:", 2048 * (45 ** 2 + 2) ** 2 < 9 * 10 ** 12)
    print("17*30 < 512 (1/32+4/2048 = 17/512 < 1/30):", 17 * 30 < 512, Fr(1, 32) + Fr(4, 2048))

main()
