import sys, math
rows = []
for line in open(sys.argv[1]):
    p = line.split()
    if len(p) < 5 or p[0] != 'E': continue
    b, x = int(p[1]), int(p[2]); m = b - 1
    if math.gcd(x * x, m) != 9: continue
    H = m
    while H % 2 == 0: H //= 2
    while H % 3 == 0: H //= 3
    if H < 7: continue
    R = m // (9 * H)
    rows.append((R, H, b, x, p[3], int(p[4])))
from collections import Counter
print('by R:', sorted(Counter(r[0] for r in rows).items()))
big = [r for r in rows if r[0] > 1]
print('R>1 rows:', len(big))
for r in sorted(big, key=lambda r: -r[0])[:40]: print(r, 'H<=31886' if r[1] <= 31886 else '')
