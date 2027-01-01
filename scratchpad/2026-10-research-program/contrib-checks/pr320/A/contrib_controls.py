#!/usr/bin/env python3
# Referee A, PR 320: own reproduction of the numbers the notes report for the contributed sample control
# (40 cases; "18 boundary hits and 20 nonzero gaps"), from the definitions of `delta` (not from check.py's code).
# Cases: (b,r,m) in {(2,0,1),(3,1,1),(4,1,1),(6,1,2),(8,2,1)}, N in {32, 103/2}, xi in {-2, -1/4}, F in {{}, {0}},
# alphabet = digits 0..b-1, prefix word = r digits of floor(b^r t^2), floor(b^r t^3) paired, fine word likewise at b^m.
# A "hit" = a sample point whose b^m z has an integer coordinate; a "gap" = delta(clean_F) != 0 for the case.
from fractions import Fraction as Q
from itertools import product
from math import ceil, floor

def digs(b, r, v): return tuple((v // b**h) % b for h in reversed(range(r)))
def word(b, r, k): return tuple(d for pr in zip(digs(b, r, k[0]), digs(b, r, k[1])) for d in pr)
def ok(F, w): return len(set(w)) == len(w) and not (set(w) & F)
def clean(F, x, y): return int(ok(F, x) and ok(F, y) and not (set(x) & set(y)))

cases = hits = gaps = 0
for (b, r, m), N, xi, F in product([(2, 0, 1), (3, 1, 1), (4, 1, 1), (6, 1, 2), (8, 2, 1)],
                                   [Q(32), Q(103, 2)], [Q(-2), Q(-1, 4)], [frozenset(), frozenset({0})]):
    R, B = b**r, b**m
    tot = Q(0); cnt = 0
    for j in range(ceil(N / 2 - xi), ceil(3 * N / 4 - xi)):
        t = (j + xi) / N
        c = (R * t * t, R * t**3)
        k = (floor(c[0]), floor(c[1])); z = (c[0] - k[0], c[1] - k[1])
        v = (floor(B * z[0]), floor(B * z[1])); u = (floor(B // b * z[0]), floor(B // b * z[1]))
        hits += int((B * z[0]).denominator == 1 or (B * z[1]).denominator == 1)
        x = word(b, r, k)
        obs = clean(F, x, word(b, m, v))
        ref = Q(sum(clean(F, x, word(b, m, (a0 + b * u[0], a1 + b * u[1]))) for a0, a1 in product(range(b), repeat=2)), b * b)
        tot += obs - ref; cnt += 1
    cases += 1; gaps += int(tot != 0)
print("cases", cases, "boundary-hit points", hits, "cases with nonzero delta", gaps)
