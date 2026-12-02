#!/usr/bin/env python3
"""Probe for Dan's conjecture 6 (a root in I_b with >= theta*b distinct digit values, theta > 1 - 1/e).
Idea under test: fix the low s digits of n digit by digit (digit k of n^2 and of n^3 depends on digit k of n through
2*a0*d and 3*a0^2*d mod b) so that the low s digits of n^2 and of n^3 are 2s distinct values; leave the rest of n free.
If the remaining b-2s output digits behave like uniform digits, the mean number of distinct values is
2s + (b-2s)*(1-(1-1/b)^(b-2s)), above (1-1/e)b. This script measures the mean over random free parts.
Usage: probe.py <base> <s or 'half' or 'max'> <samples> [seed]"""
import sys, random, math
def digits(v, b):
    out = []
    while v: v, r = divmod(v, b); out.append(r)
    return out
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
def greedy(b, s, rng):
    """low part a (s digits, units digit b-1) with the low s digits of a^2 and a^3 all distinct; None if stuck"""
    a = b - 1; used = {(a*a) % b, (a**3) % b}
    if len(used) < 2: return None, 0
    for k in range(1, s):
        bk = b**k; good = []
        for d in range(b):
            c = a + d*bk
            v2 = (c*c // bk) % b; v3 = (c**3 // bk) % b
            if v2 != v3 and v2 not in used and v3 not in used: good.append((d, v2, v3))
        if not good: return None, k
        d, v2, v3 = rng.choice(good); a += d*bk; used |= {v2, v3}
    return a, s
def main():
    b = int(sys.argv[1]); mode = sys.argv[2]; N = int(sys.argv[3]); rng = random.Random(int(sys.argv[4]) if len(sys.argv) > 4 else 1)
    L = (b+3)//5; lo, hi = bounds(b)
    if hi <= lo: print(b, 'I_b empty'); return
    if mode == 'max':
        s = L - 2
        while True:
            a, k = greedy(b, s, rng)
            if a is not None: break
            s = k - 1 if k - 1 < s else s - 1
    else:
        s = L//2 if mode == 'half' else int(mode)
    tot = tot2 = 0; base_tot = 0; mx = 0; fails = 0
    for t in range(N):
        a, k = greedy(b, s, rng)
        if a is None: fails += 1; continue
        bs = b**s
        x = rng.randrange((lo - a + bs - 1)//bs, (hi - a + bs - 1)//bs)
        n = x*bs + a
        assert lo <= n < hi
        dd = len(set(digits(n*n, b)) | set(digits(n**3, b)))
        tot += dd; tot2 += dd*dd; mx = max(mx, dd)
        m = rng.randrange(lo, hi); base_tot += len(set(digits(m*m, b)) | set(digits(m**3, b)))
    M = N - fails
    mean = tot/M; sd = math.sqrt(max(tot2/M - mean*mean, 0)); u = b - 2*s
    pred = 2*s + u*(1 - (1 - 1/b)**u)
    print(f"b={b} L={L} s={s} greedy_fail={fails}/{N} mean={mean:.2f} ({mean/b:.4f} b) sd={sd:.2f} max={mx} | predicted {pred:.2f} ({pred/b:.4f} b) | "
          f"random roots {base_tot/M:.2f} ({base_tot/M/b:.4f} b) | (1-1/e)b = {(1-math.exp(-1))*b:.2f}")
main()
