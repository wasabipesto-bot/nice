#!/usr/bin/env python3
"""REP.2 design (2026-11-30): exposures for a held-out test in the neighbouring length classes. For base b and total
length T = b-1 or b+1, the n with len(n^2) + len(n^3) = T (digits in base b), and the number expected in each cell
(u missing symbols, v excess copies; T = b - u + v) under independent uniform digits (occupancy; no structure factors:
this is for sizing only)."""
import math
from math import comb
def ndig(x, b):
    d = 0
    while x: x //= b; d += 1
    return d
def iroot(x, r):
    lo, hi = 0, 1
    while hi ** r <= x: hi *= 2
    while lo < hi:
        m = (lo + hi + 1) // 2
        if m ** r <= x: lo = m
        else: hi = m - 1
    return lo
def length_range(b, T):
    # n with len(n^2)+len(n^3) = T: find by walking the breakpoints b^(j/2), b^(j/3)
    pts = sorted(set([iroot(b**j - 1, 2) + 1 for j in range(1, T + 2)] + [iroot(b**j - 1, 3) + 1 for j in range(1, T + 2)]))
    out = []
    for a, c in zip(pts, pts[1:]):
        if a < c and ndig(a * a, b) + ndig(a ** 3, b) == T: out.append((a, c))
    return out
def surj(T, k):   # number of surjections from T positions onto k symbols
    return sum((-1) ** j * comb(k, j) * (k - j) ** T for j in range(k + 1))
def p_cell(b, T, u):
    k = b - u
    return comb(b, k) * surj(T, k) / b ** T
tot = {}
print("base | length b-1: N, E(1,0) E(2,1) E(3,2) | length b+1: N, E(0,1) E(1,2) E(2,3)")
for b in range(12, 47):
    row = []
    for T, cells in ((b - 1, (1, 2, 3)), (b + 1, (0, 1, 2))):
        N = sum(c - a for a, c in length_range(b, T))
        es = [N * p_cell(b, T, u) for u in cells]
        row.append((N, es))
        for u, e in zip(cells, es):
            tot.setdefault((T - b, u), []).append((b, N, e))
    print(f"{b:3d} | N {row[0][0]:.2e}  " + "  ".join(f"{e:9.2f}" for e in row[0][1]) + f" | N {row[1][0]:.2e}  " + "  ".join(f"{e:9.2f}" for e in row[1][1]))
print()
for cap in (36, 38, 40, 42, 44):
    s = {k: sum(e for b, N, e in v if b <= cap) for k, v in tot.items()}
    n = {k: sum(N for b, N, e in v if b <= cap) for k, v in tot.items()}
    print(f"bases 12..{cap}: n to enumerate {n[(-1,1)] + n[(1,0)]:.2e}; expected (2,1) {s[(-1,2)]:.0f}, (3,2) {s[(-1,3)]:.0f}, (1,2) {s[(1,1)]:.0f}, (2,3) {s[(1,2)]:.0f}; (1,0) {s[(-1,1)]:.1f}, (0,1) {s[(1,0)]:.1f}")
