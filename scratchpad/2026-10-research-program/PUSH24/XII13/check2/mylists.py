#!/usr/bin/env python3
"""Own recomputation of the class lists of Proposition A (from PROOF.md Lemmas 1-6, Computation T)."""
from math import sin, pi, sqrt, gcd
al = 0.07; B = 20
def F(t): t = abs(t); return (2 - t + sin(pi * t) / pi) / 4 if t <= 2 else 0.0
def sinc2(u): return 1.0 if u == 0 else (sin(pi * u) / (pi * u)) ** 2
def kap(z): return 1.0 if z == 0 else (pi * z / sin(pi * z)) ** 2
def Ebar(m, d):
    b = m + 1; t = (al * m - 6) / 2
    return sqrt(m / d) / t * (2 * b / t - 0.5) + 3 * pi ** 2 / (4 * b ** 3)
def lists(M0):
    m0 = 3 * M0; b0 = m0 + 1; t0 = (al * m0 - 6) / 2
    w = {j: 2 * F(j / 3) + 5 / (3 * b0) for j in range(1, 6)}
    E3, E1 = Ebar(m0, 3), Ebar(m0, 1)
    L3 = []
    for q in range(1, 6):
        for t in range(1, int(B / (1.5 * al - 3 / M0)) + 1):
            if gcd(q, t) > 1: continue
            s = sum(w[i * q] * min(1, (sinc2(1.5 * al * i * t) + 3 * pi * i * t / M0) * kap(i * t / M0)) for i in range(1, 6) if i * q <= 5)
            s += sum(w[j] / (4 * B * B) for j in range(1, 6) if j % q)
            if s >= 0.5 - E3: L3.append((q, t))
    L1 = []
    for q in (1, 2, 4, 5):
        for tau in range(1, int(3 * B / (0.5 * al - 3 / m0)) + 1):
            if gcd(q, tau) > 1 or tau % 3 == 0: continue
            s = 0
            for j in range(1, 6):
                r, p = (1, 1) if j == 3 else (3, j)
                extra = (r - 1) * r * r / t0 ** 2
                if p % q == 0:
                    i = p // q; z = i * tau / (m0 * r)
                    s += w[j] * r ** -0.5 * (min(1, (sinc2(0.5 * al * i * tau / r) + 3 * pi * i * tau / (m0 * r)) * kap(z)) + extra)
                else:
                    s += w[j] * r ** -0.5 * (1 / (4 * B * B) + extra)
            if s >= 0.5 - E1: L1.append((q, tau))
    return E3, E1, L3, L1
for M0 in (3700000, 7875024, 44184955):
    E3, E1, L3, L1 = lists(M0)
    print(M0, 'Ebar3 %.6f Ebar1 %.6f' % (E3, E1), '3|x:', L3)
    for q in (1, 2, 4, 5):
        v = [t for qq, t in L1 if qq == q]
        print('   q0=%d: %d values, max %s: %s' % (q, len(v), max(v) if v else '-', v if len(v) < 40 else str(v[:8]) + '...'))
