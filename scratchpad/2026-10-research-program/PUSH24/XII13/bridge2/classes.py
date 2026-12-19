#!/usr/bin/env python3
"""Recompute the 3 !| x class list of Proposition A at M0 = 3,700,000 (Computation T, S1 part) from the formulas
printed in XII13 PROOF.md section 3 (Lemma 6, Computation T, Lemma 4), and compare with classes158.txt."""
import math, sys
M0 = int(sys.argv[2]); alpha = 0.07; B = 20
m0 = 3 * M0; b0 = m0 + 1
F = lambda t: (2 - abs(t) + math.sin(math.pi * abs(t)) / math.pi) / 4
wbar = {j: 2 * F(j / 3) + 5 / (3 * b0) for j in range(1, 6)}
pr = {1: (1, 3), 2: (2, 3), 3: (1, 1), 4: (4, 3), 5: (5, 3)}       # j -> (p_j, r_j)
t0 = (alpha * m0 - 6) / 2
sinc2 = lambda u: 1.0 if u == 0 else (math.sin(math.pi * u) / (math.pi * u)) ** 2
kappa = lambda z: 1.0 if z == 0 else (math.pi * z / math.sin(math.pi * z)) ** 2
def S1(q, tau):
    s = 0.0
    for j in range(1, 6):
        p, r = pr[j]; w = wbar[j] * r ** -0.5; extra = (r - 1) * r * r / t0 ** 2
        if p % q == 0:
            i = p // q; z = i * abs(tau) / (m0 * r)
            s += w * (min(1.0, (sinc2(0.5 * alpha * i * tau / r) + 3 * math.pi * i * abs(tau) / (m0 * r)) * kappa(z)) + extra)
        else:
            s += w * (1 / (4 * B * B) + extra)
    return s
def Ebar(m, d):
    b = m + 1; t = (alpha * m - 6) / 2
    return math.sqrt(m / d) / t * (2 * b / t - 0.5) + 3 * math.pi ** 2 / (4 * b ** 3)
E1 = Ebar(m0, 1); thr = 0.5 - E1
taumax = int(3 * B / (0.5 * alpha - 3 / m0))
listed = []; margins = []
for q in (1, 2, 4, 5):
    for tau in range(1, taumax + 1):
        if math.gcd(q, tau) != 1 or tau % 3 == 0: continue
        v = S1(q, tau)
        margins.append((abs(v - thr), q, tau, v))
        if v >= thr: listed.append((q, tau))
rec = [tuple(map(int, l.split())) for l in open(sys.argv[1])]
print(f'Ebar_1(3M0) = {E1:.6f}, threshold 1/2 - Ebar_1 = {thr:.6f}, |tau| <= {taumax}')
print('listed per q0:', {q: sum(1 for c in listed if c[0] == q) for q in (1, 2, 4, 5)}, 'total', len(listed))
print('equal to classes158.txt:', sorted(listed) == sorted(rec))
print('only mine:', sorted(set(listed) - set(rec)), 'only file:', sorted(set(rec) - set(listed)))
margins.sort()
print('closest to the threshold (|S1 - thr|, q0, tau, S1):', [(f'{a:.2e}', q, t, f'{v:.6f}') for a, q, t, v in margins[:6]])
