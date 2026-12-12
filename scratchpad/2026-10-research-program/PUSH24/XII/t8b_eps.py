"""T8b: how often eps'_j = -2 occurs at the high end of a = m-2 (4 | m, j <= m/8 + 10), and whether those cube digits
meet a square top digit."""
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import high_cu
from collections import Counter
cnt = Counter(); meet = 0
for b in range(100, 6000):
    m = b - 1
    if m % 4 or b % 5 == 1: continue
    a = m - 2; jmax = m // 8 + 10
    sqset = {m - 3, 0} | {4 * j - 8 for j in range(3, jmax + 1)}
    for j in range(1, jmax + 1):
        R = (4 * j * j - 24 * j + 26) % m
        d = high_cu(b, a, j); e = (d - (m - R)) % b
        e = e - b if e > 1 else e
        cnt[(j >= 3, e)] += 1
        if e == -2 and d in sqset: meet += 1
print('(j>=3, eps) counts:', dict(cnt), ' eps=-2 digits equal to a square top digit:', meet)
