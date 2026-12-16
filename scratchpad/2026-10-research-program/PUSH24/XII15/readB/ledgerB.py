# reading B: own ledger for XII-15 (independent code; formulas from the statements of §3-§9 only)
import math, sys
from math import sin, pi, sqrt, gcd

NT = int(sys.argv[2]) if len(sys.argv) > 2 else 200000
SAFE = 1 + 1e-9

def trap(a, beta, N=NT):
    """returns (a + S0, S_half) for U_{a,beta}, rigorous upper bounds"""
    assert 0 < beta <= a and a + beta < 1, (a, beta)
    s0 = 0.0; sh = 0.0
    c = 1.0 / (pi * pi * beta)
    for n in range(1, N + 1):
        v = abs(sin(pi * a * n) * sin(pi * beta * n)) * c / (n * n)
        s0 += v; sh += v * sqrt(n)
    S0 = 2 * s0 + 2 * c / N
    Sh = 2 * sh + 4 * c / sqrt(N)
    return (a + S0) * SAFE, Sh * SAFE

def norms(aU, bU, aP, bP):
    U0, Uh = trap(aU, bU); P0, Ph = trap(aP, bP)
    w = aU; p = aP
    one_minus_p_plus = (P0 - p) + (1 - p)   # 1 - p + S0(P)
    B0 = U0 * one_minus_p_plus - w * (1 - p)
    B1 = Uh * one_minus_p_plus + U0 * Ph
    return B0, B1

DMAX = {1: 1, 2: 2, 3: 3, 4: 8, 5: 5, 6: 6, 7: 7, 8: 8, 9: 27, 10: 10, 11: 11, 12: 24, 13: 13}

def pass1(m, g, alpha=0.1, a0=0.035, beta=0.016, gam=0.012, Q1=60, kap=300, d=None):
    d = DMAX[g] if d is None else d
    E = -(-int(alpha * 10**6) * m // 10**6) if False else math.ceil(alpha * m)
    iota = alpha - 5 / m
    T = (E - 5) // 2
    e1 = m / (kap * T)
    Lm = a0 - (pi**2 / 6) * a0 * e1**2 - (1 / (3 * a0 * Q1**2)) * (1 + (pi**2 / 4) * e1**2)
    lhs = g * (iota - beta - a0 - gam - 2 / m) * Lm
    B0, B1 = norms((iota - beta) * g, beta * g, (a0 + gam) * g + 2 * g / m, gam * g)
    rhs = (d / m) ** 0.25 * B1 + (sqrt(m) / T) * B0
    return lhs, rhs, B0, B1, Lm

def pass2(m, g, Q, u, alpha=0.1, rho=0.0005, cb=0.26, cn=0.03, d=None, refined=None):
    d = DMAX[g] if d is None else d
    iota = alpha - 5 / m
    a1 = alpha - 2 * rho - 9 / m
    S = iota - max(0.0, 1 - a1 * u) / (2 * Q) - u / (2 * m)
    if S <= 0: return None
    beta = gam = cb * S; nu = cn * S
    tbar = max(0.0, 1 - a1 * u) / (2 * Q) + u / (2 * m) + nu
    T2 = math.floor(m * min(nu / u, rho / Q))
    assert g * tbar < 1 and (tbar + 2 * gam) * g + 2 * g / m < 1
    pim = g * (iota - beta - tbar - gam - 2 / m)
    B0, B1 = norms((iota - beta) * g, beta * g, (tbar + gam) * g + 2 * g / m, gam * g)
    rhs = sqrt(Q) * (d / m) ** 0.25 * B1 + (sqrt(m) / T2) * B0
    return pim, rhs, S, tbar, B0, B1

def mu_prime(m, g, Q, u, alpha=0.1, rho=0.0005, beta=0.01, gam=0.04, nu=0.002, d=None):
    d = DMAX[g] if d is None else d
    iota = alpha - 5 / m
    a1 = alpha - 2 * rho - 9 / m
    tbar = max(0.0, 1 - a1 * u) / (2 * Q) + u / (2 * m) + nu
    T2 = math.floor(m * min(nu / u, rho / Q))
    assert g * tbar < 1 and (tbar + 2 * gam) * g + 2 * g / m < 1, (g, Q, u, tbar)
    aU, bU = (iota - beta) * g, beta * g
    aP, bP = (tbar + gam) * g + 2 * g / m, gam * g
    B0, B1 = norms(aU, bU, aP, bP)
    w = aU; p = aP
    mu = w * (1 - p) - sqrt(Q) * (d / m) ** 0.25 * B1 - (sqrt(m) / T2) * B0
    return mu, (aU, bU, aP, bP), tbar

def least_m(f, lo, hi):
    # f(m) True if inequality verified; assume monotone
    for _ in range(60):
        mid = sqrt(lo * hi)
        if f(mid): hi = mid
        else: lo = mid
        if hi / lo < 1.001: break
    return hi
