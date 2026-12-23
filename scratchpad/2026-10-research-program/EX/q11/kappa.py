# density of the carry bit kappa(n) = [n^3 mod b^mu + (E_2 mod b^mu) >= b^mu] over n in J(r,s), J = [b^(L-1), b^L)
import sys
for (b, L, D) in [(3, 9, 1), (5, 7, 1), (7, 6, 1), (11, 5, 1)]:
    mu = L - D - 3; bm = b**mu; R = b**D
    lo0, hi0 = b**(L-1), b**L
    out = []
    for r in range(1, R):
        for s in (1, -(R-1)):
            u = s*bm; hs = [0, r, u, r+u]
            lo = max(lo0 - x for x in hs); hi = min(hi0 - x for x in hs)
            k = 0; tot = 0
            for n in range(lo, hi):
                z = n**3 % bm; rho = ((n+r)**3 - n**3) % bm
                k += (z + rho >= bm); tot += 1
            out.append(k/tot)
    print(f"b={b} L={L} D={D} mu={mu}: density of kappa=1 over (r,s) pairs tried: min {min(out):.4f} max {max(out):.4f}")
