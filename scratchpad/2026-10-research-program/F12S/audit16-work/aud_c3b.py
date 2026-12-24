#!/usr/bin/env python3
"""Audit test of C3 arc_hit as frozen, exact rationals. Part 1 for every odd ys (also ys >= 4P, which the frozen
statement allows), both ends, many addresses; part 2 on random instances that satisfy its hypotheses."""
import random
from fractions import Fraction as Fr
def floor(x): return x.numerator // x.denominator
def frac(x): return x - floor(x)
def digit(m, u): return floor((m + 1) * frac(u))
def square(m, x, e, a): return digit(m, Fr(x * x * (e + m * a), m * m))
def phase(m, x, k): return Fr(x**3 * k * (k - 1), 2) + Fr(x**3 * k, m) + Fr(x**3, m * m)
def arc(P, ys, e):
    B = ys * ys // (2 * P)
    aB = B if e == 1 else -B - 1
    c1, rho = aB // 4, aB % 4
    sig = 2 * P - (ys * ys) % (2 * P) if e == 1 else (ys * ys) % (2 * P)
    return c1, rho, sig
bad1 = n1 = 0
for P in list(range(1, 4)):
    m = 8 * P; N = 2 * P
    for ys in range(1, 24 * P, 2):
        for e in (1, -1):
            c1, rho, sig = arc(P, ys, e)
            if not (0 <= rho < 4 and 1 <= sig <= N - 1): bad1 += 1
            for a in range(-3, 3 * N + 3, max(1, N // 40)):
                u = (c1 + a * ys * ys) % N
                n1 += 1
                if square(m, 2 * ys, e, a) != 4 * u + rho + (1 if sig <= u else 0): bad1 += 1
print("part 1: instances", n1, "violations", bad1)
random.seed(11)
n2 = bad2 = 0
tries = 0
while n2 < 20000 and tries < 400000:
    tries += 1
    P = random.choice([5, 7, 11, 13, 101, 103, 1009])
    m = 8 * P; N = 2 * P
    ys = random.randrange(1, 4 * P, 2); e = random.choice((1, -1))
    c1, rho, sig = arc(P, ys, e)
    y = random.randrange(1, 4 * P)
    h = random.randrange(-20, 20); v0 = 2 * y**3 - 4 * P * h
    k0 = random.randrange(-3 * P, 3 * P); n = random.randrange(-P, P)
    base = 8 * P * y**3 * k0 + y**3 - 8 * P * P * (rho + 1) + 4 * P * sig + 8 * P * v0 * n
    C0 = (base + 16 * P * P) // (32 * P * P) + random.choice((0, 0, 0, 1, -1))
    k = k0 + 2 * n
    Qv = y**3 * (k * (k - 1)) + h * n + C0
    d = 8 * P * y**3 * k0 + y**3 - 8 * P * P * (rho + 1) + 4 * P * sig - 32 * P * P * C0 + 8 * P * v0 * n
    z = Qv % N; zt = z + (0 if sig <= z else N)
    if not (abs(d) <= 16 * P * P and 16 * P <= 4 * P * (zt - sig) + d <= 8 * P * P - 16 * P): continue
    # choose an address a with Qv = c1 + a ys^2 mod N, if one exists
    sols = [a for a in range(N) if (Qv - c1 - a * ys * ys) % N == 0]
    if not sols: continue
    for a in sols[:3]:
        n2 += 1
        if digit(m, phase(m, 2 * y, k) / m) != square(m, 2 * ys, e, a): bad2 += 1
print("part 2: instances", n2, "violations", bad2, "tries", tries)
