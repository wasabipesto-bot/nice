#!/usr/bin/env python3
"""Referee B: independent re-implementation of Computation T (PROOF-v1 section 3) from the lemma texts only.
Does not import lib9.  Prints the two class lists for M0 (default 10^6) and compares with the lists
transcribed from PROOF-v1 section 0 / section 3 tables.  Also variants: no filters, and B in {15, 25}."""
import sys
from math import pi, sin, sqrt, gcd, ceil, floor

A = 0.0885

def F(t):
    t = abs(t)
    return 0.0 if t >= 2 else (2 - t + sin(pi * t) / pi) / 4

def sinc2(u):
    return 1.0 if u == 0 else (sin(pi * u) / (pi * u)) ** 2

def kap(z):
    z = abs(z)
    return 1.0 if z == 0 else (pi * z / sin(pi * z)) ** 2

def Ebar(m, d):
    b = m + 1; t = (A * m - 6) / 2
    return sqrt(m / d) / t * (2 * b / t - 0.5) + 3 * pi ** 2 / (4 * b ** 3)

def run(M0, B=20.0, filters=True):
    b0 = 9 * M0 + 1; m0 = 9 * M0
    wb = {j: 2 * F(j / 9) + 17 / (9 * b0) for j in range(1, 18)}
    thr9 = 0.5 - Ebar(m0, 9); thr1 = 0.5 - Ebar(m0, 1)
    # 3 | x
    L9 = []
    tmax = floor(B / (1.5 * A - 1 / M0))
    for q in range(1, 18):
        for t in range(1, tmax + 1):
            if filters:
                g = gcd(q, t)
                while g % 3 == 0: g //= 3
                if g > 1: continue
                if q % 3 == 0 and t % 3: continue
                if q % 9 == 0 and t % 9 == 0: continue
            s = 0.0
            for j in range(1, 18):
                if j % q == 0:
                    i = j // q
                    v = (sinc2(1.5 * A * i * t) + pi * i * t / M0) * kap(i * t / (3 * M0))
                    s += wb[j] * min(1.0, v)
                else:
                    s += wb[j] / (4 * B * B)
            if s >= thr9: L9.append((q, t, round(s, 4)))
    # 3 !| x
    L1 = []
    t0 = (9 * A * M0 - 6) / 2
    taumax = floor(9 * B / (A / 2 - 3 / m0))
    P = [p for p in range(1, 18) if p % 3]
    for q in P:
        for tau in range(1, taumax + 1):
            if filters:
                if gcd(q, tau) > 1: continue
                if (tau - q) % 9 and (tau + q) % 9: continue
            s = 0.0
            for j in range(1, 18):
                g = gcd(j, 9); p, r = j // g, 9 // g
                extra = (r - 1) * r * r / t0 ** 2
                if p % q == 0:
                    i = p // q
                    z = i * tau / (m0 * r)
                    v = (sinc2(0.5 * A * i * tau / r) + 3 * pi * i * tau / (m0 * r)) * kap(z)
                    s += wb[j] / sqrt(r) * (min(1.0, v) + extra)
                else:
                    s += wb[j] / sqrt(r) * (1 / (4 * B * B) + extra)
            if s >= thr1: L1.append((q, tau, round(s, 4)))
    return thr9, thr1, L9, L1

PAPER9 = {1: [1, 2, 3, 4], 2: [1, 3], 3: [3], 4: [1, 3], 5: [1, 2, 3], 6: [3], 7: [1, 2, 3], 8: [1]}
PAPER1 = {1: [1, 8, 10, 17, 19, 26, 28, 35, 37, 44, 46, 53, 55, 62, 64, 71, 73, 80, 82, 89, 91, 98, 100],
          2: [7, 11, 25, 29, 43, 47, 61, 65, 79, 83, 97],
          4: [5, 13, 23, 31, 41, 49, 59, 67, 77, 85],
          5: [4, 13, 14, 22, 23, 31, 32, 41, 49, 58, 59, 67, 68, 76, 77],
          7: [2, 11, 16, 20, 25, 29, 34, 38, 43, 47, 52, 61, 65],
          8: [1, 17, 19, 35, 37, 53]}

def group(L):
    d = {}
    for q, t, s in L: d.setdefault(q, []).append(t)
    return d

if __name__ == '__main__':
    M0 = 10 ** 6
    thr9, thr1, L9, L1 = run(M0)
    print('M0=%d thr9=%.6f thr1=%.6f' % (M0, thr9, thr1))
    g9, g1 = group(L9), group(L1)
    print('3|x :', g9, ' count', len(L9), ' equal to paper:', g9 == PAPER9)
    print('3!|x:', g1, ' count', len(L1), ' equal to paper:', g1 == PAPER1)
    # margin: the largest S below threshold, smallest above
    for name, L, thr in (('9', L9, thr9), ('1', L1, thr1)):
        print('smallest listed S%s = %s' % (name, min(L, key=lambda r: r[2])))
    # unfiltered: what the filters remove
    _, _, U9, U1 = run(M0, filters=False)
    f9 = set((q, t) for q, t, s in L9); f1 = set((q, t) for q, t, s in L1)
    print('removed by filters, 3|x :', sorted((q, t) for q, t, s in U9 if (q, t) not in f9))
    r1 = sorted((q, t) for q, t, s in U1 if (q, t) not in f1)
    print('removed by filters, 3!|x: %d pairs; by q0: %s' % (len(r1), {q: [t for qq, t in r1 if qq == q][:30] for q in sorted(set(q for q, t in r1))}))
    for B in (10.0, 15.0, 25.0, 40.0):
        _, _, X9, X1 = run(M0, B=B)
        print('B=%g: 3|x %d classes, 3!|x %d classes; same as B=20: %s %s' % (B, len(X9), len(X1),
              group(X9) == g9, group(X1) == g1))
