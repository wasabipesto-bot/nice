# Independent brute force: every subset X of [B, bB) (tiny cases only), Y = all columns constant on X.
import sys
from itertools import combinations
def W(b, s, x, y):
    B = b**s
    return ((x*B + y)**3 // (b*B*B)) % B
def run(b, s):
    B = b**s
    xs = list(range(B, b*B))
    tab = {x: [W(b, s, x, y) for y in range(B)] for x in xs}
    best = (B, 1, B)
    n = len(xs)
    for mask in range(1, 1 << n):
        X = [xs[i] for i in range(n) if mask >> i & 1]
        if len(X) < 2: continue
        t0 = tab[X[0]]
        ny = sum(1 for y in range(B) if all(tab[x][y] == t0[y] for x in X))
        if ny >= 2 and len(X)*ny > best[0]:
            best = (len(X)*ny, len(X), ny)
    print(b, s, B, "best=%d m=%d n=%d" % best)
for arg in sys.argv[1:]:
    b, s = map(int, arg.split(","))
    run(b, s)
