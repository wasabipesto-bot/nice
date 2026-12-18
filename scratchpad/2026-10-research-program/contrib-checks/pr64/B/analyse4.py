import sys, gzip, math
from collections import defaultdict
st = defaultdict(lambda: [0, 0, -9.0])
for line in gzip.open(sys.argv[1], 'rt'):
    if line.startswith('#'): continue
    m, x, eps, J, K, dj, dk = line.split()
    m, x, eps, J, K = int(m), int(x), int(eps), int(J), int(K)
    if x != m // 2 + 2 * eps or m < 2000: continue
    M = m // 4
    for side, e in (('J', J), ('K', K)):
        key = (eps, side, M % 32, M % 3)
        s = st[key]; s[0] += 1; s[1] += e >= m / 16; s[2] = max(s[2], (e - m/16)/math.sqrt(m))
for k in sorted(st):
    if st[k][1]: print(k, st[k][0], 'long', st[k][1], 'max ratio %.3f' % st[k][2])
