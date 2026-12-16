#!/usr/bin/env python3
"""XII-15 ledger library: rigorous upper bounds for the Fourier norms of trapezoids and the pass inequalities.

Trapezoid U_{a,beta} on R/Z (0 < beta <= a, a + beta < 1): height 1, integral a, plateau a - beta, support a + beta.
Fourier coefficients: hat U(0) = a, hat U(n) = sin(pi a n) sin(pi beta n) / (pi^2 beta n^2)  (n != 0).

S0(a,beta) >= sum_{n != 0} |hat U(n)|            (partial sum to N plus the tail bound 2/(pi^2 beta N))
Sh(a,beta) >= sum_{n != 0} |n|^(1/2) |hat U(n)|  (partial sum to N plus the tail bound 4/(pi^2 beta sqrt(N)))
Tail bounds: |hat U(n)| <= 1/(pi^2 beta n^2);  sum_{n>N} n^-2 <= 1/N;  sum_{n>N} n^-3/2 <= 2/sqrt(N).
All partial sums are of nonnegative terms in double precision (relative error < 1e-12); every bound is multiplied by
(1 + 1e-9) before use.
"""
from math import sin, pi, sqrt, floor, ceil

UP = 1.0 + 1e-9
ALPHA = 0.1          # the bar: ends >= ALPHA * m.  PROOF.md uses 1/10; ledger_a075.py sets 0.075 (section 13.2)
_cache = {}

def trap_sums(a, beta, N=200000):
    key = (round(a, 12), round(beta, 12), N)
    if key in _cache: return _cache[key]
    assert 0 < beta <= a and a + beta < 1
    s0 = 0.0; sh = 0.0
    pa = pi * a; pb = pi * beta; c = 1.0 / (pi * pi * beta)
    for n in range(1, N + 1):
        v = abs(sin(pa * n) * sin(pb * n)) * c / (n * n)
        s0 += v; sh += v * sqrt(n)
    s0 = 2 * s0 + 2 * c / N
    sh = 2 * sh + 4 * c / sqrt(N)
    _cache[key] = (s0 * UP, sh * UP)
    return _cache[key]

def analytic_L(a, beta):      # sum over all n of |hat U(n)| <= sqrt(a/beta)  (Cauchy-Schwarz + Parseval)
    return sqrt(a / beta)

def analytic_B(a, beta):      # sum |n|^(1/2)|hat U(n)| <= (sqrt(1/2+beta) sqrt(a/beta) + 0.5733)/sqrt(beta)
    return (sqrt(0.5 + beta) * sqrt(a / beta) + 0.5733) / sqrt(beta)

def norms(aU, bU, aP, bP, N=200000):
    """B0, B1 for the test function U(V) * (1 - P(y)):
       coefficients c(l,n) = hat U(n) * (delta_{l0} - hat P(l));
       B0 = sum_{(l,n) != 0} |c|,  B1 = sum_{(l,n) != 0} |c| (|l|^(1/2) + |n|^(1/2))  >= sum |c| (l^2+n^2)^(1/4)."""
    s0U, shU = trap_sums(aU, bU, N)
    s0P, shP = trap_sums(aP, bP, N)
    LU = aU + s0U                 # sum over all n of |hat U(n)|
    LPt = (1 - aP) + s0P          # sum over all l of |delta - hat P(l)|
    B0 = LU * LPt - aU * (1 - aP)
    B1 = shU * LPt + LU * shP
    return B0, B1

DMAX = {1: 1, 2: 2, 3: 3, 4: 8, 5: 5, 6: 6, 7: 7, 8: 8, 9: 27, 10: 10, 11: 11, 12: 24, 13: 13}   # largest d = gcd(x^3, m) for g = gcd(x^2, m)

def etl_lower(a0, Q1, kappa, m_over_T):
    """lower bound for E_T Lambda(f(k)) when no 1 <= q <= Q1 has ||q beta|| <= kappa/m."""
    e = m_over_T / kappa
    return a0 - (pi * pi / 6) * a0 * e * e - (1.0 / (3 * a0 * Q1 * Q1)) * (1 + (pi * pi / 4) * e * e)

