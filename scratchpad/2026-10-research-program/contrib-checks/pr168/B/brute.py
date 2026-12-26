# Independent brute force (different algorithm): max over ALL Y with |Y| >= 2 of |Y| * (largest class of x
# under the window vector on Y), m >= 2 only.  w(x,y) = floor((xB+y)^3/(bB^2)) mod B.  Usage: brute.py b s
import sys
from itertools import combinations
from collections import Counter
b, s = int(sys.argv[1]), int(sys.argv[2]); B = b**s
xs = range(B, b*B)
W = {y: [((x*B+y)**3 // (b*B*B)) % B for x in xs] for y in range(B)}
best = (0, None)
for n in range(2, B+1):
    for Y in combinations(range(B), n):
        c = Counter(zip(*(W[y] for y in Y)))
        m = max(c.values())
        if m >= 2 and m*n > best[0]: best = (m*n, (m, n, Y))
print(f"b={b} s={s} brute best={best[0]} {best[1]}")
