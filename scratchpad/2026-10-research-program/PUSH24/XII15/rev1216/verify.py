#!/usr/bin/env python3
"""XII-15 revision 2026-12-16: checks behind each correction applied to PROOF.md (run from a copy of tests/)."""
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), 'tests'))
from fractions import Fraction as Fr
from math import gcd
import ledger_lib as LL

def rad(n):
    r, p = 1, 2
    while p * p <= n:
        if n % p == 0:
            r *= p
            while n % p == 0: n //= p
        p += 1
    return r * (n if n > 1 else 1)

# 1. Lemma G for g = 11, 12, 13: d_max by direct enumeration, and g*rad(g) | tau
print('--- Lemma G, g = 11, 12, 13 (direct enumeration over m = g*k <= LIM, every x with gcd(x^2, m) = g)')
for g, LIM in ((11, 11 * 600), (12, 12 * 600), (13, 13 * 600)):
    dm = {}; ntau = 0; bad = 0; ndig = 0
    r = rad(g)
    for m in range(g, LIM + 1, g):
        for x in range(r, m, r):
            if gcd(x * x, m) != g: continue
            ndig += 1
            d = gcd(x ** 3, m); dm[d] = dm.get(d, 0) + 1
            X = x ** 3
            for Q in (1, 2, 3, 4, 5):
                tau = (Q * X) % (g * m)          # every tau with Q X = g m A + tau is this residue + multiple of g m
                ntau += 1
                if tau % (g * r) or (g * m) % (g * r): bad += 1
    print('g = %d: %d digits, d values %s, d_max = %d; tau checks %d, failures %d' % (g, ndig, sorted(dm), max(dm), ntau, bad))

# 2. the two admissibility conditions tight at g = 13 (bar 3/40, m = 1e20; Theorem S' pass-1 parameters)
m = Fr(10) ** 20; a = Fr(3, 40)
iota = a - 5 / m
print('--- bar 3/40, g = 13: iota*g = %s = %.6f (< 1: %s); a0*g = %s = %.3f (< 1: %s)' % (
    '13(3/40 - 5/m)', float(13 * iota), 13 * iota < 1, Fr(26, 1000) * 13, float(Fr(26, 1000) * 13), Fr(26, 1000) * 13 < 1))
print('    bar 1/10, g = 10, m = 1e16: iota*g = %.6f, a0*g = %.3f' % (float(10 * (Fr(1, 10) - 5 / Fr(10) ** 16)), 0.035 * 10))

# 3. ledger line 0c: Q1^2 * max(d, g^4/d) over g <= 10, g | d <= d_max(g)
best = 0
for g in range(1, 11):
    for d in range(g, LL.DMAX[g] + 1, g):
        best = max(best, 60 * 60 * max(Fr(d), Fr(g ** 4, d)))
print('--- line 0c: max Q1^2 max(d, g^4/d) = %s' % best)

# 4. g * tbar0 for the 36 classes of (S), m = 1e16, alpha1 = 1/10 - 0.001 - 9/m  (exact)
m = Fr(10) ** 16; al1 = Fr(1, 10) - Fr(1, 1000) - 9 / m
vals = []
for g in range(2, 10):
    step = 8 if g == 8 else LL.RAD[g]
    for Q in range(1, 5):
        for u in range(step, 11, step):
            if 2 * Q + u > 10: continue
            t0 = max(Fr(0), 1 - al1 * u) / (2 * Q) + u / (2 * m)
            room = Fr(1, g) - t0
            nu = min(Fr(2, 1000), room / 10)
            vals.append((float(g * t0), float(g * (t0 + nu)), (g, Q, g * u)))
vals.sort(reverse=True)
print('--- g*tbar0 (and g*(tbar0 + nu)) for the %d classes, largest first:' % len(vals))
for v in vals: print('   %-12s g*tbar0 = %.4f   g*(tbar0+nu) = %.4f' % (v[2], v[0], v[1]))

# 5. Prop. 3: least mu' over the 40 cases and N0 = 0.5294/mu' (the ledger's own twoD, N = 200000)
from math import sqrt
N = 200000; M_B = 2e17; RHO = 0.0005
def twoD(mm, Q, u, beta=0.01, gamma=0.04, nu=0.002, rho=RHO):
    iota = min(0.1 - 5.0 / mm, 0.1 - 1e-9); alpha1 = 0.1 - 2 * rho - 9.0 / mm
    T2 = mm * min(nu / u, rho / Q) - 1
    tbar = max(0.0, 1 - alpha1 * u) / (2 * Q) + u / (2.0 * mm) + nu
    w = iota - beta; p = tbar + 2.0 / mm + gamma
    B0, B1 = LL.norms(w, beta, p, gamma, N)
    err = (sqrt(Q) * mm ** -0.25 * B1 + sqrt(mm) / T2 * B0) * LL.UP
    return w * (1 - p) - err
mus = sorted((twoD(M_B, Q, u), Q, u) for Q in range(1, 6) for u in range(1, 9))
mu = mus[0][0]
print('--- Prop. 3: least mu\' = %.6f at (Q,|tau|) = (%d,%d); N0 = 0.5294/mu\' = %.4f; N0^2 = %.2f' % (mu, mus[0][1], mus[0][2], 0.5294 / mu, (0.5294 / mu) ** 2))
