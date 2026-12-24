#!/usr/bin/env python3
"""cert.py b [b ...] -- a second count of the certificate numbers of Theorem 3 (W3/P1T-SMALL-PRIMES.md), written
from the definitions and independent of tally.c: no linear digit formula, no bit masks.

A node of depth i is a residue R mod b^i such that the low i base-b digits of R^2 and of R^3 are 2i distinct
values.  All nodes of depth 1..4 are enumerated by extending R to R + t*b^i for every t and taking the new digits
directly from (R')^2 mod b^(i+1) and (R')^3 mod b^(i+1) (Python integers).
Output per base: T_1 T_2 T_3 T_4, then U_4 (nodes of depth 4 with R odd) and the numbers of even nodes of depth 4
with min(v2(R), 4) = 1, 2, 3, 4.
"""
import sys


def run(b):
    T = [0] * 5
    U4 = 0
    X = [0] * 5
    level = []
    for r in range(b):
        x, y = r * r % b, r * r * r % b
        if x != y:
            level.append((r, frozenset((x, y))))
    T[1] = len(level)
    for i in range(1, 4):
        M, Bi = b ** (i + 1), b ** i
        nxt = []
        for R, L in level:
            for t in range(b):
                R2 = R + t * Bi
                s = R2 * R2 % M
                d2 = s // Bi
                if d2 in L:
                    continue
                d3 = (s * R2 % M) // Bi
                if d3 in L or d3 == d2:
                    continue
                if i < 3:
                    nxt.append((R2, L | {d2, d3}))
                else:
                    T[4] += 1
                    if R2 & 1:
                        U4 += 1
                    else:
                        v = 0
                        while v < 4 and not (R2 >> v) & 1:
                            v += 1
                        X[v] += 1
        if i < 3:
            level = nxt
            T[i + 1] = len(level)
    print(f"b={b} T: {T[1]} {T[2]} {T[3]} {T[4]}  U_4={U4}  X_4: {X[1]} {X[2]} {X[3]} {X[4]}", flush=True)


for a in sys.argv[1:]:
    run(int(a))
