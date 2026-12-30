# Referee A: the contributed control's grid counts, recomputed from its stated grid choices (arithmetic only)
# (run inline on ivory under timeout 20 / nice 19; output in control_counts.out)
from fractions import Fraction as F
from math import ceil
modes = samples = sets = empty = grids = 0
for K in (1, 2, 4, 8):
    for idx in range(5):
        m = 6*K + idx % 2
        N, xi = [(F(8*m), F(0)), (10*m+F(1, 3), F(7, 11)), (F(9*m), F(1000))][idx % 3]
        size = ceil(3*N/4 - xi) - ceil(N/2 - xi)
        nb = 12*K*K - 4*K
        grids += 1; modes += nb; samples += size*nb
        for L in [K-1, K, K+K//2, 2*K-1, 2*K]:
            sets += 2; empty += 2 if L < K else 0
print("grids", grids, "modes", modes, "sample-mode pairs", samples, "sets", sets, "empty", empty)
