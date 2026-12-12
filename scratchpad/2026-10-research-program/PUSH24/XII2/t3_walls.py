import sys, os, math, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib3 import *
bad = n = 0; random.seed(4)
for b in range(1000, 20000):
    m = b - 1
    if m % 3 or m % 9 == 0: continue
    M = m // 3
    if random.random() > 0.15: continue
    for x, t, Pp in g3fam(b):
        P = 3 * Pp
        ds = [1] + [p for p in factor(M) if p % 2]
        for d in ds:
            w = g3_walls(M, t, Pp, d)
            if w is None: continue
            S0, sig, s, e0f = w
            for i in range(-3, 4):
                S = S0 + i * sig; e0 = e0f(S); Xt = 9 * t * (S - 1) + 2 * P
                n += 1
                if (e0 * Xt) % (2 * m) or (s * Xt) % (4 * m) or (S - e0) % 2 or e0 > s: bad += 1; print("bad", b, x, d, S)
print("walls checked", n, "bad", bad)
