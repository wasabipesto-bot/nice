#!/usr/bin/env python3
"""Referee B, PR 322: the contributed controls of check.py re-counted with own code (the contributed script is
read, not run). Own definitions: fractional digits by exact floors, word = square digits and cube digits,
clean = pairwise distinct and all in Z; ordered extensions enumerated over all b^2 pairs."""
from fractions import Fraction as Fr
from itertools import product
from math import floor, ceil

def is_clean(word, Z): return len(set(word)) == len(word) and set(word) <= Z
def choices(z, n): return max(0, z - n) * max(0, z - n - 1)

# control 1: extension cases, b = 2..5, all Z, words of length n in (0, 2, 4)
count = depleted = broken = bad = 0
for b in range(2, 6):
    for mask in range(2 ** b):
        Z = {k for k in range(b) if mask >> k & 1}
        for n in (0, 2, 4):
            for w in product(range(b), repeat=n):
                direct = sum(is_clean(w + (a1, a2), Z) for a1 in range(b) for a2 in range(b))
                if direct != choices(len(Z), n) * is_clean(w, Z): bad += 1
                count += 1
                depleted += 1 if (is_clean(w, Z) and len(Z) - n < 2) else 0
                broken += 1 if direct != 0 else 0      # direct/b^2 != direct/(b(b-1)) iff direct != 0
print(f"control 1: extension cases {count}, clean words with < 2 letters left {depleted}, wrong-denominator differences {broken}, identity failures {bad}")

# control 2: shifted samples
def digits(x, k, b): return [floor(b ** e * x) % b for e in range(1, k + 1)]
count = hits = lost = nonzero = 0
for b, i, m, N, xi in product((2, 3, 4, 6, 8, 10), range(1, 4), range(1, 4), (Fr(32), Fr(105, 2)), (Fr(-5, 4), Fr(0), Fr(1, 2))):
    if m > i: continue
    W = [j for j in range(floor(N / 2 - xi) - 2, floor(3 * N / 4 - xi) + 3) if Fr(1, 2) <= (j + xi) / N < Fr(3, 4)]
    for Z in [set(), set(range(b)), set(range(1, b)), set(range(0, b, 2))]:
        now = prev = 0
        for j in W:
            t = (j + xi) / N
            sq, cu = digits(t * t, i, b), digits(t ** 3, i, b)
            word = sq + cu
            hits += 1 if ((b ** i * t * t).denominator == 1 or (b ** i * t ** 3).denominator == 1) else 0
            now += is_clean(word, Z)
            prev += is_clean(sq[:-1] + cu[:-1], Z)
            if cu[0] == 0:   # first fractional digit of the cube is a zero: drop it
                lost += 1 if is_clean(word, Z) != is_clean(sq + cu[1:], Z) else 0
        diff = Fr(now, len(W)) - Fr(choices(len(Z), 2 * (i - 1)), b * b) * Fr(prev, len(W))
        nonzero += 1 if diff != 0 else 0
        count += 1
print(f"control 2: samples {count}, boundary hits {hits}, leading-zero failures {lost}, nonzero gaps {nonzero}")
