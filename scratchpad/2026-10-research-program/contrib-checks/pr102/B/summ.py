# Referee B, PR 102: summarise ends files (lines: m x J K L g d Q t sgn shape intable kind)
import sys
from collections import defaultdict
best = defaultdict(lambda: (0.0, None)); cnt = defaultdict(int); longs = []
bytri = defaultdict(lambda: (0.0, None)); ntri = defaultdict(int)
for fn in sys.argv[1:]:
    for line in open(fn):
        f = line.split()
        if len(f) < 13: continue
        m, x, J, K, L = map(int, f[:5]); g, d, Q, t, sg = map(int, f[5:10]); shape = f[10]; intab = f[11]; kind = f[12]
        E = -(-m // 10)
        r = max(J, K) / m
        sh = shape.split(':')[0] if not shape.startswith('smooth') else 'smooth'
        if shape.startswith('h'): sh = shape.split(':')[0]
        key = (g, Q, t, sh)
        cnt[key] += 1
        if r > best[key][0]: best[key] = (r, line.strip())
        tk = (g, d, Q, t)
        ntri[tk] += 1
        if r > bytri[tk][0]: bytri[tk] = (r, line.strip())
        if J >= E or K >= E: longs.append(line.strip())
print("LONG ENDS:", len(longs))
for l in longs[:40]: print("  LONG", l)
mode = 'tri' if '--tri' in sys.argv[0:0] else None
print("by (g,Q,t,shape): count, max end/m, witness")
for k in sorted(cnt):
    print(k, cnt[k], round(best[k][0], 5), best[k][1])
print("by (g,d,Q,t): count, max end/m")
for k in sorted(ntri):
    print(k, ntri[k], round(bytri[k][0], 5), bytri[k][1])
