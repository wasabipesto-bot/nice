"""Worked examples for the prompt: exact quantities of a few long 𝒦₃ ends."""
from fractions import Fraction as Fr
import math
for b, x, side in ((10186432, 6037740, 'J'), (2487280, 2169831, 'K'), (759688, 501432, 'J')):
    m = b - 1; M = m // 3; xp = x // 3; X = x ** 3
    t = 1 if (3 * xp ** 3 - 1) % M == 0 else -1
    P = (X - 9 * t) // m
    N0 = m * m - x * x; a0, beta = divmod(N0, m); q, s = divmod(x * x, m)
    if side == 'J':
        d0 = (Fr(-X, m) + Fr(X, m * m) - a0 - Fr(beta, m)) % 3
    else:
        d0 = (Fr(X, m * m) - q - Fr(s, m)) % 3
    print(f"b={b} m={m} M={M} x={x} x'={xp} t={t} P={P} s=x^2 mod m={s} alpha0={a0} beta={beta} q={q} side={side} delta0={float(d0):.6f}")
