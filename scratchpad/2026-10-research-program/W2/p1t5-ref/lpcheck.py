# lpcheck.py: the failing classes of Step 6 at i = 5, d = 3, re-evaluated with the four-cap LP bound (pairs.F_lp)
import sys; sys.path.insert(0, '.')
from pairs import F, F_lp
for q in (10007, 1000003):
    for (w, y) in ((3, 1), (4, 0), (4, 1), (5, 0)):
        one = F(5, 3, w, 0, y, q) + F(5, 3, w, 1, y, q)
        lp = F_lp(5, 3, w, 0, y, q) + F_lp(5, 3, w, 1, y, q)
        print(f"q={q} (w,y)=({w},{y}): one-cap pair {one}, four-cap LP pair {lp}; parts LP: {F_lp(5,3,w,0,y,q)}, {F_lp(5,3,w,1,y,q)}")
