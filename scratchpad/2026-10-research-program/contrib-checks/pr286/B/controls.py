"""Referee B, PR 286: the contributed controls (NOTES.md 'Measured only') recounted with my own code, from the
parameter list stated in check.py (read, not run): K in (1,2,4,8,27), beta in (1/16,1/3,1/2,3/4,1); grids for
K <= 8 with m = 6K + (idx mod 2), (N, xi) = (8m, 0), (10m + 1/3, 7/11), (9m, 1000) by idx mod 3."""
from fractions import Fraction as F
from math import floor, ceil
from collections import Counter
c = Counter()
betas = [F(1, 16), F(1, 3), F(1, 2), F(3, 4), F(1)]
for K in (1, 2, 4, 8, 27):
    band = [(u, v) for u in range(-2*K, 2*K+1) for v in range(-2*K, 2*K+1) if K <= max(abs(u), abs(v)) < 2*K]
    assert len(band) == 12*K*K - 4*K
    for idx, b in enumerate(betas):
        c["shells"] += 1; c["pairs"] += len(band)
        c["K b^3 = 1"] += (K*b**3 == 1)
        for (u, v) in band:
            if v == 0:
                c["v=0"] += 1; continue
            t = F(-u, 3*v)
            c["endpoints"] += t in (F(1, 4), F(1))
            if not (F(1, 4) <= t <= 1): continue
            X = b*u*u/(3*v); d = X - floor(X); d = min(d, 1-d)
            small = b**3*K <= 1
            hit = (d <= 2*b) if small else (d**3*K <= 8)
            c["hit"] += hit
            c["radius tie"] += hit and ((small and d == 2*b) or (not small and d**3*K == 8))
            c["nonresonant vertex"] += not hit
        if K > 8: continue
        m = 6*K + idx % 2
        N, xi = [(F(8*m), F(0)), (10*m + F(1, 3), F(7, 11)), (F(9*m), F(1000))][idx % 3]
        js = [j for j in range(floor(N/2 - xi) - 3, ceil(3*N/4 - xi) + 3) if F(1, 2) <= (j + xi)/N < F(3, 4)]
        w = F(1, 4*m)
        cnt = Counter(int(((j + xi)/N - F(1, 2)) // w) for j in js)
        c["grids"] += 1; c["modes"] += len(band); c["sample-mode pairs"] += len(js)*len(band)
        c["nonuniform grids"] += len(set(cnt[i] for i in range(m))) > 1
        c["sets"] += 10; c["empty sets"] += 2
open("controls.txt", "w").write("\n".join(f"{k}: {v}" for k, v in sorted(c.items())) + "\n")
