"""Referee C, PR 14: own checks (written from the mathematics, not from check.py).

1. mn = sum_j (a_{j+1}-a_j) b^(L-j); top-gap X = x^p for arbitrary prefix.
2. Model (2): digit at low-end position i equals floor((m+1){F_p/m}) whenever no nonzero Z_e lies in
   [i-2p, i] and the phase {F_p/m} is nonzero; digit in {0, m} at zero phase.
3. Separation (6): dist(jX, mZ) >= g for 0 < |j| < q, exhaustive for small m.
Exact integer / Fraction arithmetic only.  Usage: python3 -I model_check.py
"""
import random
from fractions import Fraction
from math import gcd, comb


def digits_low(n, b):
    out = []
    while n:
        n, r = divmod(n, b)
        out.append(r)
    return out


def word(b, L, k, rng):
    """k constant runs plus arbitrary gap digits (prefix, between, suffix); leading digit nonzero."""
    gaps = [rng.randint(0, 3) for _ in range(k + 1)]
    run_total = L - sum(gaps)
    cuts = sorted(rng.sample(range(1, run_total), k - 1)) if k > 1 else []
    lens = [y - x for x, y in zip([0] + cuts, cuts + [run_total])]
    w = []
    for r in range(k):
        w += [rng.randrange(b) for _ in range(gaps[r])]
        w += [rng.choice([0, 1, b - 1, rng.randrange(b)])] * lens[r]
    w += [rng.randrange(b) for _ in range(gaps[k])]
    if w[0] == 0:
        w[0] = rng.randrange(1, b)
    return w, gaps[0], lens[0]


def check_word(b, w, t, l):
    m = b - 1
    L = len(w)
    n = 0
    for d in w:
        n = n * b + d
    a = [0] + w + [0]
    c = {L - j: a[j + 1] - a[j] for j in range(L + 1) if a[j + 1] != a[j]}  # exponent -> coeff
    assert sum(v * b ** e for e, v in c.items()) == m * n
    bad = 0
    tested = 0
    for p in (2, 3):
        Z = {0: 1}
        for _ in range(p):
            nz = {}
            for e1, v1 in Z.items():
                for e2, v2 in c.items():
                    nz[e1 + e2] = nz.get(e1 + e2, 0) + v1 * v2
            Z = {e: v for e, v in nz.items() if v}
        assert sum(v * b ** e for e, v in Z.items()) == (m * n) ** p
        # top gap: exponents strictly between p*(L-t) ... check X = x^p for i just below the top cluster
        x = w[t]
        top_lo = p * L - p * t  # lowest exponent of the top cluster (high-end index p*t)
        nxt = p * L - (t + l)   # highest potential exponent outside it
        if top_lo - nxt > 1:
            i = top_lo - 1
            X = sum(v for e, v in Z.items() if e > i)
            assert X == x ** p, (X, x, p)
        dl = digits_low(n ** p, b)
        dl += [0] * (p * L - len(dl))
        nzs = sorted(Z)
        for i in range(p * L):
            if any(i - 2 * p <= e <= i for e in nzs):
                continue
            X = sum(v for e, v in Z.items() if e > i)
            W = sum(e * v for e, v in Z.items() if e > i)
            if p == 2:
                F = Fraction(X, m) + W - (i + 1) * X
            else:
                P = sum(v * comb(e - i - 1, 2) for e, v in Z.items() if e > i)
                F = P + Fraction(W - (i + 1) * X, m) + Fraction(X, m * m)
            ph = (F / m) % 1
            tested += 1
            if ph == 0:
                if dl[i] not in (0, m):
                    bad += 1
            elif dl[i] != int((m + 1) * ph):
                bad += 1
    return tested, bad


def separation(mmax):
    fails = 0
    cases = 0
    for m in range(2, mmax):
        for X in range(m):
            g = gcd(X, m)
            q = m // g
            for j in range(1, q):
                r = (j * X) % m
                cases += 1
                if min(r, m - r) < g:
                    fails += 1
    return cases, fails


if __name__ == "__main__":
    rng = random.Random(20261215)
    T = B = 0
    nw = 0
    for b in (11, 16, 37, 64, 101, 211):
        L = -(-b // 5)
        for k in (1, 2, 3, 4):
            for _ in range(6):
                if L < k + 10:
                    continue
                w, t, l = word(b, L, k, rng)
                tt, bb = check_word(b, w, t, l)
                T += tt
                B += bb
                nw += 1
    print(f"model (2): words {nw}, positions tested {T}, mismatches {B}")
    print("separation (6), m<120: cases %d, failures %d" % separation(120))
