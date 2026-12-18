import sys, gzip, math
from fractions import Fraction
from collections import defaultdict
best = defaultdict(lambda: (-1e9, None))
over = []
for line in gzip.open(sys.argv[1], 'rt'):
    if line.startswith('#'): continue
    m, x, eps, J, K, dj, dk = line.split()
    m, x, eps, J, K = int(m), int(x), int(eps), int(J), int(K)
    M = m // 4; y = x // 2
    R = Fraction(y - eps, M).denominator
    e = max(J, K)
    v = (e - m / 16) / math.sqrt(m)
    key = R if R in (1, 3, 7) else ('>=9' if R < 400 else '>=400')
    if v > best[key][0]: best[key] = (v, (m, x, eps, J, K, R))
    if e >= m / 16 and m >= 20000: over.append((m, x, eps, J, K, R, round(v, 3)))
for k, v in best.items(): print(k, v)
print('ends >= m/16 with m >= 20000:', len(over))
for o in over[:30]: print(o)
from collections import Counter
print(Counter(o[5] for o in over))
