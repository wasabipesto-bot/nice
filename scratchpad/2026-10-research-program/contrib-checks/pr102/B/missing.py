import sys
sys.path.insert(0, '.')
from gen import TABLE, EXCL, ROWS
from math import gcd
have = set(); haveq = set()
for l in open('excl.all.ends'):
    f = l.split(); haveq.add((int(f[5]), int(f[6]), int(f[7]), int(f[8])))
    if f[11] == '1': have.add((int(f[5]), int(f[7]), int(f[8])))
miss = [tr for tr in EXCL if tr not in have]
print("excluded triples with an in-table digit:", len(EXCL) - len(miss), "missing:", len(miss))
for (g, Q, t) in miss:
    rows = [(d, ROWS[(g, d)][0]) for (gg, d) in ROWS if gg == g and (g, d, Q, t) in TABLE]
    div = [(d, gcd(g, Q * st), t % gcd(g, Q * st) == 0) for d, st in rows]
    print((g, Q, t), "rows/divisibility:", div)
