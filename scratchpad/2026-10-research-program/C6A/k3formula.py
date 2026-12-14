# K3/K4 at k = 26, 27 from the proved formulas (position by position): per-third distinct pre-carry values,
# distinct digits vs N_a - Theta_a, square injectivity, G(positions) = G(columns, union2).  Usage: k3formula.py k
import sys, os, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c6a_lib import *
from union import W2, W3
from union2 import gap_union_fast
from lanebound import canonical
k = int(sys.argv[1]); t0 = time.time()
P = canonical(k); p, s, m, b = P['p'], P['s'], P['m'], P['b']
allmap = bytearray(b)
for a_ in range(3):
    u, v, w0, lam = third_consts(P, a_)
    X = excluded_rows(P, 3, a_, W3)
    Ymap = bytearray(p); dmap = bytearray(b); npos = 0; th = []
    for r in range(m):
        if r in X: continue
        X1 = (v + r * u) % p
        phi = r * v + (r * (r - 1) // 2) * u + (v + r * u) // p
        theta = p - X1 - (1 if u + X1 >= p else 0); th.append(theta)
        x = (w0 + phi) % p
        for i in range(s):
            Y = (x + lam * i) % p
            Ymap[Y] = 1; g = Y + (Y >= theta); dmap[g] = 1; allmap[g] = 1
        npos += s
    nY = Ymap.count(1); nd = dmap.count(1); Th = max(th) - min(th)
    print(f"K3 third {a_}: positions {npos}, distinct Y {nY} (disjoint: {nY == npos}), digits {nd} >= {npos} - {Th}: {nd >= npos - Th}", flush=True)
sq = bytearray(b); nsq = 0
for h_ in range(2):
    X = excluded_rows(P, 2, h_, W2)
    for i in range(s):
        W = predicted_W2(P, h_ * s + i); uu, y = W % p, W // p
        for r in range(m):
            if r in X: continue
            X1 = (y + r * uu) % p
            if h_ == 1 and X1 == 0: continue
            g = X1 + (uu + X1 >= p); sq[g] = 1; allmap[g] = 1; nsq += 1
print(f"K3 square: positions {nsq}, distinct {sq.count(1)} (injective: {sq.count(1) == nsq})")
G = allmap.count(1); Gf = gap_union_fast(P)['G']
print(f"K4 G(positions) = {G}, G(columns/lanes) = {Gf}, equal: {G == Gf}; G/b = {G/b:.6f}; 4G >= 3b: {4*G >= 3*b}  [{time.time()-t0:.0f}s]")
