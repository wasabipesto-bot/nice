"""Referee A: random linear blocks N_i=(B+s i) mod m, label N+lambda(N) (one rounding cut), as dft.c input.
python3 -I linstress.py b count seed > lin.in"""
import sys
from math import gcd
from fractions import Fraction
from random import Random
b, cnt, seed = map(int, sys.argv[1:4])
m = b - 1
rng = Random(seed)
blocks = []
divs = [d for d in range(1, m + 1) if m % d == 0]
for _ in range(cnt):
    g = rng.choice(divs[:max(1, len(divs) - 1)])
    s = g * rng.randrange(1, m // g)
    while gcd(s, m) != g:
        s = g * rng.randrange(1, m // g)
    M = m // g
    N = rng.choice([M, M - 1, max(1, M // 2), rng.randrange(1, M + 1)])
    beta = Fraction(rng.randrange(0, 10**6), 10**6)
    B = rng.randrange(m)
    labs = []
    for i in range(N):
        y = (B + s * i) % m
        lam = (beta + Fraction(y, m) + beta / m).__floor__()
        labs.append(y + lam)
    assert len(set(labs)) == N
    blocks.append(labs)
print(b, len(blocks), 2.0)
for L in blocks:
    print(0, len(L))
    print(' '.join(map(str, L)))
