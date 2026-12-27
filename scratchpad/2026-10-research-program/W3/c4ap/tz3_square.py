#!/usr/bin/env python3
"""Section 2.4 of C4-AP.md: on TZ3 the square list of D(x), x = Mx*j, is the digit string of K^2 j^2 (most significant
first), possibly without its last digit; K = Mx / (b^a0 Q-part...) i.e. x = b^a0 * K * j. 2,000 random j per split."""
import sys
import random
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from pinned import common_top, digits
from tz3 import exact, exps

rng = random.Random(13)
a = list(map(int, sys.argv[1:]))
for b, P1, P2, Q in zip(a[0::4], a[1::4], a[2::4], a[3::4]):
    L, s, e, Mx, My, lo, hi, C = exact(b, P1, P2, Q)
    a0 = exps(b)[5][0]
    B = b ** s
    whole = short = plus0 = other = 0
    for _ in range(2000):
        j = rng.randint(lo, hi)
        x = Mx * j
        xp = x // b ** a0
        assert xp * b ** a0 == x
        sq = common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s)
        dd = digits(b, xp * xp)[::-1][:s]
        if sq == dd:
            whole += 1
        elif sq == dd[:-1]:
            short += 1
        elif sq == dd + [0]:
            plus0 += 1
        else:
            other += 1
    print(f"b={b} s={s} e={e} a0={a0}: square list = digits of x'^2 (capped at s): {whole}; without the last: {short}; "
          f"followed by one 0: {plus0}; other: {other}")