def pass1(g, m, a0, beta, gamma, Q1, kappa, N=200000, d=None):
    """returns (margin, error): pass 1 holds iff margin > error.  Units: beta, gamma, a0 are fractions of g."""
    d = DMAX[g] if d is None else d
    iota = min(ALPHA - 5.0 / m, ALPHA - 1e-9)      # |I| >= iota * g
    w = iota - beta                            # U = U_{w g, beta g}
    p = a0 + 2.0 / m + gamma                   # P = U_{p g, gamma g}, plateau (p - gamma) g >= a0 g + 2/b
    if not (w > p and (p + gamma) * g < 1 and beta <= w and gamma <= p): return (-1.0, 1.0)
    T = ALPHA * m / 2.0 - 3                    # Fejer half-width T >= alpha m/2 - 3  (= m/20 - 3 at the bar 1/10)
    etl = etl_lower(a0, Q1, kappa, m / T)
    B0, B1 = norms(w * g, beta * g, p * g, gamma * g, N)
    margin = g * (w - p) * etl
    err = (d / m) ** 0.25 * B1 + (sqrt(m) / T) * B0
    return margin, err * UP

def pass2(g, m, Qa, Qb, ulo, uhi, beta, gamma, nu, rho, N=200000, d=None):
    """second pass on a progression of step Q in [Qa, Qb], for |tau|/g in [ulo, uhi].
       returns (margin, error, tbar/g).  beta, gamma, nu in units of g."""
    d = DMAX[g] if d is None else d
    iota = min(ALPHA - 5.0 / m, ALPHA - 1e-9)
    alpha1 = ALPHA - 2 * rho - 9.0 / m           # (k2 - k1)/m >= alpha1
    T2 = m * min(nu / uhi, rho / Qb) - 1       # T2 = floor(m min(nu g/|tau|, rho/Q)) >= this
    tbar = max(0.0, 1 - alpha1 * ulo) / (2 * Qa) + uhi / (2.0 * m) + nu      # in units of g
    w = iota - beta
    p = tbar + 2.0 / m + gamma
    if not (w > p and (p + gamma) * g < 1 and tbar * g < 1 and beta <= w and gamma <= p and T2 > 1):
        return (-1.0, 1.0, tbar)
    B0, B1 = norms(w * g, beta * g, p * g, gamma * g, N)
    margin = g * (w - p)
    err = sqrt(Qb) * (d / m) ** 0.25 * B1 + (sqrt(m) / T2) * B0
    return margin, err * UP, tbar

def slack(m, Qa, ulo, uhi, rho):
    iota = min(ALPHA - 5.0 / m, ALPHA - 1e-9)
    alpha1 = ALPHA - 2 * rho - 9.0 / m
    return iota - max(0.0, 1 - alpha1 * ulo) / (2 * Qa) - uhi / (2.0 * m)

RAD = {1: 1, 2: 2, 3: 3, 4: 2, 5: 5, 6: 6, 7: 7, 8: 2, 9: 3, 10: 10, 11: 11, 12: 6, 13: 13}

def min_m(fn, lo=1e6, hi=1e40):
    """least m (by bisection in log scale, to 0.1 %) with fn(m) true, assuming monotone; None if false at hi."""
    if not fn(hi): return None
    if fn(lo): return lo
    while hi / lo > 1.001:
        mid = sqrt(lo * hi)
        if fn(mid): hi = mid
        else: lo = mid
    return hi

def hatU(a, beta, n):
    """|hat U_{a,beta}(n)|"""
    if n == 0: return a
    n = abs(n)
    return abs(sin(pi * a * n) * sin(pi * beta * n)) / (pi * pi * beta * n * n)

def line_sum(aU, bU, aP, bP, l0, n0, J=20000):
    """upper bound for Lambda(v0) = sum_{j != 0} |j|^(1/2) |hat U(j n0)| |hat P(j l0)|  (l0, n0 != 0).
       tail: |hat U(n)| <= 1/(pi |n|), |hat P(l)| <= 1/(pi |l|):  sum_{j>J} 2 j^(1/2)/(pi^2 j^2 |l0 n0|) <= 4/(pi^2 |l0 n0| sqrt(J))."""
    l0, n0 = abs(l0), abs(n0)
    s = 0.0
    for j in range(1, J + 1):
        s += sqrt(j) * hatU(aU, bU, j * n0) * hatU(aP, bP, j * l0)
    return (2 * s + 4.0 / (pi * pi * l0 * n0 * sqrt(J))) * UP
