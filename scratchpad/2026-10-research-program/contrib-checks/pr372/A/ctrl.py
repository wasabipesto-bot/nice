"""Referee A, pull request 372: the counts reported in NOTES.md (77, 123, 35, 8, 192, 252), own code.

The sample is the one the notes' script describes (t = i/600 on [1/2, 2/3) with fast t^2 and on
[2/3, 199/200) with fast t^3; scale pairs (B, b) = (1000,1000), (1728,100), (512,37), (216,64);
portion [x, x + d(a)], x = B t^f, P = floor x, Q = floor(B t^s)).  Written from that description;
heights compared through integer powers.  Also: for every portion of the sample, the full Cover check
on the inward cut, and on the outward cut where it differs (which fields fail).
"""
from fractions import Fraction as Fr
from math import floor, ceil
from collections import Counter
from geom import hcmp, hfloor, cover_fail, band_ok

C = Counter()
for f, s, L, R in ((2, 3, Fr(1, 2), Fr(2, 3)), (3, 2, Fr(2, 3), Fr(199, 200))):
    q = Fr(s, f)
    for B, b in ((1000, 1000), (1728, 100), (512, 37), (216, 64)):
        for i in range(ceil(600 * L), ceil(600 * R)):
            t = Fr(i, 600)
            x = B * t**f
            P, Q = floor(x), floor(B * t**s)
            assert Q == hfloor(q, B, x)
            a = q * t**(s - f)                    # slope q (x/B)^(q-1) = q t^(s-f), rational here
            d = Fr(3, 10) * (1 + 1 / a) + Fr(1, 100)
            y = x + d
            if 8 * min(P, Q) < B or y > min(P + 1, B * R**f) or hcmp(q, B, y, Q + 1) > 0:
                continue
            assert band_ok(q, x / B) and band_ok(q, y / B)
            key = "t^%d" % f
            C[key + " portions"] += 1
            Xs, Ys = b * (x - P), b * (y - P)
            u, v = ceil(Xs), floor(Ys)
            C[key + " tied(one end at least)"] += (Xs == u) or (Ys == v)
            C[key + " tied both"] += (Xs == u) and (Ys == v)
            row_ok = b <= B and 8 * P >= B and P + 1 <= B and b * B >= 10000
            C[key + " row_ok"] += row_ok
            assert not cover_fail(q, B, b, P, Q, u, v)
            uo, vo = floor(Xs), ceil(Ys)
            if (uo, vo) != (u, v):
                C[key + " outward differs"] += 1
                fo = cover_fail(q, B, b, P, Q, uo, vo)
                kinds = sorted({z if isinstance(z, str) else z[0] for z in fo})
                C[key + " outward Cover fails: " + (",".join(kinds) or "none")] += 1
            # sampled child portions of length 19/25 at r in {u, v-1, (u+v)//2}
            m = b * B
            for r in {u, v - 1, (u + v) // 2}:
                k = b * P + r
                lab = hfloor(q, m, k)
                if hcmp(q, m, k + Fr(19, 25), lab + 1) <= 0:
                    assert 0 <= lab - b * Q < b and 0 <= r < b
                    C[key + " sampled children"] += 1
for k in sorted(C):
    print(k, C[k])
