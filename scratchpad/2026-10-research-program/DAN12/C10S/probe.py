#!/usr/bin/env python3
"""C10S probe: the digit sum Sigma(n) = s_b(n^2) + s_b(n^3) for n in A_b (b = 2^k), against the model
(b-1) * U_b(s), U_b = law of the sum of b independent uniform digits (exact, by convolution)."""
import sys, math, random
from fractions import Fraction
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
def U_centre(b):
    # exact U_b(b(b-1)/2 + j(b-1)) for j = -2..2 via big-integer polynomial power (coefficients of (1+x+..+x^(b-1))^b)
    if b > 256: return None
    poly = (1 << (b*0 + 0))  # placeholder
    # pack coefficients into a big integer with wide slots
    slot = b * b.bit_length() + 8          # bits per coefficient: b^b < 2^(b*log2 b)
    base = sum(1 << (slot*i) for i in range(b))
    p = pow(base, b)
    mask = (1 << slot) - 1
    c = b*(b-1)//2
    tot = b**b
    return {j: Fraction((p >> (slot*(c + j*(b-1)))) & mask, tot) for j in (-2, -1, 0, 1, 2)}
def run(b, N, seed=13):
    k = b.bit_length() - 1
    lo, hi = bounds(b); m1 = b - 1
    res = [r for r in range(m1) if (r*r*(r+1)) % m1 == 0]
    rng = random.Random(seed); mask = b - 1
    c = b*(b-1)//2; hist = {}; s1 = 0; s2 = 0; off = 0
    for _ in range(N):
        while True:
            n = rng.randrange(lo, hi); r = res[rng.randrange(len(res))]
            n -= (n - r) % m1
            if n >= lo: break
        S = 0
        for v in (n*n, n**3):
            while v: S += v & mask; v >>= k
        if (S - c) % m1: off += 1
        j = (S - c)//m1; hist[j] = hist.get(j, 0) + 1
        s1 += S - c; s2 += (S - c)**2
    mean = s1/N; var = s2/N - mean*mean
    U = U_centre(b)
    model0 = math.sqrt(6*(b-1)/(math.pi*b*(b+1)))
    p0 = hist.get(0, 0)/N
    line = (f"b={b} N={N}: off-lattice {off}; P(Sigma=b(b-1)/2)={p0:.5f} (hits {hist.get(0,0)}); "
            f"sqrt(6(b-1)/(pi b(b+1)))={model0:.5f} ratio={p0/model0:.3f}±{math.sqrt(p0/N)/model0:.3f}; "
            f"mean-centre={mean:+.1f} (in units of b-1: {mean/m1:+.3f}); var/(b(b^2-1)/12)={var/(b*(b*b-1)/12):.4f}")
    if U:
        ex = {j: float(U[j]*(b-1)) for j in U}
        line += "; exact (b-1)U_b at j=-2..2: " + " ".join(f"{ex[j]:.5f}" for j in sorted(ex)) + \
                "; sampled: " + " ".join(f"{hist.get(j,0)/N:.5f}" for j in sorted(ex))
    return line
if __name__ == '__main__':
    print(run(int(sys.argv[1]), int(sys.argv[2])), flush=True)
