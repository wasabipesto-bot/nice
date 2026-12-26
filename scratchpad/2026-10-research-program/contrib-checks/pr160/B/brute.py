"""PR 160 referee B: direct definition of T_d (all v < b^d), for cross-checking tree.c. Own code."""
import sys


def T(b, d):
    m = b ** d
    n = 0
    for v in range(m):
        s2, s3 = v * v % m, v * v * v % m
        L = []
        for _ in range(d):
            L.append(s2 % b); s2 //= b
        for _ in range(d):
            L.append(s3 % b); s3 //= b
        if len(set(L)) == 2 * d:
            n += 1
    return n


for b, dmax in ((10, 5), (14, 4)):
    print(b, [T(b, d) for d in range(1, dmax + 1)])
