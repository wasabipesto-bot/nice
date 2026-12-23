"""Class-wise inequality with the report's own (finer) valuation classes v = (min(ord_p n, a_p k))_p:
   does #{n mod b^k in v : E_{i+1}} <= (1-2i/b) #{n mod b^k in v : E_i} fail for some v?  (k = 3, i = 1, 2)"""
import sys
sys.path.insert(0, '.')
from ucalc import factor
from collections import defaultdict
def E(n, b, j):
    B = b ** j; s = n * n % B; c = s * n % B; d = []
    for _ in range(j):
        d += [s % b, c % b]; s //= b; c //= b
    return len(set(d)) == 2 * j
for b in map(int, sys.argv[1:]):
    k = 3; f = factor(b); N = b ** k
    cnt = defaultdict(lambda: [0, 0, 0, 0])
    for n in range(N):
        v = []
        for p, a in sorted(f.items()):
            o = 0; m = n
            while m and m % p == 0 and o < a * k:
                m //= p; o += 1
            if n == 0: o = a * k
            v.append(o)
        v = tuple(v)
        c = cnt[v]
        for j in (1, 2, 3):
            if E(n, b, j): c[j] += 1
    for v, c in sorted(cnt.items()):
        for i in (1, 2):
            if c[i + 1] * b > (b - 2 * i) * c[i]:
                print("b=%d v=%s i=%d: #E_%d=%d > (1-%d/b)*#E_%d=%d*(%d/%d)" % (b, v, i, i + 1, c[i + 1], 2 * i, i, c[i], b - 2 * i, b))
