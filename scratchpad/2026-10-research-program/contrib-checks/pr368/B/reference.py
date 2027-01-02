"""Referee B, PR 368: the per-cut hypotheses of `matched` (all except the size ones T >= 60000, b >= (32T^4)^5)
instantiated together at moderate size: a long parent unit P at scale B with its portion [P+r0, P+r0+d),
the cut u = ceil(b r0), v = floor(b (r0+d)), slow parent Q = floor(height at the portion start),
reference z = (P + r0)/B (so z^q = height/B lies in [Q/B, (Q+1)/B]), a = slope q z.
Checks: Cover (exact), a in [2/3,1], v - u >= b*depth(a) - 2; prints #both for random D with #D = floor(3b/10)."""
import math
import random
import sys
from decimal import Decimal as Dm
from fractions import Fraction as Fr

import objects as O

rng = random.Random(5)
stats = {}
for (b, B) in [(100, 1000), (40, 2000), (216, 216)]:
    for q in (Fr(3, 2), Fr(2, 3)):
        Ps = [P for P in range((B + 7) // 8, B) if O.in_band(q, Fr(P, B)) and O.in_band(q, Fr(P + 1, B))]
        n = ok = covered = 0
        minboth = None
        for P in rng.sample(Ps, min(25, len(Ps))):
            ws = O.witnesses(q, B, P)
            if not ws:
                continue
            r0, d, n0 = ws[0]
            u = int(math.ceil(Dm(b) * r0))
            v = int(math.floor(Dm(b) * (r0 + d)))
            v = min(v, b)
            Q = n0
            z = (Dm(P) + r0) / Dm(B)
            a = O.slope(q, z)
            n += 1
            lenok = Dm(v - u) >= Dm(b) * O.depth(a) - 2
            res = O.check_instance(q, b, B, P, Q, u, v, set(rng.sample(range(b), (3 * b) // 10)), "ref")
            if res is not None:
                covered += 1
            if res is not None and lenok and Dm(2) / 3 <= a <= 1:
                ok += 1
                minboth = res["both"] if minboth is None else min(minboth, res["both"])
                if res["fails"]:
                    print("FAIL", res)
        stats[(str(q), b, B)] = dict(parents=n, cover=covered, all_hyp=ok, min_both=minboth, six_per_mille=0.006 * b)
        print(str(q), b, B, stats[(str(q), b, B)], flush=True)
