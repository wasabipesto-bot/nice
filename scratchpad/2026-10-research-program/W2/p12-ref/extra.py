#!/usr/bin/env python3
"""Referee extras: (1) Christoffel values 1/||G_k||^2 for Table 1 and the ratio R; (2) Lemma R spot check
(exact reproduction E_U[f psi] = f(pand) on every row, and 1/max psi <= exact M) at small (b, D)."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as F
from math import comb, prod
from reflp import ulaw, rowspec, feat, mlp, partitions


def ff(x, r):
    return prod(x - i for i in range(r))


def G2(b, k):
    tot = F(0)
    for s in range(k + 1):
        a = sum(comb(s, t) * (-1) ** (s - t) * F(b ** t, ff(b, t)) for t in range(s + 1))
        tot += comb(b, s) * a
    return tot


table = [(21, 9, 7.755e-3), (30, 5, 6.153e-2), (30, 7, 2.563e-2), (30, 9, 5.257e-3), (30, 11, 1.364e-3),
         (30, 13, 3.509e-4), (30, 15, 1.042e-4), (40, 9, 3.438e-3), (40, 11, 9.699e-4), (40, 13, 2.152e-4),
         (40, 15, 5.880e-5), (40, 17, 1.540e-5), (40, 19, 3.859e-6)]
print("Christoffel 1/||G_k||^2 (exact, k = (D-1)/2) and R = M_float * ||G_k||^2:")
for b, D, M in table:
    k = (D - 1) // 2
    g = G2(b, k)
    print(f"  b={b} D={D} k={k}: 1/||G_k||^2 = {float(1 / g):.4g}; R = {M * float(g):.3f}")


def esym(lam, j):
    e = [F(1)] + [F(0)] * j
    for c in lam:
        for r in range(j, 0, -1):
            e[r] += c * e[r - 1]
    return e[j]


def lemmaR(b, D, nodes):
    # gamma solving sum_j gamma_j (j)_s = (b)_s for s = 0..D-1 on the given nodes (square system)
    from reflp import solve_lin
    Mx = [[F(ff(j, s)) for j in nodes] for s in range(D)]
    gam = solve_lin(Mx, [F(ff(b, s)) for s in range(D)])
    U = ulaw(b)
    pand = tuple([1] * b)
    psi = {lam: sum(g * F(b ** j, ff(b, j)) * esym(lam, j) / comb(b, j) for g, j in zip(gam, nodes)) for lam in U}
    ok = all(sum(U[l] * feat(l, nu) * psi[l] for l in U) == feat(pand, nu) for nu in rowspec(D))
    mx = max(psi.values())
    Mex = mlp(b, D, verbose=False)
    print(f"Lemma R at b={b} D={D} nodes {nodes}: reproduction on all {len(rowspec(D))} rows exact: {ok}; "
          f"1/max psi = {float(1 / mx):.6g} <= M = {float(Mex):.6g}: {1 / mx <= Mex}")


lemmaR(12, 5, [8, 9, 10, 11, 12])
lemmaR(12, 5, [0, 3, 6, 9, 12])
lemmaR(16, 6, [6, 8, 10, 12, 14, 16])
lemmaR(17, 7, [5, 7, 9, 11, 13, 15, 17])
