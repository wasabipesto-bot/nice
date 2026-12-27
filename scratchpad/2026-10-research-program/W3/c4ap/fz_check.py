#!/usr/bin/env python3
"""Lemma FZ of C4-AP.md section 2.1: b^a | x with 2a >= s+e+2 forces 0 into D(x) (pinned D_list of pinned.py).
For each base and each a from 1 to s+e-1, every valid x = b^a * x' (all of them, or a random 3000): share with 0 in D(x)."""
import sys
import random
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from pinned import root_len, D_list

rng = random.Random(3)
for b in map(int, sys.argv[1:]):
    L = root_len(b)
    s = L // 2
    e = L - 2 * s
    lo, hi = b ** (s + e - 1), b ** (s + e)
    for a in range(1, s + e):
        xs = range(-(-lo // b ** a), (hi - 1) // b ** a + 1)
        if xs.stop - xs.start > 3000:
            xs = [rng.randrange(xs.start, xs.stop) for _ in range(3000)]
        z = sum(0 in D_list(b, b ** a * xp) for xp in xs)
        print(f"b={b} s={s} e={e} a={a} 2a>=s+e+2:{2 * a >= s + e + 2} tested={len(xs)} with_0_in_D={z}")
