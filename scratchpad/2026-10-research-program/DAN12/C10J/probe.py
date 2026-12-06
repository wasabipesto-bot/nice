#!/usr/bin/env python3
"""C10J probe: are the block counts of the digits of n^2 and n^3 (n in A_b, b = 2^k) multinomial at level j?
For each base: N roots of A_b sampled uniformly (seeded); for j = 1, 2, 3 the vector of 2^j block counts.
Reported: P(exact balance) against M_j(b); the Pearson statistic X = sum_c (count_c - b/m)^2/(b/m), whose mean
under the multinomial model is (m-1) and variance 2(m-1)(1 - 1/b); the mean count per block minus b/m."""
import sys, math, random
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
def lnM(b, m):
    return math.lgamma(b+1) - m*math.lgamma(b//m + 1) - b*math.log(m)
def run(b, N, seed=11):
    k = b.bit_length() - 1
    lo, hi = bounds(b); m1 = b - 1
    res = [r for r in range(m1) if (r*r*(r+1)) % m1 == 0]
    rng = random.Random(seed)
    js = (1, 2, 3)
    hit = {j: 0 for j in js}; sx = {j: 0.0 for j in js}; sxx = {j: 0.0 for j in js}
    mean = {j: [0]*(1 << j) for j in js}
    mask = b - 1
    for _ in range(N):
        while True:
            n = rng.randrange(lo, hi); r = res[rng.randrange(len(res))]
            n -= (n - r) % m1
            if n >= lo: break
        c8 = [0]*8
        for v in (n*n, n**3):
            while v:
                c8[(v & mask) >> (k - 3)] += 1; v >>= k
        for j in js:
            m = 1 << j; step = 8 >> j
            cs = [sum(c8[i*step:(i+1)*step]) for i in range(m)]
            e = b/m
            x = sum((c - e)**2 for c in cs)/e
            sx[j] += x; sxx[j] += x*x
            if all(c == b//m for c in cs): hit[j] += 1
            mj = mean[j]
            for i, c in enumerate(cs): mj[i] += c
    out = []
    for j in js:
        m = 1 << j; p = hit[j]/N; M = math.exp(lnM(b, m))
        mx = sx[j]/N; vx = sxx[j]/N - mx*mx
        dev = [round(t/N - b/m, 3) for t in mean[j]]
        se = math.sqrt(max(p, 1e-12)/N)
        out.append(f"b={b} j={j} N={N}: P(balance)={p:.3e} (hits {hit[j]}) M_j={M:.3e} ratio={p/M:.3f}±{se/M:.3f} | "
                   f"Pearson mean {mx:.3f} (model {m-1}) var {vx:.3f} (model {2*(m-1)*(1-1/b):.3f}) | mean-b/m {dev}")
    return out
if __name__ == '__main__':
    b = int(sys.argv[1]); N = int(sys.argv[2])
    for line in run(b, N): print(line, flush=True)
