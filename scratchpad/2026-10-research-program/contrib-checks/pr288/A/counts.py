# Referee A, PR 288: the counts that the contributed notes report for their check script, recomputed from the
# stated set-up (cutoffs, grid parameters) with own code, exact rationals, no trigonometry.
from fractions import Fraction as F
from math import ceil

cut = sorted(set(range(18)) | {2 ** j + k for j in range(5, 9) for k in (-1, 0, 1)})
occ = sum((2 * L + 1) ** 2 - 1 for L in cut)
print("cutoffs:", len(cut), "max:", max(cut), "frequency occurrences:", occ)

grids = unequal = pairs = 0
for L in cut:
    if not (L <= 9 or 15 <= L <= 17):
        continue
    for case in range(3):
        m = max(1, 6 * L) + case
        w = F(1, 4 * m)
        N, xi = [(F(8 * m), F(0)), (10 * m + F(3, 7), F(5, 9)), (F(9 * m), F(1500))][case]
        counts = [0] * m
        size = 0
        for j in range(ceil(N / 2 - xi), ceil(3 * N / 4 - xi)):
            t = (j + xi) / N
            assert F(1, 2) <= t < F(3, 4)
            counts[int((t - F(1, 2)) // w)] += 1
            size += 1
        grids += 1
        unequal += len(set(counts)) > 1
        pairs += size * ((2 * L + 1) ** 2 - 1)
print("grids:", grids, "selections:", 3 * grids, "with unequal weights:", unequal, "sample-mode pairs:", pairs)
