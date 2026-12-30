# Referee B, pull request 258, point (g): the standing deviation of the word tests at depth 0.
# At j = 0 the ordinary class whose n digits all lie in bin 0 has value (p-1)_n / p^n (distinct, nonzero)
# against the centre 1. Smallest p with 1 - (p-1)_n/p^n <= 1/10, and the same with p in place of p-1
# (a class whose digits all lie in one bin c != 0). Floats with log1p (relative error far below the gaps shown).
import math
def loss(p, n, first):
    return 1 - math.exp(sum(math.log1p(-(q) / p) for q in range(first, first + n)))
for n in (3, 10, 100, 800, 1129):
    for first, name in ((1, "bin 0 (zero excluded)"), (0, "bin c != 0")):
        lo, hi = 1, 10**12
        while lo < hi:
            mid = (lo + hi) // 2
            if loss(mid, n, first) <= 0.1: hi = mid
            else: lo = mid + 1
        print(f"n={n} {name}: smallest p with standing word deviation <= 1/10 at j=0: {lo} "
              f"(n(n+1)/(2p) there = {n*(n+1)/(2*lo):.4f}); budget 40(n+1)<=3p gives p >= {math.ceil(40*(n+1)/3)}")
