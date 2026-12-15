# End-to-end on actual words: for M = 2P, every ordered omega-omega and R1 pair, u in {0.3M, L/2, L-0.3M}:
# real digits of n^2 on the four segments at j in I = (0.002M, 0.29M); check the proof's collision mechanisms exist:
# Omega: some segment pair's I-digit sets intersect. R1: a non-resonant segment pair intersects, or a class-0 hit
# (4z, 1 <= z <= 0.29M, on a non-resonant segment), or a box hit (shared with m-2's cube digits D(k)/D(-s), k,s in (0.15M,0.29M)).
import sys, math
sys.path.insert(0, sys.argv[1])
from rb import *
for P in map(int, sys.argv[2:]):
    M = 2*P; b = 4*M + 1; m = b - 1; L = (b + 4)//5
    odd = [f for f in family(M) if f[3] % 2 == 1]
    om = [f[0] for f in odd if f[0] != m - 2]
    lo, hi = int(0.15*M) + 1, int(0.29*M)
    cub = cube_digits(b, m - 2, -hi - 1, hi + 1)
    high = {cub[k] for k in range(lo, hi + 1)}; low = {cub[-s] for s in range(lo, hi + 1)}
    pairs = [(om[0], om[1], 'O'), (om[1], om[0], 'O')] + [(m - 2, x, 'R') for x in om] + [(x, m - 2, 'R') for x in om]
    for a, c, kind in pairs:
        for u in (int(0.3*M) + 1, L//2, L - int(0.3*M) - 1):
            v = L - u
            n = a*(b**u - 1)//m*b**v + c*(b**v - 1)//m
            dg = base_digits(n*n, b); dg += [0]*(2*L - len(dg))
            seg = {'bot': (0, v, 1), 'nbot': (v, min(2*v, L), 1), 'ntop': (max(2*v, L), L + v, -1), 'top': (L + v, 2*L, -1)}
            S = {}
            for name, (s0, s1, dr) in seg.items():
                js = [j for j in range(1, s1 - s0) if 1000*j > 2*M and 100*j < 29*M]
                S[name] = {dg[s0 + j] if dr == 1 else dg[s1 - 1 - j] for j in js}
            if kind == 'O':
                hits = [(x, y) for x in S for y in S if x < y and S[x] & S[y]]
                res = 'pair' if hits else 'NONE'
            else:
                res_seg = 'top' if a == m - 2 else 'bot'
                nr = [s for s in S if s != res_seg]
                hits = [(x, y) for x in nr for y in nr if x < y and S[x] & S[y]]
                cls0 = any(d % 4 == 0 and 1 <= d//4 <= 0.29*M for s in nr for d in S[s])
                box = any(S[s] & (high if a == m - 2 else low) for s in nr)
                res = ('box ' if box else '') + ('pair ' if hits else '') + ('class0' if cls0 else '') or 'NONE'
            print(P, kind, 'a=m-2' if a == m - 2 else 'c=m-2' if c == m - 2 else 'ww', 'u/M=%.3f' % (u/M), res); sys.stdout.flush()
