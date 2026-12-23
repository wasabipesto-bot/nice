#!/usr/bin/env python3
"""Random check of Proposition 1 (W2/P6-TEMPLATES.md section 2): for polynomials with nonnegative integer
coefficients, no cube coefficient is 2 or 5, and #(cube coeffs = i mod 3) = #(coeffs = i mod 3), i = 1, 2.
Usage: prop1_check.py N"""
import random
import sys

rng = random.Random(5)
N = int(sys.argv[1])
for _ in range(N):
    D = rng.randrange(0, 12)
    cmax = rng.choice([1, 2, 3, 5, 10, 100])
    a = [rng.randrange(0, cmax + 1) if rng.random() < 0.6 else 0 for _ in range(D + 1)]
    if not any(a):
        continue
    sq = [0] * (2 * D + 1)
    for i, x in enumerate(a):
        for j, y in enumerate(a):
            sq[i + j] += x * y
    cu = [0] * (3 * D + 1)
    for i, x in enumerate(sq):
        for j, y in enumerate(a):
            cu[i + j] += x * y
    assert 2 not in cu and 5 not in cu, a
    for i in (1, 2):
        assert sum(1 for c in cu if c % 3 == i) == sum(1 for x in a if x % 3 == i), a
print(f"Proposition 1 holds on {N} random polynomials (degree <= 11, coefficients up to 100)")
