import sys, gzip, math
from fractions import Fraction
from collections import defaultdict
mx = defaultdict(lambda: (0, None)); cnt = defaultdict(int)
for line in gzip.open(sys.argv[1], 'rt'):
    if line.startswith('#'): continue
    m, x, eps, J, K, dj, dk = line.split()
    m, x, eps, J, K = int(m), int(x), int(eps), int(J), int(K)
    if m < 4000: continue
    M = m // 4; y = x // 2
    R = Fraction(y - eps, M).denominator
    key = R if R <= 400 else 'big'
    cnt[key] += 1
    r = max(J, K) / m
    if r > mx[key][0]: mx[key] = (r, (m, x, eps, J, K))
for k in sorted(mx, key=lambda z: (isinstance(z, str), z)): print(k, cnt[k], 'max end/m %.5f' % mx[k][0], mx[k][1])
