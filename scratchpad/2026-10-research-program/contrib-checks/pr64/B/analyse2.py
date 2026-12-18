import sys, gzip, math
from collections import defaultdict
st = defaultdict(lambda: [0, 0, -1e9, None])
trend = defaultdict(lambda: -1e9)
for line in gzip.open(sys.argv[1], 'rt'):
    if line.startswith('#'): continue
    m, x, eps, J, K, dj, dk = line.split()
    m, x, eps, J, K = int(m), int(x), int(eps), int(J), int(K)
    if x != m // 2 + 2 * eps or m < 2000: continue
    M = m // 4
    for side, e in (('J', J), ('K', K)):
        key = (eps, side, M % 8, min(((m & -m).bit_length() - 1), 6))
        v = (e - m / 16) / math.sqrt(m)
        s = st[key]; s[0] += 1; s[1] += e >= m / 16
        if v > s[2]: s[2] = v; s[3] = m
        if e >= m/16: trend[(eps, side, int(math.log2(m)))] = max(trend[(eps, side, int(math.log2(m)))], v)
for k in sorted(st): print(k, st[k][0], 'long', st[k][1], 'maxratio %.3f at m=%s' % (st[k][2], st[k][3]))
print('max ratio by log2 m bucket:')
for k in sorted(trend): print(k, round(trend[k], 3))
