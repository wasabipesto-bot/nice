#!/usr/bin/env python3
"""Lemma TZ (b) of C4-AP.md: in a TZ3 split b = P1*P2*Q every y < B with My | y and y = y0 (mod P1^s) has the
pinned E-list of y0 = (b/P1)^s * eta0. Exhaustive over all such y below B for 25 random units eta0. Usage: b P1 P2 Q ..."""
import sys
import random
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from pinned import E_list
from tz3 import exps

rng = random.Random(5)
a = list(map(int, sys.argv[1:]))
for b, P1, P2, Q in zip(a[0::4], a[1::4], a[2::4], a[3::4]):
    L, s, e, _, (a2, g2), (a0, gq) = exps(b)
    My = P2 ** g2 * Q ** gq
    B, Ps = b ** s, P1 ** s
    inv = pow(My, -1, Ps)
    members = bad = 0
    for _ in range(25):
        eta0 = rng.randrange(1, Ps)
        if eta0 % P1 == 0:
            continue
        y0 = (b // P1) ** s * eta0
        E0 = E_list(b, y0)
        e0 = (y0 % Ps) * inv % Ps
        for y in range(My * e0, B, My * Ps):
            members += 1
            bad += E_list(b, y) != E0
    print(f"b={b} P1={P1} P2={P2} Q={Q} s={s} My={My} suffixes checked={members} E-list differs={bad}")
