"""myanal.py -- check2: the threshold of Theorem A recomputed with my own bounds (exact rationals).
For a range M >= M0 I use only: U >= 39M/100, a >= (3U - M - 65)/36, N >= (U - 4)/2, B >= 9a^2,
sin y >= y - y^3/6 (y >= 0), pi in [3.141592653, 3.141592654], zeta(2) <= 1.6449341 (pi^2/6 = 1.644934066...),
sqrt(M) >= isqrt(M0).  Lemma 6 as stated: E <= zeta(2)(M/(N Z0))^2 + Vmax (M/N - 1)."""
from fractions import Fraction as F
import math
PL, PH = F(3141592653, 10**9), F(3141592654, 10**9)
Z2 = F(16449341, 10**7)
J0, Z0 = 500, 650
def sinlo(y): return y - y**3 / 6
def uniform(M0):
    al = (F(39, 100) * 3 - 1 - F(65, M0)) / 36          # a/M
    nu = (F(39, 100) - F(4, M0)) / 2                    # N/M
    g = nu * 9 * al * al * math.isqrt(M0)
    small = Z2 / (nu * Z0) ** 2
    Jp = J0 + 1
    # for M >= M0: sin(pi J'/M) >= sinlo(pi_lo J'/M) = (pi_lo J'/M)(1 - (pi_lo J'/M)^2/6) >= (pi_lo J'/M)(1 - (pi_hi J'/M0)^2/6)
    s1 = 1 - (PH * Jp / M0) ** 2 / 6
    s3 = 1 - (3 * PH * Jp / M0) ** 2 / 6
    # sqrtV1 = (a + 1/2 + 1/sin3)/(B sin1) <= (a + 1/2 + M/(3 pl J' s3)) / (9 a^2 pl J' s1 / M)
    #        = [1 + 1/(2a) + M/(3 a pl J' s3)] * M / (9 a pl J' s1) ; with a >= al M:
    sv1 = (1 + 1 / (2 * al * M0) + 1 / (3 * al * PL * Jp * s3)) / (9 * al * PL * Jp * s1)
    sv2 = (4 * al * M0 + 3) / (9 * (al * M0) ** 2)     # (4a+3)/(9a^2) decreasing in a
    large = max(sv1, sv2) ** 2 * (1 / nu - 1)
    E = small + large
    return g * (1 - E), g, small, large
def exact_at(M):
    """the inequality at one M with exact a, N, B (floats only for the report)"""
    U = -(-39 * M // 100); a = (3 * U - M - 30) // 36; N = (U - 3) // 2; B = 9 * a * a + 5 * a + 1
    Main_over_sqrt = N * B / M ** 2.5
    Jp = J0 + 1
    small = 1.6449341 * (M / (N * Z0)) ** 2
    v1 = ((a + 0.5 + 1 / math.sin(3 * math.pi * Jp / M)) / (B * math.sin(math.pi * Jp / M))) ** 2
    v2 = ((4 * a + 3) / B) ** 2
    large = max(v1, v2) * (M / N - 1)
    return U, a, N, B, Main_over_sqrt, small, large, Main_over_sqrt * (1 - small - large)
if __name__ == '__main__':
    lo, hi = 600_000_000, 800_000_000
    assert uniform(hi)[0] > 1 and not uniform(lo)[0] > 1
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if uniform(mid)[0] > 1: hi = mid
        else: lo = mid
    v, g, s, l = uniform(hi)
    print('uniform threshold', hi, 'g(1-E) =', float(v), 'g =', float(g), 'small', float(s), 'large', float(l))
    print('one below:', lo, float(uniform(lo)[0]))
    print('3 J0^3 + Z0^3 =', 3 * J0**3 + Z0**3)
    for M in (654387561, 654387563, 649625011, 700000001):
        print('exact params at', M, exact_at(M))
    # pointwise (non-uniform, float) margin: smallest M where the exact-parameter inequality holds, coarse scan
    for M in range(600_000_000, 660_000_001, 5_000_000):
        print('  pointwise', M, round(exact_at(M)[-1], 6))
