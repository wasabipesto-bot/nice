# t4: collision statistic H^3 * sum_a p_a^2 of the three increments (43) at block resolution (local increment lemma (44)).
# b=7, L=6, mu=5, r=1, S=1 (u=7^5), n over the turn-1 range; uniform-like value is about 1 + H^3/N.
import sys
from collections import Counter
b, L = 7, 6; mu = L-1; r = 1; S = 1; u = S*b**mu
ns = range(b**(L-1), b**L - u - r); N = len(ns)
def cell(num, den, H): return (H*(num % den))//den
for (h, v) in [(1,0),(1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(2,1),(2,2),(2,3)]:
    H = b**h; T = b**(v+h)
    cnt = Counter()
    for n in ns:
        y = cell(3*r*n*n+3*r*r*n+r**3, b**mu*T, H)
        z = cell(3*S*n*n+3*S*S*b**mu*n+S**3*b**(2*mu), T, H)
        c = cell(6*r*S*n+3*r*S*(r+u), T, H)
        cnt[(y,z,c)] += 1
    coll = H**3*sum(k*k for k in cnt.values())/N**2
    interior = (H*H <= T <= N//H)
    print(f"h={h} v={v} H={H} T=7^{v+h} interior(42,gamma=0)={interior} H^3*sum p^2={coll:.3f} uniform~{1+H**3/N:.3f} cells_hit={len(cnt)}")
