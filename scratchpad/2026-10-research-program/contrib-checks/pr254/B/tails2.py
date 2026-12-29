# Referee B, PR 254: the contributed per-side events (X < .03p, X > .056p) at the extreme densities that
# MatchedLaw and Typical allow (k/|C| in [.05, .064], |B| in [.798p, .802p]), exact hypergeometric tails,
# against (199/200)^floor(p/1000) and its mutants. Exact integers. |C| = 8p (Q = 10).
from math import comb, ceil, floor
from fractions import Fraction as Fr

def hyp_tail(N, n, K, pred):
    num = sum(comb(K, x) * comb(N - K, n - x) for x in range(max(0, n - (N - K)), min(n, K) + 1) if pred(x))
    return Fr(num, comb(N, n))

for p in (1009, 2003, 4001):   # kept small: one foreground run under a minute
    j = p // 1000
    for mult in (8,):
        N = mult * p
        out = []
        # lower side: smallest sample density, smallest bin part
        k_lo = ceil(Fr(5, 100) * N); B_lo = ceil(Fr(798, 1000) * p)
        low = hyp_tail(N, k_lo, B_lo, lambda x: 1000 * x < 30 * p)
        # upper side: largest sample density, largest bin part
        k_hi = floor(Fr(64, 1000) * N); B_hi = floor(Fr(802, 1000) * p)
        high = hyp_tail(N, k_hi, B_hi, lambda x: 56 * p < 1000 * x)
        r = Fr(199, 200) ** j
        m100 = Fr(199, 200) ** (p // 100)
        m99 = Fr(99, 100) ** j
        # mutant threshold .05 on the lower side
        low05 = hyp_tail(N, k_lo, B_lo, lambda x: 1000 * x < 50 * p)
        print(f"p={p} |C|={N} low={float(low):.3e} high={float(high):.3e} bound={float(r):.4f} ok={low <= r and high <= r} "
              f"| p/100: {float(m100):.3e} ok={low <= m100 and high <= m100} | 99/100: ok={low <= m99 and high <= m99} "
              f"| .05: {float(low05):.4f} ok={low05 <= r}", flush=True)
