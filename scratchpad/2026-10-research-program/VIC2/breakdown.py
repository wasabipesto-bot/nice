"""Breakdown of D for survivors listed in a g4c tsv: square set, cube set, intersection vs independent model.
usage: breakdown.py k e tsv maxrows"""
import sys, os, statistics as st
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *
k, e = int(sys.argv[1]), int(sys.argv[2]); fn = sys.argv[3]; mx = int(sys.argv[4])
b = 1 << k; L = L_of(b); p = b - 1; E = L - 1 - e; BE = b ** E; rep = (BE - 1) // p
rows = [list(map(int, l.split())) for l in open(fn)][:mx]
out = []
w = 8
for r in rows:
    Dv, H, t = r[:3]
    n = H * BE + rep + t
    sq = digits(n * n, k)[::-1]; cu = digits(n ** 3, k)[::-1]
    S = set(sq[w:E] + sq[E + w:2 * E]); C = set(cu[w:E] + cu[E + w:2 * E] + cu[2 * E + w:3 * E])
    sqok = len(set(sq[w:E]) & set(sq[E + w:2 * E])) == 0
    I = len(S & C); ind = len(S) * len(C) / b
    out.append((Dv / b, len(S) / b, len(C) / (3 * (E - w)), I / ind - 1, sqok))
good = [o for o in out if o[4]]
print(f"k={k} rows={len(out)} square-disjoint={len(good)}")
for nm, i in [('D/b', 0), ('|S|/b', 1), ('cube distinct share', 2), ('intersection/independent - 1', 3)]:
    v = [o[i] for o in good]
    print(f"  {nm}: mean {st.mean(v):.4f} sd {st.pstdev(v):.4f} min {min(v):.4f} max {max(v):.4f}")
