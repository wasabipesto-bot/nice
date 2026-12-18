# Analysis of exact ends, referee B of PR 90.  Usage: python3 -I analyse.py jobs.txt out.txt
import sys
from math import gcd
CLASSES = {(3,1,3),(4,1,2),(4,1,4),(4,2,4),(7,1,7),(8,1,8),(9,1,3),(9,1,6),(9,2,3),(9,2,6),(9,3,3)}
def rels(m, x):
    g = gcd(m, x * x); N = g * m; X = x ** 3; out = []; inside = False
    for Q in range(1, 9):
        r = (Q * X) % N
        if r > N // 2: r -= N
        if r != 0 and abs(r) <= 40 * g:
            A = (Q * X - r) // N; p = gcd(A, Q) == 1
            out.append('Q%d:tau%d%s' % (Q, r, '' if p else 'np'))
            if p and r % g == 0 and (g, Q, abs(r) // g) in CLASSES: inside = True
    return g, out, inside
jobs = [l.split() for l in open(sys.argv[1])]
outs = [l.split() for l in open(sys.argv[2])]
n = min(len(jobs), len(outs)); rows = []; bad = 0; lemB = 0
bycat = {}; byrel = {}
for jb, o in zip(jobs[:n], outs[:n]):
    m, x = int(jb[0]), int(jb[1]); assert int(o[0]) == m and int(o[1]) == x
    J, K = int(o[2]), int(o[3]); g, rl, inside = rels(m, x)
    if inside: bad += 1
    f = max(J, K) / m
    if g > 10 and max(J, K) > m // g + 4: lemB += 1
    cat = jb[3].split(':')[1] if len(jb) > 3 else '?'
    bycat[cat] = max(bycat.get(cat, (0,)), (f, m, x, g, J, K, ' '.join(rl)))
    for r in rl:
        key = (g, r); byrel[key] = max(byrel.get(key, (0,)), (f, m, x, J, K))
    rows.append((f, m, x, g, J, K, jb[3] if len(jb) > 3 else '', ' '.join(rl), inside))
rows.sort(reverse=True)
E = sum(1 for r in rows if r[0] * r[1] >= -(-r[1] // 10))
print('digits analysed', n, 'of', len(jobs), '; inside classes (should be 0)', bad, '; g>10 with end > m/g+4:', lemB)
print('ends >= ceil(m/10) outside classes:', sum(1 for r in rows if max(r[4], r[5]) >= -(-r[1] // 10) and not r[8]))
print('top 25 by max(J,K)/m:')
for r in rows[:25]: print('  %.6f m=%d x=%d g=%d J=%d K=%d %s | %s' % r[:8])
print('max by category:')
for c, v in sorted(bycat.items()): print('  %-10s %.6f m=%d x=%d g=%d J=%d K=%d %s' % ((c,) + v))
print('relations with max end >= 0.02 m:')
for k, v in sorted(byrel.items(), key=lambda kv: -kv[1][0]):
    if v[0] >= 0.02: print('  g=%d %s : %.6f m=%d x=%d J=%d K=%d' % (k + v))
