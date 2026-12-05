#!/usr/bin/env python3
"""Director's independent check of three numbers of the C6C probe (own code, plain big integers)."""
def digs(x, b):
    d = []
    while x:
        x, r = divmod(x, b); d.append(r)
    return d
def cov(n, b):
    d2 = digs(n * n, b); d3 = digs(n ** 3, b)
    return len(d2) + len(d3), len(set(d2 + d3))
print('b=8 n=20:', cov(20, 8), ' b=32 n=2047783347:', cov(2047783347, 32))
for k in (13, 14):
    b = 1 << k; m = b - 1; L = (b + 3) // 5
    n = 200 * (b ** L - 1) // m - 1
    if k == 14: print('k=14 A [200,-1]:', cov(n, b), 'expected cov 11143')
k = 13; b = 1 << k; m = b - 1; L = (b + 3) // 5
best = (0, None); roots = 0
rep = (b ** L - 1) // m
# the root interval is narrow: find it by lengths first on e = 0
for P in range(1, m):
    n0 = P * rep
    l2 = (2 * n0.bit_length() + k - 1) // k  # upper bound on digits of n^2; exact test below only near the window
    t, _ = (None, None)
    # cheap exact length test without full digit lists
    def ln(x): return (x.bit_length() + k - 1) // k
    if ln(n0 * n0) + ln(n0 ** 3) != b: continue
    for e in range(-2, 3):
        n = n0 + e
        if ln(n * n) + ln(n ** 3) != b: continue
        roots += 1
        c = cov(n, b)[1]
        if c > best[0]: best = (c, (P, e))
print('k=13 family A: roots', roots, 'best', best, 'fraction %.3f' % (best[0] / b))
