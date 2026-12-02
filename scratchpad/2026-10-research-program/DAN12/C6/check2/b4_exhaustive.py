"""B4 exhaustive: for the bases where X is small (b = 20, 23, 30), average D_G over ALL x in the interval (no
sampling), for several greedy a, with the proof-like trimmed good set (lo_off=3, top_off=2) and the untrimmed one.
Reports the exact mean against the Bonferroni-4 bound and the independence value."""
import os, sys, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import b4_distinct as B
from common import *
from math import comb
for b in (20, 23, 30):
    L, t, lo, hi = B.I_bounds(b); s = round(0.0995 * b)
    for seed in range(1, 7):
        a, _ = greedy_a(b, s, rng=random.Random(seed))
        Sa = {digit(a*a, i, b) for i in range(s)} | {digit(a**3, i, b) for i in range(s)}
        xlo = -((a - lo) // b**s); xhi = (hi - 1 - a) // b**s
        for (lo_off, top_off) in [(1, 0), (3, 2)]:
            G2 = range(s + lo_off, 2*L - 1 - top_off); G3 = range(s + lo_off, 3*L - 2 - top_off); g = len(G2) + len(G3)
            tot = 0
            for x in range(xlo, xhi + 1):
                n = x * b**s + a; n2, n3 = n*n, n**3
                vals = {digit(n2, i, b) for i in G2} | {digit(n3, i, b) for i in G3}
                tot += 2*s + len(vals - Sa)
            X = xhi - xlo + 1; m = tot / X
            LB = 2*s + (b - 2*s) * sum((-1)**(j+1) * comb(g, j) / b**j for j in range(1, 5))
            IND = 2*s + (b - 2*s) * (1 - (1 - 1/b)**g)
            print(f"b={b} a={a} X={X} lo_off={lo_off} top_off={top_off} g={g}: exact mean D_G={m:.4f}  LB={LB:.4f}  indep={IND:.4f}  (mean-LB)/b={(m-LB)/b:+.4f}")
