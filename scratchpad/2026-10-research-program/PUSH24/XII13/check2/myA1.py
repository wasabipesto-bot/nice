#!/usr/bin/env python3
"""Own recomputation of the thresholds of Theorem A1 ((*_1), PROOF.md section 6) and an exact-size check at M_A1."""
from math import sin, pi, sqrt, floor, ceil
al = 0.07
def lam_of(tau, M0):
    m0 = 3 * M0; Dt = al * tau - 7 * tau / m0; gt = 1 - Dt
    lam = min(Dt, (1 - max(0, gt) / 2) / 2); lam3 = 1 - lam - max(0, gt) / 2
    return lam, lam3
def epsU(lam3, M0, R=60, N=100):
    c2 = al / 2; t3 = lam3 / 2
    kap = 1 / (1 - (pi * (R + 1) / M0) ** 2 / 6) ** 2
    tot = 0
    for r in range(1, R + 1):
        fej = min(1, ((sin(pi * r * t3) / (pi * r * t3)) ** 2 + 4 * pi * r / M0) * kap)
        f = min(1, 1 / (pi * N * (c2 - 2 / M0) * (1 - (pi * N / M0) ** 2 / 6)) ** 2)
        tot += 2 * fej * f
    tail = (1 - c2 + 2 / M0) / ((c2 - 2 / M0) * (t3 - 4 / M0) ** 2 * pi ** 2 * (R + 1) ** 2) * kap
    return tot + tail
def holds(tau, M):
    lam, lam3 = lam_of(tau, M)  # constants fixed at M0 = M (the threshold itself)
    e = epsU(lam3, M)
    lhs = (lam / (2 * tau) - 1 / M) * (al / 2 - 2 / M) * (lam3 / 2 - 4 / M) * (1 - e)
    return lhs > (1 + 8 / sqrt(M)) / sqrt(M), e, lam, lam3
def exact_eps(M, T2, T3, R=60, N=100):
    s = 0
    for r in range(1, R + 1):
        F = (sin(pi * T3 * r / M) / sin(pi * r / M)) ** 2 / T3 ** 2
        s += 2 * F * min(1, 1 / (T2 * sin(pi * N / M)) ** 2)
    return s + (M - T2) / (T2 * T3 ** 2 * sin(pi * (R + 1) / M) ** 2)
for tau, claim in ((1, 13462067), (2, 15909335), (4, 23376453), (5, 28974204), (7, 37509678), (8, 40438505), (10, 44184955)):
    lo, hi = 10 ** 6, 10 ** 9
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if holds(tau, mid)[0]: hi = mid
        else: lo = mid
    ok, e, lam, lam3 = holds(tau, claim)
    # exact sizes at M = claim (worst end: high, N0 = E - 6), with the constants lam, lam3
    M = claim; m = 3 * M; E = ceil(7 * m / 100)
    c1 = floor(lam * m / tau); T1 = (c1 // 3 + 1) // 2; T20 = (E - 3) // 2; T2 = ((2 * T20 - 1) // 3 + 1) // 2; T3 = floor((lam3 * M - 3) / 2)
    ee = exact_eps(M, T2, T3)
    r = T1 * T2 * T3 * (1 - ee) / (M * M * (sqrt(M) + 8))
    print('tau %2d: own least M %d (claimed %d), lam %.4f lam3 %.4f epsU %.4f; exact sizes at the claim: T1 %d T2 %d T3 %d eps %.4f ratio %.7f (T1 bound %.1f T2 bound %.1f T3 bound %.1f)'
          % (tau, hi, claim, lam, lam3, e, T1, T2, T3, ee, r, lam*M/(2*tau)-1, al*M/2-2, lam3*M/2-4))
