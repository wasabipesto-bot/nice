#!/usr/bin/env python3
# Referee B: the rows of the contributed table, recomputed with OWN code (own.py); the histories and
# sets are taken from check.py as data: lower pair letters (1, 2) (r = 1), frozen pair digits (3, 4) at
# word position 0 (k = 1), word classes from the integers b^m - 4b + 3 and b^m - 8b + 4, m = n + 3.
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from own import Case, grouped, brute, tests, Dof, bounds, windows
rows = [(5, 12, 1, 29, {29}), (5, 4, 1, 19, {19}), (7, 4, 1, 7, {7}), (9, 2, 1, 8, {8}), (27, 1, 1, 5, {5}),
        (61, 2, 3, 7, {7, 8, 11}), (10000001, 2, 3, 7, {7, 8, 11})]
only = sys.argv[1:] and int(sys.argv[1])
for idx, (p, R, n, z, F) in enumerate(rows):
    if only is not None and only != '' and only is not False and idx != only:
        continue
    b = p * R; m = n + 3; T = 2 * (n + 1)
    roots = (b ** m - 4 * b + 3, b ** m - 8 * b + 4)
    cs = Case(p, R, n, 1, roots, ([3], [4]), extra=(1, 2))
    u = 1 - Fr(4, b)
    bins, words = tests(cs)
    D = Dof(u, bins, words, n)
    B = bounds(p, R, n, u, D, len(F))
    for slot in (0, 1):
        P = grouped(cs, slot, z, F, 'draw')
        M = grouped(cs, slot, z, F, 'prop')
        H = M * p ** T
        line = f"p={p} R={R} n={n} slot={slot} H={H} residual={float(abs(b*u*P-1)):.7g}"
        if b ** T <= 10 ** 7:
            Pb = brute(cs, slot, z, F, 'draw'); Mb = brute(cs, slot, z, F, 'prop')
            line += f" brute_agrees={(Pb == P and Mb == M)}"
        line += (f" D={float(D):.4g} window={windows(p, R, n)} uniform={float(B['uniform']):.6g}"
                 f" rounding={float(B['rounding']):.6g} precise={float(B['precise']):.6g}"
                 f" 2P-mutant={float(abs(b*u*2*P-1)):.4g}")
        print(line, flush=True)
