"""anal.py -- the analytic threshold M_an of XII-12 (PROOF.md §5), in exact rational arithmetic.

For M >= M0 (M prime) with U = ceil(39M/100), a = floor((3U - M - 30)/36), N = floor((U - 3)/2), B = 9a^2 + 5a + 1:
  Main/sqrt(M) = N B / M^(5/2) >= g(M0)            (uniform lower bound, increasing in M)
  E_sq <= E0(M0)                                   (Lemma D with J0 = 500, Z0 = 650, uniform for M >= M0)
and the theorem needs g (1 - E0) > 1.  Prints the smallest M0 (multiple of 1000 searched, then refined to 1) for which
the uniform inequality holds, and the margins.  Every transcendental quantity is bounded by rationals:
  pi in [PI_LO, PI_HI];  sin y >= y - y^3/6 (y >= 0);  sin y <= y;  zeta(2) <= 1.6450 (pi^2/6 = 1.64493...)."""
from fractions import Fraction as F
import math, sys

PI_LO, PI_HI = F(314159265, 10**8), F(314159266, 10**8)
ZETA2 = F(16450, 10000)
J0, Z0 = 500, 650

def lower_bounds(M0):
    """uniform (for all M >= M0) lower bounds alpha <= a/M, nu <= N/M, and a lower bound g for N B / M^2.5"""
    alpha = (F(17, 100) - F(65, M0)) / 36          # a >= (3U - M - 30)/36 - 35/36 >= (0.17 M - 65)/36
    nu = F(39, 200) - F(2, M0)                      # N >= (U - 4)/2 >= (0.39 M - 4)/2
    # N B / M^2.5 >= nu * 9 alpha^2 * sqrt(M) ; sqrt(M) >= sqrt(M0) (lower bound by an integer square root)
    s = math.isqrt(M0)                              # s <= sqrt(M0)
    g = nu * 9 * alpha * alpha * s
    return alpha, nu, g

def E_bound(M0, alpha, nu):
    assert M0 >= 3 * J0**3 + Z0**3
    MN = 1 / nu                                     # M/N <= 1/nu
    small = ZETA2 * (MN / Z0) ** 2                  # both signs of j included (see PROOF.md Lemma D)
    # large, J0 < |j| <= M/6:  sqrtV <= (a + 1/2 + 1/sin(3 pi J'/M)) / (B sin(pi J'/M)), J' = J0 + 1
    # use sin y >= y (1 - y^2/6) with y <= y_max(M0) := 3 pi_hi J'/M0 ; B >= 9 a^2
    Jp = J0 + 1
    ymax = 3 * PI_HI * Jp / M0
    shrink = 1 - ymax * ymax / 6                    # sin y >= y * shrink for 0 <= y <= ymax
    # a sin(pi J'/M) >= alpha M * pi_lo J'/M * shrink = alpha pi_lo J' shrink
    # 1/sin(3 pi J'/M) <= M / (3 pi_lo J' shrink)
    # sqrtV <= (a + 1/2 + M/(3 pi_lo J' shrink)) / (9 a^2 sin(pi J'/M))
    #       <= (1 + 1/(2a) + M/(a 3 pi_lo J' shrink)) / (9 a sin(pi J'/M))
    #       <= (1 + 1/(2 alpha M0) + 1/(alpha 3 pi_lo J' shrink)) / (9 alpha pi_lo J' shrink)
    sv1 = (1 + 1 / (2 * alpha * M0) + 1 / (alpha * 3 * PI_LO * Jp * shrink)) / (9 * alpha * PI_LO * Jp * shrink)
    # M/6 < |j| <= M/2: sin(pi j/M) >= 1/2, numerator <= 2a + 3/2:  sqrtV <= (4a + 3)/(9 a^2) <= (4 + 3/(alpha M0))/(9 alpha M0)
    sv2 = (4 + 3 / (alpha * M0)) / (9 * alpha * M0)
    sv = max(sv1, sv2)
    large = sv * sv * (MN - 1)
    return small, large, small + large

def ok(M0):
    alpha, nu, g = lower_bounds(M0)
    s, l, E = E_bound(M0, alpha, nu)
    return g * (1 - E) > 1, alpha, nu, g, s, l, E

if __name__ == '__main__':
    lo, hi = 650_000_000, 700_000_000
    assert ok(hi)[0] and not ok(lo)[0]
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if ok(mid)[0]: hi = mid
        else: lo = mid
    good, alpha, nu, g, s, l, E = ok(hi)
    print(f"M_an = {hi}  (uniform inequality g(1-E) > 1 holds for every M >= M_an; fails at {lo})")
    print(f"  a/M >= {float(alpha):.9f}  N/M >= {float(nu):.9f}  Main/sqrt(M) >= g = {float(g):.6f}")
    print(f"  E_sq <= {float(E):.6f} (small {float(s):.3e}, large {float(l):.3e});  g(1-E) = {float(g*(1-E)):.6f}")
    for M in (700_000_000, 1_000_000_000, 10**10):
        r = ok(M); print(f"  at M0 = {M}: g(1-E) = {float(r[3]*(1-r[6])):.4f}")
