"""Referee B, PR 16: exact small-integer checks of section 4.
 (a) d_j = m/gcd((h+jb)X, m) equals q/gcd(h+j, q), q = m/gcd(X,m)          [all h, j, X for small m]
 (b) the bin lift nu/m = p/r satisfies r h = -p mod b and r | g d_j       [same range]
 (c) (10) forcing: if q | d(h+j), R h = -P + l b and |d(-P+l+Rj)| < q then R(h+jb) = P m  [random]
 (d) binom(x-2r,2) - binom(x,2) = r(2r+1-2x)                              [range]
"""
import random
from math import gcd, comb
rng = random.Random(16)
f = dict(a=0, b=0, c_tests=0, c_hit=0, c_fail=0, d=0, n=0)
for m in range(2, 41):
    b = m + 1
    for X in range(0, m):
        g = gcd(X, m); q = m // g
        for h in range(-(b // 2) + (b % 2 == 0), b // 2 + 1):
            if h == 0: continue
            for j in range(-6, 7):
                nu = h + j * b
                f['n'] += 1
                dj = m // gcd(nu * X, m)
                if dj != q // gcd(h + j, q): f['a'] += 1
                p, r = nu // gcd(nu, m), m // gcd(nu, m)
                if (r * h + p) % b or (g * dj) % r: f['b'] += 1
for _ in range(40000):
    m = rng.randrange(2, 400); b = m + 1
    q = rng.choice([d for d in range(1, m + 1) if m % d == 0][-4:])
    h = rng.randrange(1, b); j = rng.randrange(-50, 51); R = rng.randrange(1, 40)
    P = (-R * h) % b - rng.choice([0, b]); l = (R * h + P) // b
    assert R * h == -P + l * b
    d = q // gcd(h + j, q)
    f['c_tests'] += 1
    if abs(d * (-P + l + R * j)) < q:
        f['c_hit'] += 1
        if R * (h + j * b) != P * m: f['c_fail'] += 1
for x in range(-50, 50):
    for r in range(1, 20):
        lhs = (x - 2 * r) * (x - 2 * r - 1) // 2 - x * (x - 1) // 2
        if lhs != r * (2 * r + 1 - 2 * x): f['d'] += 1
print(f)
