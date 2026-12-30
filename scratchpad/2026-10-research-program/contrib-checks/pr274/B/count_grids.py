#!/usr/bin/env python3
# Referee B, pull request 274: count, with own exact code, the grids of the parameter set that the contributed
# check.py describes (k in {-14,-4,1,9}, xi in {0,2/3}, N in {19,53/2}, R in {1,8,53}, u,v in -2..2, n in {2,5,9})
# that meet the hypotheses of shifted_grid (bend of one sign on the open span; index speed in one closed strip
# of positive width), and how many of them have a monotone direction that is not forced (n = 2 has one increment).
from fractions import Fraction as Q
from itertools import product

LIMIT = 10_000  # size limit on the number of cases
tot = inc = dec = n2 = const = 0
cases = 0
for k, xi, N, R, u, v, n in product((-14, -4, 1, 9), (Q(0), Q(2, 3)), (Q(19), Q(53, 2)), (1, 8, 53),
                                    range(-2, 3), range(-2, 3), (2, 5, 9)):
    cases += 1
    assert cases <= LIMIT
    ts = [(k + j + xi) / N for j in range(n)]
    l, r = (2 * u + 6 * v * t for t in (ts[0], ts[-1]))
    if l * r < 0:
        continue
    sp = [Q(R) / N * (2 * u * t + 3 * v * t * t) for t in (ts[0], ts[-1])]
    lo, hi = min(sp), max(sp)
    a = lo.numerator // lo.denominator
    d = min(lo - a, a + 1 - hi)
    if d <= 0:
        continue
    tot += 1
    if l + r >= 0:
        inc += 1
    else:
        dec += 1
    if n == 2:
        n2 += 1
    if v == 0:
        const += 1  # bend constant 2u: phase quadratic, increments in arithmetic progression
print(f"parameter combinations {cases}; grids meeting the hypotheses {tot} (bend>=0: {inc}, bend<0: {dec}); "
      f"with n = 2 (monotonicity vacuous) {n2}; with v = 0 {const}")
