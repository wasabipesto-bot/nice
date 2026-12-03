#!/usr/bin/env python3
"""Exact-coin check for Dan's conjecture 10 (b = 2^k): for odd n < b^m, are the 2(m-1) bits
[digit_i(n^2) >= b/2], [digit_i(n^3) >= b/2], i = 1..m-1, exactly independent fair bits?
(digit i of n^2 is (c2 + 2*a0*d) mod b and of n^3 is (c3 + 3*a0^2*d) mod b, d = digit i of n: the first is fair in
d mod b/2, the second flips with the top bit of d.)  Exhaustive over all odd n < b^m. Also the probability that
exactly half of ALL digits of n^2 and n^3 (n in I_b) are below b/2, by sampling, against sqrt(2/(pi*b))."""
import sys, math, random
from collections import Counter
def check(b, m):
    half = b // 2; cnt = Counter()
    for n in range(1, b**m, 2):
        s, c = n*n, n**3; key = 0
        for i in range(1, m):
            key = (key << 2) | ((((s // b**i) % b) >= half) << 1) | (((c // b**i) % b) >= half)
        cnt[key] += 1
    vals = set(cnt.values())
    return len(cnt) == 4**(m-1) and len(vals) == 1, len(cnt), min(cnt.values()), max(cnt.values())
for b, m in [(8, 2), (8, 3), (8, 4), (16, 2), (16, 3), (32, 2), (32, 3), (64, 2)]:
    ok, k, lo, hi = check(b, m)
    print(f"b={b} m={m}: patterns {k}/{4**(m-1)} min {lo} max {hi} -> {'EXACTLY UNIFORM' if ok else 'not uniform'}")
def ilen(v, b):
    c = 0
    while v: v //= b; c += 1
    return c
def bounds(b):
    f = lambda n: ilen(n*n, b) + ilen(n**3, b)
    def first(t):
        lo, hi = 1, b**((b+3)//5 + 1)
        while lo < hi:
            mid = (lo + hi)//2
            if f(mid) >= t: hi = mid
            else: lo = mid + 1
        return lo
    return first(b), first(b+1)
def digs(v, b):
    out = []
    while v: v, r = divmod(v, b); out.append(r)
    return out
rng = random.Random(7)
for b in [8, 32, 64, 128, 512]:
    lo, hi = bounds(b)
    if hi <= lo: print(b, 'I_b empty'); continue
    N = 200000 if b <= 128 else 40000; hit = 0; tot = 0; tot2 = 0; t = b*(b-1)//2 % (b-1)
    got = 0
    while got < N:
        n = rng.randrange(lo, hi)
        if (n*n + n**3) % (b-1) != t: continue      # A_b: the digit-sum sieve
        got += 1
        S = sum(1 for d in digs(n*n, b) + digs(n**3, b) if d < b//2)
        hit += (S == b//2); tot += S; tot2 += S*S
    mean = tot/N; var = tot2/N - mean*mean
    print(f"b={b}: P(S=b/2)={hit/N:.4f}  sqrt(2/(pi b))={math.sqrt(2/(math.pi*b)):.4f}  ratio {hit/N/math.sqrt(2/(math.pi*b)):.3f}  mean S - b/2 = {mean-b/2:+.3f}  var/(b/4) = {var/(b/4):.3f}  (N={N})")
