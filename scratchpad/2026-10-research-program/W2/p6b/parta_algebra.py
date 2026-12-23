#!/usr/bin/env python3
"""Exact polynomial checks for the table of parta.py: equal coefficient multisets, equal square multisets, the cube
difference, its leading label t with coefficient 1, psi = 0, max square coefficient and degree.  F1, F2, F0' for
lambda = 1..LMAX.  Usage: parta_algebra.py LMAX"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import parta as P
import construct as C
LMAX = int(sys.argv[1])
ts = [4, 6, 7] + [t for t in range(9, 3 * LMAX + 28)]
worst = {}
for t in ts:
    pr = P.pair(t)
    if pr is None:
        continue
    R, Rp, g, H = pr
    if t not in P.SMALL and max(R.values()) > LMAX:
        continue
    assert sorted(R.values()) == sorted(Rp.values()), t
    s2, s2p = C.Counter(C.poly_pow_coeffs(R, 2)), C.Counter(C.poly_pow_coeffs(Rp, 2))
    assert s2 == s2p, t
    v = P.predicted(t)
    assert P.tau_ok(v, t), (t, v)
    if t in P.SMALL:
        print(f"small t={t}: R={P.SMALL[t][0]} R'={P.SMALL[t][1]} vector={sorted(v.items())} "
              f"deg={max(max(R), max(Rp))} max_square={max(s2)} max_cube={max(C.poly_pow_coeffs(R,3)+C.poly_pow_coeffs(Rp,3))}")
print(f"all pairs t in {{4,6,7,9,...}} with lambda <= {LMAX}: equal coefficient and square multisets, vector e_t + lower, psi = 0")
