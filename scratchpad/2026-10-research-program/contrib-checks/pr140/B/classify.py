"""summarise exh14.out: every x with an end >= 20000, grouped by g = gcd(m, x^2) and listed / not listed"""
import sys, re
from math import gcd
from collections import defaultdict
m = 4 * 3 ** 14; bar = (m + 9) // 10
listed = {m // 6 * r + d for r in range(7) for d in (2, -2, 3, -3) if 0 < m // 6 * r + d < m}
grp = defaultdict(lambda: [0, 0, None])
longs = []
for line in open(sys.argv[1]):
    mm = re.match(r'x=(\d+) J=(\d+) K=(\d+)', line)
    if not mm: continue
    x, J, K = map(int, mm.groups())
    e = max(J, K); g = gcd(m, x * x); key = (g, x in listed)
    grp[key][0] += 1
    if e > grp[key][1]: grp[key][1] = e; grp[key][2] = x
    if e >= bar: longs.append(line.strip())
print('m=%d bar=%d' % (m, bar))
for (g, L), (c, e, x) in sorted(grp.items()):
    print('g=%-10d listed=%-5s count(end>=20000)=%-7d max end=%-8d at x=%d  (period m/g=%d)' % (g, L, c, e, x, m // g))
print('ends >= bar:', longs if longs else 'none')
