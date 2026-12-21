#!/usr/bin/env python3
"""PR 155 referee B: at base 64, the share of (x, y) pairs of real-like lists whose masks are disjoint and that pass
the digit-sum sieve: these are the triples on which the method runs its progression (2*10^7 runs each)."""
import sys, random, json
sys.path.insert(0, '.')
from wl import params, top_list, low
b = 64; L, s, e, B, U = params(b)
rnd = random.Random(1553)
xs, ys = [], []
while len(xs) < 4000:
    x = rnd.randrange(U // b, U); tl = top_list(b, x)
    if len(set(tl)) == len(tl): xs.append((x, sum(1 << q for q in tl)))
while len(ys) < 4000:
    y = rnd.randrange(B); bt = low(b, y*y % B, s) + low(b, y**3 % B, s)
    if len(set(bt)) == 2 * s: ys.append((y, sum(1 << q for q in bt)))
dis = sv = 0
t = b * (b - 1) // 2
for x, hx in xs:
    for y, hy in ys:
        if hx & hy: continue
        dis += 1
        r = (x + y) % (b - 1)
        if (r*r + r**3 - t) % (b - 1) == 0: sv += 1
P = len(xs) * len(ys)
rec = dict(b=64, pairs=P, mask_disjoint=dis / P, disjoint_and_sieve=sv / P)
print(rec); open(sys.argv[1], 'a').write(json.dumps(rec) + '\n')
