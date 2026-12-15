"""Referee C, PR 20: brute-force check of (2): for gcd(xi,d)=1, the P = L d^2 digits of xi/d^2 in base b
have law within 2b/d of uniform (l1). Own code."""
import math, random
random.seed(7)

def law(b, L, xi):
    p = b - 1
    d = (b**L - 1) // p
    D = d * d
    P = L * D
    c = [0]*b
    x = xi % D
    for _ in range(P):
        x *= b
        t = x // D
        c[t] += 1
        x -= t * D
    assert x == xi % D, "period does not close"
    return c, P, d

worst = {}
for b, L, n in [(2, 7, 60), (3, 5, 40), (4, 5, 6), (2, 9, 4)]:
    p = b - 1
    d = (b**L - 1) // p
    if math.gcd(d, 6*p*b) != 1 and not (b == 2 and L == 9):
        print("skip", b, L)
        continue
    w = 0.0
    cands = [x for x in random.sample(range(1, d*d), 4*n) if math.gcd(x, d) == 1][:n]
    for xi in cands:
        c, P, d = law(b, L, xi)
        l1 = sum(abs(ci / P - 1 / b) for ci in c)
        w = max(w, l1 * d / b)   # in units of b/d
        assert l1 <= 2 * b / d, (b, L, xi, l1)
    print(f"b={b} L={L} d={d} P={P}: {len(cands)} units xi, max l1 = {w:.4f} * (b/d)  (claim: <= 2)")
