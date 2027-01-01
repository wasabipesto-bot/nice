#!/usr/bin/env python3
# Referee B, PR 316: the contributed control counts recomputed from the definitions (own code, exact rationals).
# Parameter list as the notes/check describe it: (N, xi) in five pairs, R in (1,3,5,8), H in (1,2,5) with 4H <= N.
from fractions import Fraction as Q
from math import floor, ceil
def fr(x): return x - floor(x)
cases = 0; wr = [0, 0]; hits = 0; partial = 0
for N, xi in [(Q(8), Q(0)), (Q(32), Q(-1)), (Q(385, 3), Q(-1, 7)), (Q(256), Q(0)), (Q(512), Q(1, 2))]:
    W = range(ceil(N / 2 - xi), ceil(3 * N / 4 - xi))
    ts = [(j + xi) / N for j in W]
    assert all(Q(1, 2) <= t < Q(3, 4) for t in ts)
    for R in (1, 3, 5, 8):
        for H in (1, 2, 5):
            if 4 * H > N: continue
            cases += 1; eps = Q(R * H) / N
            strip = [any(min(fr(x), 1 - fr(x)) <= 4 * eps for x in (R * t * t, R * t ** 3)) for t in ts]
            partial += sum(strip) < len(ts)
            hits += sum(any(fr(x) == 0 for x in (R * t * t, R * t ** 3)) for t in ts)
            for h in range(H):
                s = Q(h) / N
                for t in ts:
                    for i, p in enumerate((2, 3)):
                        wr[i] += floor(R * t ** p) != floor(R * (t + s) ** p)
print(f"cases {cases}; prefix changes per coordinate {wr}; sample points with an integer coordinate {hits}; cases with strips short of the whole sample {partial}")
