"""Referee A: choose sample words.  python3 -I words.py b seed -> lines 'b a c u v tag'"""
import sys
from math import gcd
from random import Random

b, seed = int(sys.argv[1]), int(sys.argv[2])
rng = Random(seed)
m = b - 1
L = -(-b // 5)
out = []
a, c = rng.randrange(2, m), rng.randrange(1, m)
out.append((a, c, L // 2, L - L // 2, 'generic-half'))
out.append((a, c, 2 * L // 3, L - 2 * L // 3, 'generic-2/3'))
out.append((rng.randrange(2, m), rng.randrange(1, m), L - 1, 1, 'short-v1'))
out.append((rng.randrange(2, m), rng.randrange(1, m), 2, L - 2, 'short-u2'))
# slow-type digit: x^3 = tau (mod m) with small |tau| and small gcd(x^2, m)
best = []
for x in range(2, m):
    g = gcd(x * x, m)
    if g > 40:
        continue
    t = pow(x, 3, m)
    t = t - m if 2 * t > m else t
    if t != 0 and abs(t) <= 64:
        best.append((abs(t), g, x, t))
best.sort()
if best:
    _, g, x, t = best[0]
    y = best[1][2] if len(best) > 1 else rng.randrange(1, m)
    out.append((x, rng.randrange(1, m), L // 2, L - L // 2, f'slow-a(x3={t},g={g})'))
    out.append((x, y, 3 * L // 4, L - 3 * L // 4, f'slow-both(x3={t})'))
for a, c, u, v, tag in out:
    print(b, a, c, u, v, tag)
