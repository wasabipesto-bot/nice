#!/usr/bin/env python3
"""Section 2.4 of C4-AP.md: on TZ3 the cube list of D(x), x = b^a0 * x', is a leading segment of the digits of x'^3;
its length distribution. 2,000 random j per split. Usage: b P1 P2 Q ..."""
import sys
import random
from collections import Counter
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from pinned import common_top, digits
from tz3 import exact, exps

rng = random.Random(17)
a = list(map(int, sys.argv[1:]))
for b, P1, P2, Q in zip(a[0::4], a[1::4], a[2::4], a[3::4]):
    L, s, e, Mx, My, lo, hi, C = exact(b, P1, P2, Q)
    a0 = exps(b)[5][0]
    B = b ** s
    seg = 0
    lens = Counter()
    for _ in range(2000):
        x = Mx * rng.randint(lo, hi)
        xp = x // b ** a0
        cu = common_top(b, (x * B) ** 3, (x * B + B - 1) ** 3, s)
        seg += cu == digits(b, xp ** 3)[::-1][:len(cu)]
        lens[len(cu)] += 1
    print(f"b={b} s={s} e={e}: cube list a leading segment of x'^3 in {seg}/2000; lengths {sorted(lens.items())}")
