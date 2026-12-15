"""Sampled rows "d a a" for scan.c with m = R - 2 (two-digit leading coefficient a); a uniform in the I_b range."""
import random, sys
k, per, seed = map(int, sys.argv[1:4]); random.seed(seed)
b = 1 << k; R = (b - 2) // 5 + 1; m = R - 2
lb = lambda x: (x.bit_length() + k - 1) // k
tot = lambda n: lb(n * n) + lb(n ** 3)
def first(p, lo, hi):
    while lo < hi:
        mid = (lo + hi) // 2
        if p(mid): hi = mid
        else: lo = mid + 1
    return lo
top = b ** R - 1
lo = first(lambda n: tot(n) >= b, 1, top); hi = first(lambda n: tot(n) > b, lo, top + 1) - 1
Bm = b ** m
for d in range(27, 48, 2):
    for _ in range(per):
        a = random.randint(lo * d // Bm + 1, hi * d // Bm - 1)
        print(d, a, a)
