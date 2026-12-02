"""Part B4: mean number of distinct digit values over x for greedy a, at bases 20..100, against the proof's
order-4 Bonferroni lower bound evaluated at the same (s, g) with the exact finite-b binomials:
    LB = 2s + (b - 2s) * sum_{j=1..4} (-1)^(j+1) C(g, j) b^(-j)     (eps_b set to 0),
and against the independence value 2s + (b - 2s)(1 - (1 - 1/b)^g).

n = x*b^s + a with x uniform on the exact interval {x : n in I_b} (Lemma 1.1 boundaries computed with exact
integer roots; we also re-verify the length identity on every sampled n).  s := round(0.0995 b) (the proof's
sigma*; the proof's own s formula is negative at these b).  Toy good set: squares t in [s+1, 2L-2], cubes
t in [s+1, 3L-3] (all positions above the controlled block that exist for every n in I_b, minus position s).
D_G(x) = 2s + #{v not in S_a : v occurs at a position of G}; D(x) = full distinctLetters.
Monte Carlo over x (exhaustive is out of reach: X ~ b^(L-s)).
Falsifying outcome: mean D_G clearly (several standard errors) below LB."""
import os, sys, random, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
from math import comb


def iroot_ceil(N, k):
    # least n with n^k >= N
    lo, hi = 0, 1
    while hi**k < N:
        hi *= 2
    while lo < hi:
        mid = (lo + hi) // 2
        if mid**k >= N:
            hi = mid
        else:
            lo = mid + 1
    return lo


def ndig(m, b):
    c = 0
    while m:
        m //= b; c += 1
    return c


def I_bounds(b):
    L = (b + 3) // 5
    t = b - (5 * L - 3)
    # beta_0..4 = b^(L-1), b^(L-2/3), b^(L-1/2), b^(L-1/3), b^L ; least integer >= beta
    B = [b ** (L - 1), iroot_ceil(b ** (3 * L - 2), 3), iroot_ceil(b ** (2 * L - 1), 2), iroot_ceil(b ** (3 * L - 1), 3), b**L]
    return L, t, B[t], B[t + 1]  # n in [lo, hi)


def run(b, samples, seed, lo_off=1, top_off=0):
    rng = random.Random(seed)
    L, t, lo, hi = I_bounds(b)
    s = round(0.0995 * b)
    a, cnts = greedy_a(b, s, rng=rng)
    assert a is not None and in_T(a, b, s)
    Sa = {digit(a * a, i, b) for i in range(s)} | {digit(a**3, i, b) for i in range(s)}
    xlo = -((a - lo) // b**s)  # ceil((lo - a)/b^s)
    xhi = (hi - 1 - a) // b**s
    G2 = range(s + lo_off, 2 * L - 1 - top_off)
    G3 = range(s + lo_off, 3 * L - 2 - top_off)
    g = len(G2) + len(G3)
    tot = tot2 = totG = totG2 = 0.0
    for _ in range(samples):
        x = rng.randint(xlo, xhi)
        n = x * b**s + a
        assert lo <= n < hi
        n2, n3 = n * n, n**3
        assert ndig(n2, b) + ndig(n3, b) == b
        d2 = [digit(n2, i, b) for i in range(ndig(n2, b))]
        d3 = [digit(n3, i, b) for i in range(ndig(n3, b))]
        assert set(d2[:s]) | set(d3[:s]) == Sa
        D = len(set(d2) | set(d3))
        vals = {d2[i] for i in G2} | {d3[i] for i in G3}
        DG = 2 * s + len(vals - Sa)
        tot += D; tot2 += D * D; totG += DG; totG2 += DG * DG
    m = tot / samples; mG = totG / samples
    seG = math.sqrt(max(totG2 / samples - mG * mG, 0) / samples)
    LB = 2 * s + (b - 2 * s) * sum((-1) ** (j + 1) * comb(g, j) / b**j for j in range(1, 5))
    IND = 2 * s + (b - 2 * s) * (1 - (1 - 1 / b) ** g)
    return dict(b=b, L=L, s=s, a=a, g=g, X=xhi - xlo + 1, meanD=m, meanDG=mG, seDG=seG, LB=LB, indep=IND,
                z=(mG - LB) / seG if seG else float('nan'), z_ind=(mG - IND) / seG if seG else float('nan'))


if __name__ == '__main__':
    for b in (20, 23, 30, 37, 50, 64, 70, 87, 100):
        if b % 5 == 1:
            continue
        for seed in (1, 2):
            r = run(b, 4000, seed)
            print(f"b={r['b']} L={r['L']} s={r['s']} g={r['g']} X={r['X']:.3e} a={r['a']}  mean D={r['meanD']:.3f} ({r['meanD']/b:.4f}b)  "
                  f"mean D_G={r['meanDG']:.3f}±{r['seDG']:.3f}  Bonferroni-4 LB={r['LB']:.3f} ({r['LB']/b:.4f}b)  indep={r['indep']:.3f}  "
                  f"(D_G-LB)/se={r['z']:.1f}  (D_G-indep)/se={r['z_ind']:.1f}")
            sys.stdout.flush()
