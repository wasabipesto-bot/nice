# evenq0.py (W2/P1T level 5): for even i, the least q from which every grandparent theta_g-pair sum (eventable.G) is
# >= 0, per type; also whether the type fails at q = 10^5 + 1. (Monotonicity in q is not proved for the LP bound;
# the printed values are checks at the bisection point and three larger q.)
import sys
sys.path.insert(0, '.')
from eventable import G
def ok(i, q, typ):
    return all(G(i, typ, w, 0, y, q) + G(i, typ, w, 1, y, q) >= 0 for w in range(0, 2*i - 5) for y in (0, 1))
for i in map(int, sys.argv[1:]):
    for typ in ['plain', 'special'] + list(range(2, 2*i)):
        if not ok(i, 100001, typ):
            print(f"i={i} type={typ}: fails at q = 100001"); continue
        lo, hi = 7, 100001
        while lo < hi:
            m = (lo + hi) // 2
            if ok(i, m, typ): hi = m
            else: lo = m + 1
        print(f"i={i} type={typ}: least q (bisection) = {lo}; ok at lo, 2lo, 10lo: {[ok(i, x, typ) for x in (lo, 2*lo, 10*lo)]}")
