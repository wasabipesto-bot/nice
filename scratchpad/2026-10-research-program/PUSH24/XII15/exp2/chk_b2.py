import json, sys, math
from collections import defaultdict
rows = [json.loads(l) for l in open(sys.argv[1])]
v = [r for r in rows if r.get('lawB2') and r['e'] > r['lawB2'][0]]
n = sum(1 for r in rows if r.get('lawB2'))
print(f"{sys.argv[1]}: Law B' violations {len(v)} of {n} digits with a bound")
for r in v[:12]: print("  m=%d x=%d e=%d bound=%s cls=%s" % (r['m'], r['x'], r['e'], r['lawB2'], r['cls']))
T = defaultdict(lambda: [0, 0, 0, None])
for r in rows:
    if not r.get('lawB2') or r['m'] < 1e4: continue
    k = (tuple(r['cls']), r.get('cat') or ('%d·%s' % (r['s_G'], r['s_sh'])))
    t = T[k]; q = r['e'] / r['lawB2'][0]
    if q > t[0]: t[0] = q; t[3] = (r['m'], r['lawB2'][1], r['lawB2'][2], round(r['lawB2'][3] / r['m'], 4))
    t[1] = max(t[1], r['e'] / r['m']); t[2] += 1
print("class shape | max e/LawB' (m, q, D, gap/m at that digit) | max e/m | n")
for k in sorted(T):
    t = T[k]
    if t[2] >= 3 or t[0] > 0.9: print(f"  {k} {t[0]:.3f} {t[3]} {t[1]:.4f} {t[2]}")
