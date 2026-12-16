#!/usr/bin/env python3
"""XII-15 exp2: exact ends of every class digit (classdig + bridge2 endslist) at the targeted bases; the observed
maximal end per class and shape, against Law A and Law B of XII15 PROOF.md section 13.4.
usage: analyse_cls.py ends_cls.out tagfiles...   (prints the report; writes cls_digits.jsonl)"""
import sys, json, math
from collections import defaultdict, Counter

sys.argv, args = [sys.argv[0], 'x'], sys.argv[1:]
src = open(__file__.replace('analyse_cls.py', 'analyse.py')).read().replace('\nmain()\n', '\n')
exec(src)
ends_path = args[0]
tags = {}
for t in args[1:]:
    for ln in open(t):
        w = ln.split()
        if len(w) == 2: tags[int(w[0])] = w[1]


def shape_cat(m):
    s = shape(m)
    G, H, sh = s['G'], s['H'], s['sh']
    if sh == 'smooth':
        f = factor(m)
        return 'pp' if len(f) == 1 else 'smooth'
    if sh == 'G*P':
        if H < m ** 0.5 and len(factor(m)) <= 2 and max(factor(m).values()) > 1: return 'pp'
        return f'{G}·P'
    if sh == 'G*P1*P2':
        p1 = s['p1']; p2 = H // p1
        if p1 == p2: return f'{G}·p²'
        if p1 > m ** (1 / 3) / 2: return f'{G}·P1·P2(bal)'
        return f'{G}·p1·P(p1={p1})'
    return f'{G}·H3'


rows = []
for ln in open(ends_path):
    w = ln.split()
    if not w or w[0] != 'X': continue
    b, x, J, K = map(int, w[1:])
    m = b - 1
    if m < 10000: continue
    c = classify(m, x)
    key = (c['g'], c['Q'], abs(c['tau']))
    e = max(J, K)
    lb = lawB(m, x, c) if c['g'] >= 2 and c['Q'] > 0 else None
    la = (c['g'] - 2 * c['Q']) / abs(c['tau']) if c['g'] >= 2 and not c['cube'] and c['Q'] > 0 else None
    rows.append(dict(b=b, m=m, x=x, J=J, K=K, e=e, cls=key, cube=c['cube'], in25=key in CL25, in15=key in CL15,
                     lawA=la, lawB=lb[0] if lb else None, lawBD=lb[3] if lb else None, cat=shape_cat(m), tag=tags.get(b, '')))
with open('cls_digits.jsonl', 'w') as f:
    for r in rows: f.write(json.dumps(r) + '\n')
print(f"class/slow digits with exact ends, m >= 10^4: {len(rows)} in {len(set(r['b'] for r in rows))} bases")
vb = [r for r in rows if r['lawB'] is not None and r['e'] > r['lawB']]
print(f"Law B ([W-D] corollary, class representation) violations: {len(vb)} of {sum(1 for r in rows if r['lawB'] is not None)}")
for r in vb[:10]: print("  ", r)
va = [r for r in rows if r['lawA'] is not None and r['e'] > r['lawA'] * r['m'] + 3.5 * math.sqrt(r['m'])]
print(f"Law A violations beyond +3.5√m: {len(va)}")
for r in va[:10]: print("  ", r)
long_ = [r for r in rows if r['e'] >= -(-r['m'] // 10)]
print(f"digits with an end >= m/10 here: {len(long_)}; shapes: {Counter(r['cat'] for r in long_).most_common(20)}")
l40 = [r for r in rows if r['e'] >= -(-3 * r['m'] // 40)]
print(f"digits with an end >= 3m/40 here: {len(l40)}; shapes: {Counter(r['cat'] for r in l40).most_common(20)}")
print(f"  of them outside the 25 classes: {[(r['m'], r['x'], r['cls'], round(r['e']/r['m'],4)) for r in l40 if not r['in25']][:10]}")
# table: class in CL25, shape category -> max e/m, at m, max e/lawB, lawA
T = defaultdict(lambda: [0.0, 0, 0.0, 0, None])
for r in rows:
    if not r['in25']: continue
    k = (r['cls'], r['cat'])
    t = T[k]
    if r['e'] / r['m'] > t[0]: t[0] = r['e'] / r['m']; t[1] = r['m']
    if r['lawB']: t[2] = max(t[2], r['e'] / r['lawB'])
    t[3] += 1
    t[4] = r['lawA']
print("\nclass (g,Q,|τ|) | shape | max e/m @ m | max e/LawB | n digits | Law A α")
for k in sorted(T, key=lambda k: (k[0], k[1])):
    t = T[k]
    print(f"{str(k[0]):14s} {k[1]:24s} {t[0]:.5f} @ {t[1]:>9d}  {t[2]:.3f}  {t[3]:5d}  {('%.4f' % t[4]) if t[4] is not None else 'cube'}")
# G = 7 detail
print("\nm = 7P: every class digit with g = 7 (largest 15 ends/m)")
g7 = sorted([r for r in rows if r['cls'][0] == 7 and r['cat'] == '7·P'], key=lambda r: -r['e'] / r['m'])
for r in g7[:15]: print(f"  m={r['m']} x={r['x']} J={r['J']} K={r['K']} e/m={r['e']/r['m']:.5f} cls={r['cls']} LawB={r['lawB']}")
print(f"  {len(g7)} digits in {len(set(r['m'] for r in g7))} bases m = 7P; max e/m {max((r['e']/r['m'] for r in g7), default=0):.5f}")
mx7 = defaultdict(float)
for r in rows:
    if r['cat'] == '7·P': mx7[r['m']] = max(mx7[r['m']], r['e'] / r['m'])
print(f"  over all class digits at m = 7P: max e/m {max(mx7.values(), default=0):.5f}; bases {len(mx7)}")
