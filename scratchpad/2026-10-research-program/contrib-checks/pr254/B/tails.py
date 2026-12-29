# Referee B, PR 254: exact hypergeometric tails per bin under the matched law, against r^floor(p/J).
# Own program from C4.44 sec. 5 and my FIRST.md (1): X = |W cap bin| ~ Hyp(pop b-m, sample k, marked p-k_c),
# Y = |T cap bin| = X + Hyp(pop m, sample m-a, marked k_c), independent. Exact integers throughout.
import sys
from math import comb, ceil, floor
from fractions import Fraction

def hyp_pmf_num(N, n, K):
    # returns dict x -> C(K,x) C(N-K,n-x) ; denominator C(N,n)
    return {x: comb(K, x) * comb(N - K, n - x) for x in range(max(0, n - (N - K)), min(n, K) + 1)}, comb(N, n)

def tails(p, Q, d, a, kc, lo_frac=Fraction(3, 100), hi_frac=Fraction(26, 100)):
    b = p * Q
    assert b % 10 == 0
    s = b // 10
    m = 2 * s
    z = (3 * b) // 4
    l = b - z - d
    k = l - m + a
    N = b - m
    lo = ceil(lo_frac * p)            # "fewer than .03p" == X < lo == X <= lo-1
    # lower tail of X
    pm, den = hyp_pmf_num(N, k, p - kc)
    low_num = sum(v for x, v in pm.items() if x < lo)
    # upper tail of Y = X + X2, X2 ~ Hyp(m, m-a, kc)
    pm2, den2 = hyp_pmf_num(m, m - a, kc)
    hi = hi_frac * p                  # "more than .26p"
    xs = sorted(pm)
    suffix = {}                       # suffix[x0] = sum_{x >= x0} pm[x]
    acc = 0
    for x in reversed(xs):
        acc += pm[x]; suffix[x] = acc
    up_num = 0
    for y, w in pm2.items():
        x0 = floor(hi - y) + 1        # need x + y > hi  <=>  x >= floor(hi - y) + 1
        if x0 <= xs[0]:
            up_num += w * acc
        elif x0 <= xs[-1]:
            up_num += w * suffix[x0]
    return Fraction(low_num, den), Fraction(up_num, den * den2)

def bound(p, r=Fraction(199, 200), J=1000):
    return r ** (p // J)

if __name__ == '__main__':
    out = []
    primes = [1009, 1999, 2003, 3001, 4999, 7001]
    for p in primes:
        for Q in (10, 30):
            b = p * Q
            dmax = b // 100
            kcs = sorted({floor(Fraction(201, 1000) * p), ceil(Fraction(199, 1000) * p) - 1, (2 * p) // 10})
            worst_lo = Fraction(0); worst_hi = Fraction(0)
            for kc in kcs:
                for d in (0, dmax):
                    for a in sorted({0, d}):
                        tl, th = tails(p, Q, d, a, kc)
                        worst_lo = max(worst_lo, tl); worst_hi = max(worst_hi, th)
            B = bound(p)
            # mutants: .05 threshold (lower side) with worst case
            tl05 = max(tails(p, Q, dmax, 0, kc, lo_frac=Fraction(5, 100))[0] for kc in kcs)
            print(f"p={p} Q={Q} worst_low={float(worst_lo):.3e} worst_high={float(worst_hi):.3e} "
                  f"bound={float(B):.4f} low_ok={worst_lo <= B} high_ok={worst_hi <= B} "
                  f"mut_p/100={float(bound(p, J=100)):.3e} ok={max(worst_lo, worst_hi) <= bound(p, J=100)} "
                  f"mut_99/100={float(bound(p, r=Fraction(99, 100))):.3e} ok={max(worst_lo, worst_hi) <= bound(p, r=Fraction(99, 100))} "
                  f"mut_.05_low={float(tl05):.4f} ok={tl05 <= B}")
            sys.stdout.flush()
