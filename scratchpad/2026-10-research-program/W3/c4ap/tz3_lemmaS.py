#!/usr/bin/env python3
"""Lemma TZ (a) of C4-AP.md: on a TZ3 family the pinned window of (x, y) equals that of (0, y), and
n^3 = y^3 (mod b^(L+s)), for x in F_x, y in F_y (My | y). 300 random pairs per split. Usage: b P1 P2 Q ..."""
import sys
import random
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from pinned import join_window
from tz3 import exact

rng = random.Random(9)
a = list(map(int, sys.argv[1:]))
for b, P1, P2, Q in zip(a[0::4], a[1::4], a[2::4], a[3::4]):
    L, s, e, Mx, My, lo, hi, C = exact(b, P1, P2, Q)
    B = b ** s
    bad = 0
    for _ in range(300):
        x = Mx * rng.randint(lo, hi)
        y = My * rng.randrange(0, -(-B // My))
        n = x * B + y
        bad += join_window(b, x, y) != join_window(b, 0, y) or (n ** 3 - y ** 3) % b ** (L + s) != 0
    print(f"b={b} P1={P1} P2={P2} Q={Q} s={s} e={e} |F_x|={hi - lo + 1} pairs=300 failures={bad}")
