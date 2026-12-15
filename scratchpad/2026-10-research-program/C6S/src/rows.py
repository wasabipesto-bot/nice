"""Rows "d amin amax" for scan.c: the a-range per d so that n = (a b^m + r)/d can lie in I_b (b = 2^k), m = R - 1.
Usage: python3 rows.py k dmin dmax > rows"""
import sys

k, dmin, dmax = map(int, sys.argv[1:4])
b = 1 << k
R = (b - 2) // 5 + 1
m = R - 1


def lb(x):
    return (x.bit_length() + k - 1) // k


def tot(n):
    return lb(n * n) + lb(n ** 3)


# I_b for b = 2^k is one interval [lo, hi] (tot is monotone in n)
def first(pred, lo, hi):
    while lo < hi:
        mid = (lo + hi) // 2
        if pred(mid):
            hi = mid
        else:
            lo = mid + 1
    return lo


top = b ** R - 1
lo = first(lambda n: tot(n) >= b, 1, top)
hi = first(lambda n: tot(n) > b, lo, top + 1) - 1
assert tot(lo) == b and tot(hi) == b
Bm = b ** m
pad = 1
for d in range(dmin, dmax + 1):
    if d % 2 == 0:
        continue
    amin = max(1, lo * d // Bm - pad)
    amax = hi * d // Bm + pad
    print(d, amin, amax)
print(f"# k={k} m={m} lo/Bm={lo / Bm:.4f} hi/Bm={hi / Bm:.4f}", file=sys.stderr)
