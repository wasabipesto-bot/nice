#!/usr/bin/env python3
"""XII-15 exp2: summaries of analyse.py output (digits.jsonl, pairs.jsonl) against section 13 of XII15 PROOF.md.
usage: report.py DIR [tagsfile]"""
import sys, json, math
from collections import defaultdict, Counter

D = sys.argv[1]
tags = {}
if len(sys.argv) > 2:
    for ln in open(sys.argv[2]):
        b, t = ln.split(); tags[int(b)] = t
dig = [json.loads(l) for l in open(D + '/digits.jsonl')]
prs = [json.loads(l) for l in open(D + '/pairs.jsonl')]


def factor(n):
    f = {}; p = 2
    while p * p <= n:
        while n % p == 0: f[p] = f.get(p, 0) + 1; n //= p
        p += 1 if p == 2 else 2
    if n > 1: f[n] = f.get(n, 0) + 1
    return f


def isprime(n): return n > 1 and factor(n) == {n: 1}


def fstr(m): return '·'.join(f"{p}^{e}" if e > 1 else f"{p}" for p, e in sorted(factor(m).items()))


def is23(m):
    while m % 2 == 0: m //= 2
    while m % 3 == 0: m //= 3
    return m == 1


def GPform(m, Gs):
    return [G for G in Gs if m % G == 0 and isprime(m // G)]


def congr(m): return m % 5 != 0 and m % 4 != 2


def shape_label(r):
    G, sh = r['s_G'], r['s_sh']
    if sh == 'smooth': return 'smooth'
    if sh == 'G*P': return f"{G}·P"
    if sh == 'G*P1*P2': return f"{G}·P1·P2"
    return f"{G}·H(≥3 primes)"


def struct134(m, r):
    """section 13.4 (1)-(3): G = 7-smooth part."""
    G, H = r['s_G'], r['s_H']
    if G in (3, 4, 7, 8, 9) and isprime(H): return '(1)'
    if G in (3, 4, 7, 8, 9) and r['s_sh'] == 'G*P1*P2' and r['s_p1'] > math.sqrt(m) / 255: return '(2)'
    if G > math.sqrt(m / 648): return '(3)'
    return 'NONE'


out = []
P = out.append
bases_long = defaultdict(list)
for r in dig:
    if r['long10']: bases_long[r['m']].append(r)
P(f"## {D}: {len(dig)} digits with an end >= ceil(3m/40) (or >= h for elines), {len(bases_long)} bases with an end >= ceil(m/10)")
# Conjecture L
viol = []
for m, rs in sorted(bases_long.items()):
    if not congr(m): continue
    if GPform(m, (3, 4, 8, 9)) or is23(m): continue
    viol.append((m, rs))
P(f"\n### Conjecture L (5∤m, m≢2 mod 4, end >= ceil(m/10)): {len(viol)} bases outside 'G·P, G∈{{3,4,8,9}}, or 2^i3^j'")
for m, rs in viol[-40:]:
    P(f"  m={m} ({fstr(m)}) tag={tags.get(m+1,'')}: " + '; '.join(f"x={r['x']} J={r['J']} K={r['K']} e/m={r['e']/m:.4f} cls={tuple(r['cls'])}" for r in rs[:4]))
if viol: P(f"  largest violating m: {viol[-1][0]}; count with m>10^4: {sum(1 for m,_ in viol if m>1e4)}; m>3·10^4: {sum(1 for m,_ in viol if m>3e4)}")
# without congruences: shapes
shp = Counter(); shpmax = {}
for m, rs in bases_long.items():
    k = ('5|m' if m % 5 == 0 else '') + ('m≡2(4)' if m % 4 == 2 else '')
    lab = (k or 'congr-ok', shape_label(rs[0]))
    shp[lab] += 1; shpmax[lab] = max(shpmax.get(lab, 0), m)
P("\n### Shapes of bases with a long end (congruence class, shape with G = 7-smooth part): count, largest m")
for k, v in sorted(shp.items(), key=lambda kv: (kv[0][0], -kv[1])):
    P(f"  {k[0]:10s} {k[1]:22s} {v:7d}  max m {shpmax[k]}")
# section 13.4 structure
s134 = Counter(); bad134 = []
for m, rs in bases_long.items():
    if not congr(m): continue
    s = struct134(m, rs[0]); s134[s] += 1
    if s == 'NONE': bad134.append(m)
P(f"\n### Section 13.4 (1)/(2)/(3) for congruence-ok bases with a long end: {dict(s134)}")
if bad134: P(f"  NONE cases (largest 15): " + ', '.join(f"{m}={fstr(m)}" for m in sorted(bad134)[-15:]))
# classes
P("\n### Class membership (class = (g;Q;|τ|) of least 2Q+|τ|/g, Q<=13)")
c15 = Counter(); c25 = Counter(); n15 = []; n25 = []
for r in dig:
    k = tuple(r['cls'])
    if r['long10']:
        c15[(k, r['in15'])] += 1
        if not r['in15']: n15.append(r)
    if r['full40'] or r['long10']:
        if r['e'] >= -(-3 * r['m'] // 40):
            c25[(k, r['in25'])] += 1
            if not r['in25'] and r['full40']: n25.append(r)
P(f"  ends >= m/10 outside the 15 classes: {len(n15)} digits; largest m: {max((r['m'] for r in n15), default=0)}")
for r in sorted(n15, key=lambda r: -r['m'])[:12]:
    P(f"    m={r['m']} ({fstr(r['m'])}) x={r['x']} J={r['J']} K={r['K']} cls={tuple(r['cls'])} score={r['score']:.2f}")
P(f"  ends >= 3m/40 (complete bases only) outside the 25 classes: {len(n25)}; largest m: {max((r['m'] for r in n25), default=0)}")
for r in sorted(n25, key=lambda r: -r['m'])[:12]:
    P(f"    m={r['m']} ({fstr(r['m'])}) x={r['x']} J={r['J']} K={r['K']} e/m={r['e']/r['m']:.4f} cls={tuple(r['cls'])} score={r['score']:.2f}")
# Law B
P("\n### Law B ([W-D] corollary): exact end > bound")
vb = [r for r in dig if r['lawB'] is not None and r['e'] > r['lawB']]
vg = [r for r in dig if r['lawBgen'] is not None and r['e'] > r['lawBgen']]
P(f"  class representation: {len(vb)} violations among {sum(1 for r in dig if r['lawB'] is not None)} digits with a usable D")
for r in vb[:10]: P(f"    m={r['m']} ({fstr(r['m'])}) x={r['x']} e={r['e']} bound={r['lawB']} D={r['lawBD']} cls={tuple(r['cls'])}")
P(f"  any q<=12: {len(vg)} violations among {sum(1 for r in dig if r['lawBgen'] is not None)}")
for r in vg[:10]: P(f"    m={r['m']} ({fstr(r['m'])}) x={r['x']} e={r['e']} bound={r['lawBgen']} (q,D,τ)={r['lawBgenqD']}")
# tightness of law B
tight = [r['e'] / r['lawB'] for r in dig if r['lawB']]
if tight: P(f"  e / bound(class): max {max(tight):.4f}, median {sorted(tight)[len(tight)//2]:.4f}")
# Law A
va = [r for r in dig if r['lawA'] is not None and r['e'] / r['m'] > r['lawA']]
P(f"\n### Law A (non-rational-cube, g>=2): e/m > (g-2Q)/|τ|: {len(va)} digits")
for r in sorted(va, key=lambda r: -r['m'])[:10]:
    P(f"    m={r['m']} ({fstr(r['m'])}) x={r['x']} e/m={r['e']/r['m']:.5f} lawA={r['lawA']:.5f} cls={tuple(r['cls'])}")
exc = defaultdict(float); excm = {}
for r in dig:
    if r['lawA'] is None: continue
    v = (r['e'] - r['lawA'] * r['m']) / math.sqrt(r['m'])
    k = tuple(r['cls'])
    if v > exc[k]: exc[k] = v; excm[k] = r['m']
P("  Law A excess max (e - αm)/√m by class: " + ', '.join(f"{k}: {v:.2f} @ m={excm[k]}" for k, v in sorted(exc.items()) if v > 0))
exc2 = defaultdict(float)
for r in dig:
    if r['lawA'] is None or r['m'] < 1e5: continue
    v = (r['e'] - r['lawA'] * r['m']) / math.sqrt(r['m'])
    k = tuple(r['cls']); exc2[k] = max(exc2[k], v)
P("  same, m >= 10^5 only: " + ', '.join(f"{k}: {v:.2f}" for k, v in sorted(exc2.items()) if v > 0))
tt = Counter()
for r in dig:
    if r['lawB'] and r['e'] / r['lawB'] > 0.95: tt[(tuple(r['cls']), shape_label(r), r['lawBD'])] += 1
P("  Law B nearly tight (e/bound > 0.95): (class, shape, D): " + ', '.join(f"{k}: {v}" for k, v in tt.most_common(12)))
# table max e/m by class and shape
P("\n### Largest e/m by class and shape (m >= 10^4); entries: max e/m @ m [n digits]")
tab = defaultdict(lambda: (0, 0, 0))
for r in dig:
    if r['m'] < 1e4: continue
    sh = shape_label(r)
    k = (tuple(r['cls']), sh)
    v = tab[k]
    tab[k] = (max(v[0], r['e'] / r['m']), r['m'] if r['e'] / r['m'] > v[0] else v[1], v[2] + 1)
for k in sorted(tab, key=lambda k: (k[0], k[1])):
    v = tab[k]
    la = (k[0][0] - 2 * k[0][1]) / k[0][2] if k[0][2] else 0
    P(f"  {str(k[0]):14s} {k[1]:20s} max {v[0]:.5f} @ {v[1]:>9d} [{v[2]}]  (g-2Q)/|τ|={la:.4f}")
# pairs
P(f"\n### Pairs: {len(prs)} end-passing ordered pairs")
pc = Counter(); pv = []
for r in prs:
    m = r['m']
    ok = bool(GPform(m, (3, 4, 6, 8, 9)))
    lab = (('5|m ' if m % 5 == 0 else '') + ('m≡2(4) ' if m % 4 == 2 else ''), shape_label(r), ok)
    pc[lab] += 1
    if not ok: pv.append(r)
for k, v in sorted(pc.items(), key=lambda kv: -kv[1]): P(f"  {k}: {v}")
P(f"  pairs at m not of the form G·P (G∈{{3,4,6,8,9}}, P prime): {len(pv)}; largest m {max((r['m'] for r in pv), default=0)}")
for r in sorted(pv, key=lambda r: -r['m'])[:12]:
    P(f"    m={r['m']} ({fstr(r['m'])}) a={r['a']} c={r['c']} ca={tuple(r['ca'])} cc={tuple(r['cc'])}")
pv2 = [r for r in pv if r['m'] > 1432]
P(f"  of them with m > 1,432: {len(pv2)}")
print('\n'.join(out))
