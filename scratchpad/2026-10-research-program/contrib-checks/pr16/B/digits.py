"""Referee B, PR 16: exact tests of the digit model of run-growth/PROOF.md section 2 and the anchor of section 3.

Random words with k runs in base b (niceness is not needed for these identities).  For p = 2, 3:
  * (b-1) n = sum of K = k+1 change terms (a_{j+1}-a_j) b^{L-j};
  * the number of potential junctions is <= K^p;
  * every actual position i at least 2p+1 above its lower junction has digit floor(b {F_p/m}) when the phase
    is nonzero and digit in {0, m} when it is zero;
  * squares: digit = N_i + floor(beta + N_i/m + beta/m) with F_2 = N_i + beta mod m, step -X;
  * cubes: along residue classes mod q = m/gcd(X,m) the value F_3 mod m is linear with constant fractional part;
  * anchor: on [pL-t-l, pL-pt) the coefficient X equals x^p, for every run (taken as 'the first long one');
  * gcd(x^3, m) divides gcd(x^2, m)^2.
"""
import random, sys
from fractions import Fraction as Fr
from math import gcd, comb
from itertools import combinations_with_replacement as cwr

rng = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 16)

def digits(x, b):
    d = []
    while x:
        d.append(x % b); x //= b
    return d  # low end first

stats = dict(words=0, positions=0, zero_phase=0, fail=0, junc_fail=0, lin2_fail=0, lin3_fail=0,
             lin3_classes=0, anchor_checks=0, anchor_fail=0, gcd_fail=0)

for trial in range(400):
    b = rng.randrange(7, 160)
    m = b - 1
    L = max(2, (b + 4) // 5)
    k = rng.randrange(1, min(L, 7) + 1)
    cuts = sorted(rng.sample(range(1, L), k - 1))
    lens = [y - x for x, y in zip([0] + cuts, cuts + [L])]
    digs = []
    prev = None
    for r, ln in enumerate(lens):
        while True:
            x = rng.randrange(0, b) if r else rng.randrange(1, b)
            if x != prev:
                break
        if rng.random() < 0.1 and r:
            x = rng.choice([0, m]) if prev not in (0, m) else x
            if x == prev:
                x = (prev + 1) % b
        digs += [x] * ln
        prev = x
    n = 0
    for x in digs:
        n = n * b + x
    a = [0] + digs + [0]      # a_0 .. a_{L+1}, high end first
    terms = [(a[j + 1] - a[j], L - j) for j in range(L + 1) if a[j + 1] != a[j] or j in (0, L)]
    K = k + 1
    assert len(terms) == K, (terms, k)
    assert sum(c * b ** e for c, e in terms) == m * n
    stats['words'] += 1
    for p in (2, 3):
        Z = {}
        for combo in cwr(range(K), p):
            e = sum(terms[t][1] for t in combo)
            Z.setdefault(e, 0)
        # exact coefficients by expanding
        poly = {0: 1}
        for _ in range(p):
            new = {}
            for e1, c1 in poly.items():
                for c2, e2 in terms:
                    new[e1 + e2] = new.get(e1 + e2, 0) + c1 * c2
            poly = new
        for e, c in poly.items():
            Z[e] = c
        assert sum(c * b ** e for e, c in Z.items()) == (m * n) ** p
        junc = sorted(Z)
        if len(junc) > K ** p:
            stats['junc_fail'] += 1
        D = digits(n ** p, b)
        for i in range(len(D)):
            e0 = max(e for e in junc if e <= i)
            if i < e0 + 2 * p + 1:
                continue
            X = sum(c for e, c in Z.items() if e > i)
            U = sum(e * c for e, c in Z.items() if e > i)
            P0 = sum(c * comb(e - i - 1, 2) for e, c in Z.items() if e > i)
            if p == 2:
                F = Fr(X, m) + U - (i + 1) * X
            else:
                F = P0 + Fr(U - (i + 1) * X, m) + Fr(X, m * m)
            ph = (F / m) % 1
            stats['positions'] += 1
            if ph == 0:
                stats['zero_phase'] += 1
                if D[i] not in (0, m):
                    stats['fail'] += 1
            elif D[i] != (b * ph).numerator // (b * ph).denominator:
                stats['fail'] += 1
            if p == 2:
                Fm = F % m
                N = Fm.numerator // Fm.denominator
                beta = Fm - N
                lam = beta + Fr(N, m) + beta / m
                if D[i] != N + lam.numerator // lam.denominator and ph != 0:
                    stats['lin2_fail'] += 1
        if p == 3:
            # linearity along classes mod q in each gap
            for lo, hi in zip(junc, junc[1:] + [3 * L]):
                st = lo + 7
                if hi - st < 3:
                    continue
                X = sum(c for e, c in Z.items() if e > st)
                g = gcd(X, m); q = m // g
                if q > (hi - st) // 3:
                    continue
                def F3(i):
                    U = sum(e * c for e, c in Z.items() if e > i)
                    P0 = sum(c * comb(e - i - 1, 2) for e, c in Z.items() if e > i)
                    return P0 + Fr(U - (i + 1) * X, m) + Fr(X, m * m)
                for i0 in range(st, st + q):
                    idx = list(range(i0, hi, q))
                    if len(idx) < 3:
                        continue
                    vals = [F3(i) for i in idx]
                    fr = [v % 1 for v in vals]
                    diffs = [(vals[t + 1] - vals[t]) % m for t in range(len(vals) - 1)]
                    stats['lin3_classes'] += 1
                    if len(set(fr)) != 1 or len(set(diffs)) != 1 or any(d.denominator != 1 for d in diffs):
                        stats['lin3_fail'] += 1
        # anchor: for every run r with prefix t, length l, digit x: X = x^p on [pL-t-l, pL-p t)
        t = 0
        for ln in lens:
            x = digs[t]
            lo, hi = p * L - t - ln, p * L - p * t
            for i in range(max(lo, 0), hi):
                X = sum(c for e, c in Z.items() if e > i)
                stats['anchor_checks'] += 1
                if X != x ** p:
                    stats['anchor_fail'] += 1
            t += ln

for _ in range(20000):
    mm = rng.randrange(2, 10 ** 6); x = rng.randrange(0, mm)
    if (gcd(x * x, mm) ** 2) % gcd(x ** 3, mm):
        stats['gcd_fail'] += 1
print(stats)
