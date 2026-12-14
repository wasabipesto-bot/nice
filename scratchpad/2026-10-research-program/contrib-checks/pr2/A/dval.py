"""Referee A: big-integer reference for dcount.c.  Prints 'b a c u v D'."""
import random, sys
rng = random.Random(7)
def digs(N, b):
    s = set()
    while N:
        N, d = divmod(N, b); s.add(d)
    return s
rows = [(10, 6, 9, 1, 1)]
for _ in range(300):
    b = rng.randrange(5, 2500)
    L = -(-b // 5)
    if L < 2: continue
    u = rng.randrange(1, L)
    rows.append((b, rng.randrange(1, b), rng.choice([0, rng.randrange(b), b - 1]), u, L - u))
for b, a, c, u, v in rows:
    m, L = b - 1, u + v
    n = a * (b**L - b**v) // m + c * (b**v - 1) // m
    D = len(digs(n * n, b) | digs(n**3, b))
    print(b, a, c, u, v, D)
