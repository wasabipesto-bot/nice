#!/usr/bin/env python3
"""merge every digit with an exact end (all sources, m >= 10^4) and tabulate max e/m by class (the 25 of Theorem S')
and shape; Law A alpha; Law B' gap/m at the maximising digit; e/LawB'."""
import json, sys, math
from collections import defaultdict
sys.argv=['x','x']; exec(open('analyse.py').read().replace('\nmain()\n', '\n')); exec('def shape_cat' + open('analyse_cls.py').read().split('def shape_cat')[1].split('\nrows = []')[0])
srcs = ['an_elines/digits_b2.jsonl', 'an_all/digits_b2.jsonl', 'an_five/digits_b2.jsonl', 'an_fam/digits_b2.jsonl', 'cls_digits_b2.jsonl']
best = {}
for s in srcs:
    for ln in open(s):
        r = json.loads(ln)
        if r['m'] < 10000: continue
        k = (r['b'], r['x'])
        if k not in best or r['e'] > best[k]['e']: best[k] = r
T = defaultdict(lambda: [0.0, None, 0, 0.0])
for r in best.values():
    cls = tuple(r['cls'])
    if cls not in CL25: continue
    cat = r.get('cat') or shape_cat(r['m'])
    if 'p1=' in cat: cat = cat.split('(')[0] + '(p1<=' + ('31)' if int(cat.split('=')[1][:-1]) <= 31 else '1009)')
    k = (cls, cat); t = T[k]
    if r['e'] / r['m'] > t[0]:
        t[0] = r['e'] / r['m']; t[1] = (r['m'], round(r['lawB2'][3] / r['m'], 4) if r.get('lawB2') else None)
    t[2] += 1
    if r.get('lawB2'): t[3] = max(t[3], r['e'] / r['lawB2'][0])
print("| class (g;Q;|τ|) | in 15 | Law A α | shape | n | max e/m | at m | Law B′ gap/m there | max e/LawB′ |")
print("|---|---|---|---|---|---|---|---|---|")
for k in sorted(T):
    cls, cat = k; t = T[k]
    la = (cls[0] - 2 * cls[1]) / cls[2]
    cube = is_rat_cube((cls[2] // cls[0]) ** 2, cls[1] ** 2 * cls[0])
    print(f"| {cls} | {'yes' if cls in CL15 else 'no'} | {'cube' if cube else '%.4f' % la} | {cat} | {t[2]} | {t[0]:.4f} | {t[1][0]} | {t[1][1]} | {t[3]:.3f} |")
