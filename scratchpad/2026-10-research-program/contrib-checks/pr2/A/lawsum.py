"""summarise lawtest output: per (b, kind) mean/max of TV measures and membership errors."""
import sys, re
from collections import defaultdict
agg = defaultdict(list)
mem = defaultdict(list)
cur = None
for line in open(sys.argv[1]):
    if not line.startswith(' '):
        f = dict(re.findall(r'(\w+(?:\([^)]*\))?)=([^\s]+)', line))
        kind = 'fixed' if ' fixed q=' in line else ('split' if ' split ' in line else 'free')
        mr = int(re.search(r'\(m%R=(\d+)\)', line).group(1))
        R = int(re.search(r' R=(\d+) ', line).group(1))
        from math import gcd
        m = int(f['m'])
        rk = 'R|m' if mr == 0 else ('gcd>1,R∤m' if gcd(R, m) > 1 else 'coprime')
        cur = (f['b'], kind, rk)
        agg[cur].append((int(f['N']), float(f['TVpos']), float(f['TVlim']), float(f['TVunif'])))
    else:
        e = float(re.search(r'err=([\d.]+)', line).group(1))
        tk = 'tfixed' if 't:fixed' in line else 'tfree'
        if cur[1] != 'split':
            mem[(cur[0], cur[1], tk)].append(e)
print('b kind R-type  pieces  meanN  TVpos(mean,max)  TVlim(mean,max)  TVunif(mean)')
for k in sorted(agg):
    v = agg[k]
    n = len(v)
    print(*k, n, round(sum(x[0] for x in v)/n), '%.3f %.3f' % (sum(x[1] for x in v)/n, max(x[1] for x in v)),
          '%.3f %.3f' % (sum(x[2] for x in v)/n, max(x[2] for x in v)), '%.3f' % (sum(x[3] for x in v)/n))
print('membership product law: b kind t-type count mean max err')
for k in sorted(mem):
    v = mem[k]
    print(*k, len(v), '%.4f %.4f' % (sum(v)/len(v), max(v)))
