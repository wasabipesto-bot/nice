"""anal_b.py -- referee B: the threshold of Theorem A recomputed with my own code (exact rationals).
(1) the uniform inequality exactly as PROOF-v1 §5 states it (alpha, nu, B >= 9a^2, Lemma 6 with the text's
    constant 2a+1), smallest M0 by bisection;  (2) the same with my sharper bookkeeping (B = 9a^2+5a+1 kept,
    separate shrink factors);  (3) the non-uniform quantity Main(1-E)/sqrt(M) at given M with exact U, a, N, B."""
from fractions import Fraction as F
import math
PL, PH = F(314159265, 10**8), F(314159266, 10**8)
Z2 = F(1645, 1000)
J0, Z0 = 500, 650
Jp = J0 + 1

def sin_lo(y):                      # y >= 0 rational, lower bound for sin y
    return y - y ** 3 / 6

def uniform(M0, text=True):
    alpha = (F(17, 100) - F(65, M0)) / 36
    nu = F(39, 200) - F(2, M0)
    g = 9 * nu * alpha ** 2 * math.isqrt(M0)
    small = Z2 / (nu * Z0) ** 2
    # sqrt V <= M (a + 1/2 + M/(3 PL Jp s3)) / (B PL Jp s1) with B >= 9 a^2 (text) ; sin(y) >= y s, s = 1 - y_max^2/6
    s1 = 1 - (PH * Jp / M0) ** 2 / 6
    s3 = 1 - (3 * PH * Jp / M0) ** 2 / 6
    if text:
        s1 = s3                       # the text's anal.py uses the weaker common factor; reproduce both ways
    sv1 = (1 + 1 / (2 * alpha * M0) + 1 / (3 * alpha * PL * Jp * s3)) / (9 * alpha * PL * Jp * s1)
    sv2 = (4 + 3 / (alpha * M0)) / (9 * alpha * M0)
    sv = max(sv1, sv2)
    large = sv ** 2 * (1 / nu - 1)
    E = small + large
    return g * (1 - E), g, E, small, large

def bisect(text):
    lo, hi = 600_000_000, 700_000_000
    assert uniform(hi, text)[0] > 1 and uniform(lo, text)[0] <= 1
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if uniform(mid, text)[0] > 1: hi = mid
        else: lo = mid
    return hi

def exact_at(M):
    """non-uniform: exact U, a, N, B at M; Lemma 6 bound evaluated with float sin (indicative only)"""
    U = -(-39 * M // 100); a = (3 * U - M - 30) // 36; N = (U - 3) // 2; B = 9 * a * a + 5 * a + 1
    main_over_sqrt = N * B / M ** 2.5
    small = 1.6449341 * (M / (N * Z0)) ** 2
    t1 = (a + 0.5 + 1 / math.sin(3 * math.pi * Jp / M)) / (B * math.sin(math.pi * Jp / M))
    t2 = (4 * a + 3) / B
    E = small + max(t1, t2) ** 2 * (M / N - 1)
    return main_over_sqrt * (1 - E), a, N, B, E

if __name__ == '__main__':
    for text in (True, False):
        M0 = bisect(text)
        v = uniform(M0, text); w = uniform(M0 - 1, text)
        print(f"text={text}: smallest M0 = {M0}; g(1-E) = {float(v[0]):.7f} (g {float(v[1]):.6f}, E {float(v[2]):.6f}: "
              f"small {float(v[3]):.4e} large {float(v[4]):.4e}); at M0-1: {float(w[0]):.7f}")
    print('uniform at 654,387,561 (text):', float(uniform(654_387_561)[0]), ' at 654,387,560:', float(uniform(654_387_560)[0]))
    for M in (649_625_000, 654_387_561, 654_400_031, 7 * 10**8, 10**9, 10**11):
        r = exact_at(M); print(f"exact-parameter value at M={M}: Main(1-E)/sqrt M = {r[0]:.6f} a={r[1]} N={r[2]} E={r[4]:.6f}")
    # monotonicity of the uniform bound in M0 (sampled)
    prev = None; mono = True
    for M0 in range(654_387_561, 10**10, 97_000_001):
        v = float(uniform(M0)[0])
        if prev is not None and v < prev: mono = False
        prev = v
    print('uniform bound nondecreasing on sampled M0 up to 1e10:', mono)
    # Corollary arithmetic: U - 1 <= L - ceil(7m/100) for every m = 3M, 23 <= M <= 2*10^6 (all M, not only primes)
    bad = [M for M in range(23, 2 * 10**6) if (-(-39 * M // 100)) - 1 > (3 * M + 5) // 5 - (-(-21 * M // 100))]
    print('U-1 <= L - ceil(0.07 m) fails for M in [23, 2e6):', bad[:10], len(bad))
