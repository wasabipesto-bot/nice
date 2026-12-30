"""Referee B, PR 288: the contributed control counts of NOTES.md recomputed from the stated grid choices
(cutoffs, grid parameters as the notes/check.py list them; own counting code)."""
from fractions import Fraction as F
from math import ceil, floor
Ls = sorted(set(range(18)) | {2**j + k for j in range(5, 9) for k in (-1, 0, 1)})
print("cutoffs", len(Ls), "max", max(Ls), "frequency occurrences", sum((2*L+1)**2 - 1 for L in Ls))
grids = unequal = pairs = 0
for L in Ls:
    if not (L <= 9 or 15 <= L <= 17):
        continue
    for case in range(3):
        m = max(1, 6*L) + case
        w = F(1, 4*m)
        N, xi = [(F(8*m), F(0)), (10*m + F(3, 7), F(5, 9)), (F(9*m), F(1500))][case]
        cnt = [0]*m
        size = 0
        for j in range(floor(N/2 - xi) - 2, ceil(3*N/4 - xi) + 3):
            t = (j + xi)/N
            if F(1, 2) <= t < F(3, 4):
                size += 1
                cnt[int((t - F(1, 2))/w)] += 1
        grids += 1
        unequal += len(set(cnt)) > 1
        pairs += size*((2*L+1)**2 - 1)
print("grids", grids, "unequal weights", unequal, "selections", 3*grids, "sample-mode pairs", pairs)
