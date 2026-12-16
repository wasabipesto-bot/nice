#!/usr/bin/env python3
"""XII-16 test W2b: the data statement "[W-D] holds with q D >= 2" (pairs c -+ qD, c -+ 2qD) is false: search for
wall centres INSIDE the end range |k| <= L at which neither pair collides, with q D = 2 and 6 |tau| q D^2 <= m.
For each failure also print what Proposition 4 says (H even, |rho| < 2 eps') and that the pairs (2, 6) of
Corollary 5(b) do collide when its hypothesis holds.
usage: w2b_qD2.py LO HI"""
import sys
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from wl import *

lo, hi = int(sys.argv[1]), int(sys.argv[2])
tot = 0
fails = []
b6 = [0, 0]
for m in range(lo, hi):
    b = m + 1
    L = -(-b // 5)
    for q, D in ((1, 2), (2, 1)):
        if m % D:
            continue
        N = m // D
        for x in range(1, m):
            X = x * x * x
            t = centred(q * X, m)
            if t == 0 or 6 * abs(t) * q * D * D > m:
                continue
            z = (q * X - t) // m
            W = walls(m, q, t, z, D, 'I')
            if W is None:
                continue
            s0, stp = W
            s = s0 - stp * ((s0 + 2 * L) // stp)
            while s <= 2 * L:
                c = s // 2
                if abs(c) + 4 <= L:
                    tot += 1
                    if not (Z(b, X, c - 2) == Z(b, X, c + 2) or Z(b, X, c - 4) == Z(b, X, c + 4)):
                        hyp_b = D * abs(t) * (4 * 2 + 4 + Fr(4, m)) <= m
                        ok26 = Z(b, X, c - 2) == Z(b, X, c + 2) or Z(b, X, c - 6) == Z(b, X, c + 6)
                        fails.append((b, x, q, t, D, c, hyp_b, ok26))
                        if hyp_b:
                            b6[0] += 1
                            b6[1] += (not ok26)
                s += stp
print("walls with qD = 2, 6|tau|qD^2 <= m, all four positions within |k| <= L:", tot)
print("neither of the pairs (c-+2, c-+4) collides:", len(fails))
print("of these, Corollary 5(b) applies:", b6[0], " and its pairs (c-+2, c-+6) fail:", b6[1])
for f in fails[:40]:
    print("FAIL b=%d x=%d q=%d tau=%d D=%d c=%d  hyp(b)=%s pairs(2,6) collide=%s" % f)
