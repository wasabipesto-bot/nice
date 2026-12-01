#!/usr/bin/env python3
"""Edge model for the level counts Q_j of pair-balanced roots of (n, n^2) in an even base b = 2m.
Written 2026-12-01 before the base-30 count existed; shares nothing with the counter.

Model: the low three digits of n and of n^2 follow their true joint law (t and t^2 mod b^3, t uniform);
the leading digit of n and of n^2 follow their true joint law (n uniform in the candidate range); all other
b - 8 digits are independent uniform labels; the digit-sum class multiplies by b - 1.
The 'fair-label' model is the same with all b digits uniform (leading digits nonzero ignored).
usage: edge_model.py BASE [BASE ...]"""
import sys
from math import factorial, isqrt, comb
from fractions import Fraction
from collections import Counter

def cand_range(b):
    """(lo, hi, len_n, len_sq): the n with len(n) + len(n^2) = b; exactly one split is nonempty"""
    out = []
    for l1 in range(1, b):
        l2 = b - l1
        lo = max(b ** (l1 - 1), isqrt(b ** (l2 - 1) - 1) + 1)
        hi = min(b ** l1 - 1, isqrt(b ** l2 - 1))
        if lo <= hi: out.append((lo, hi, l1, l2))
    assert len(out) == 1, out
    return out[0]

def ncand(b):
    lo, hi, _, _ = cand_range(b)
    t = (b * (b - 1) // 2) % (b - 1)
    tot = 0
    for r in range(b - 1):
        if (r + r * r) % (b - 1) == t:
            first = lo + ((r - lo) % (b - 1))
            if first <= hi: tot += (hi - first) // (b - 1) + 1
    return tot

def top_law(b):
    """exact joint law of (leading digit of n, leading digit of n^2) for n uniform in [lo, hi]"""
    lo, hi, l1, l2 = cand_range(b)
    law = Counter()
    p1, p2 = b ** (l1 - 1), b ** (l2 - 1)
    for d1 in range(1, b):
        a, z = max(lo, d1 * p1), min(hi, (d1 + 1) * p1 - 1)
        if a > z: continue
        for d2 in range(1, b):
            a2 = max(a, isqrt(d2 * p2 - 1) + 1)          # smallest n with n^2 >= d2 * p2
            z2 = min(z, isqrt((d2 + 1) * p2 - 1))        # largest n with n^2 < (d2+1) * p2
            if a2 <= z2: law[(d1, d2)] += z2 - a2 + 1
    tot = sum(law.values()); assert tot == hi - lo + 1
    return {k: Fraction(v, tot) for k, v in law.items()}

def low_law(b):
    m3 = b ** 3
    law = Counter()
    for t in range(m3):
        s = t * t % m3
        law[(t % b, t // b % b, t // (b * b), s % b, s // b % b, s // (b * b))] += 1
    return law, m3

def level_weights(sig, k, m):
    """sig: tuple of (e, o) counts for the touched pairs; k untouched pairs. Returns {j: number of labelings of the
    free slots, times the multinomial of slots, giving a pair-balanced word of level j}, or {} if impossible."""
    terms = {(0, 0): 1}                                   # exponents (a, c) of z_E, z_O -> coefficient
    slots = 2 * k
    denom = 2 ** k                                        # prod r_i! over untouched pairs (r = 2)
    for e, o in sig:
        r = 2 - e - o
        if r < 0: return {}
        slots += r
        if r == 0: opts = [((1, 0) if e == 2 else (0, 1) if o == 2 else (0, 0), 1)]
        else: opts = [((1, 0), 1), ((0, 0), 1)] if e == 1 else [((0, 1), 1), ((0, 0), 1)]
        nt = {}
        for (a, c), v in terms.items():
            for (da, dc), w in opts:
                key = (a + da, c + dc); nt[key] = nt.get(key, 0) + v * w
        terms = nt
    out = {}
    arr = factorial(slots) // denom                       # arrangements of the free slots among pairs
    for j in range(0, m // 2 + 1):
        tot = 0
        for (a, c), v in terms.items():
            x, y = j - a, j - c
            if x < 0 or y < 0 or x + y > k: continue
            tot += v * comb(k, x) * comb(k - x, y) * 2 ** (k - x - y)   # coefficient in (zE + zO + 2)^k
        if tot: out[j] = tot * arr
    return out

def model(b):
    m = b // 2
    low, m3 = low_law(b)
    top = top_law(b)
    P = Counter(); cache = {}
    for ld, lc in low.items():
        base = Counter()
        for d in ld: base[d] += 1
        for (d1, d2), pt in top.items():
            cnt = Counter(base); cnt[d1] += 1; cnt[d2] += 1
            pairs = {}
            for d, c in cnt.items():
                e, o = pairs.get(d // 2, (0, 0))
                pairs[d // 2] = (e + c, o) if d % 2 == 0 else (e, o + c)
            sig = tuple(sorted(pairs.values()))
            if sig not in cache: cache[sig] = level_weights(sig, m - len(sig), m)
            w = Fraction(lc, m3) * pt
            for j, v in cache[sig].items(): P[j] += w * v
    scale = Fraction(1, b ** (b - 8))
    N = ncand(b)
    edge = {j: float(N * (b - 1) * P[j] * scale) for j in sorted(P)}
    fair = {}
    for j in range(0, m // 2 + 1):                        # all b digits uniform
        ways = factorial(b) // 2 ** m * comb(m, j) * comb(m - j, j) * 2 ** (m - 2 * j)
        fair[j] = float(N * (b - 1) * Fraction(ways, b ** b))
    return N, edge, fair

if __name__ == "__main__":
    for b in map(int, sys.argv[1:]):
        N, edge, fair = model(b); m = b // 2
        print(f"b={b} candidates={N}")
        for j in edge:
            print(f"  j={j} edge={edge[j]:.2f} fair={fair[j]:.2f}")
        print(f"  R_edge = m(m-1)Q0/(4Q1) = {m*(m-1)*edge[0]/(4*edge[1]):.4f}   (fair labels: 1)")
