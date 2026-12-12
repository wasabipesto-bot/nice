"""X11: Lemma 3.6 signs (and lengths, Lemma 4.3) under extreme lifts, many bases, count formula level (no real ints)."""
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from cb import *
from x2_root import build, check
n = 0
for b in (7, 8, 10, 13, 16, 20, 22, 26):
    p = b - 1
    for M0 in (1,):
        m = 2 * (p - 1) * M0
        for pat in ("max", "alt", "rand"):
            rng = random.Random(b * 7 + M0)
            L = {"max": [4 * p - 1] * m, "alt": [(4 * p - 1) * (i % 2) for i in range(m)],
                 "rand": [rng.randrange(4 * p) for _ in range(m)]}[pat]
            for q in (1, 3):
                I = build(b, q, M0, "ord", seed=b + q, lifts=L)
                check(I, real=False)
                n += 1
print(f"X11 PASS: Lemma 3.6 (all bulk square columns, macro and high-part signs), Lemma 4.3, lengths: {n} roots, b in 7,8,10,13,16,20,22,26, lifts max/alternating/random")
