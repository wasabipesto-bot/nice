#!/usr/bin/env python3
# Referee C, pr16. Exact tests (integers and fractions) of the junction structure of a k-run word:
#   (a) number of junctions of (mn)^p against C(K+p-1,p) and K^p;
#   (b) formula (2): digit = floor(b*{F_p/m}) at every actual position at least 2p+1 above the lower junction of
#       its gap, when the phase is non-zero; digit in {0,m} when the phase is zero;
#   (c) linear form of the square labels: d = N + lambda(N);
#   (d) cube gap split modulo q = m/gcd(X,m): constant fractional part and stride-q second difference 0 mod m;
#   (e) the anchor gap of a run with prefix t and length l > (p-1)t: X = x^p on [pL-(t+l), pL-pt);
#   (f) my own count of scale entries against 5K^3.
# No niceness is assumed anywhere (none of (a)-(e) needs it). Written from the mathematics; nothing contributed
# was run or copied.
import random
from fractions import Fraction as Fr
from math import comb, gcd, floor
from itertools import product

def digits(N, b):
    ds = []
    while N:
        ds.append(N % b)
        N //= b
    return ds  # low end first

def word(b, runs):
    n = 0
    for d, l in runs:
        for _ in range(l):
            n = n * b + d
    return n

def terms(runs):
    L = sum(l for _, l in runs)
    out, prev, pos = [], 0, 0
    for d, l in runs:
        out.append((d - prev, L - pos))
        prev = d
        pos += l
    out.append((-prev, 0))
    return L, out

def power(ts, p):
    Z = {}
    for tup in product(ts, repeat=p):
        c, e = 1, 0
        for (cc, ee) in tup:
            c *= cc
            e += ee
        Z[e] = Z.get(e, 0) + c
    return Z

def frac(x):
    return x - floor(x)

random.seed(20261215)
stats = {"words": 0, "pos_checked": 0, "zero_phase": 0, "linear_checked": 0, "split_classes": 0,
         "anchor_checked": 0, "fail_less_trim": 0}
maxJ = {}
for trial in range(1500):
    b = random.randint(4, 30)
    m = b - 1
    k = random.randint(1, 5)
    K = k + 1
    if K > b:
        continue
    runs, prev = [], None
    for r in range(k):
        while True:
            d = random.randint(1 if r == 0 else 0, m)
            if d != prev:
                break
        prev = d
        runs.append((d, random.choice([1, 1, 2, 3, 5, 8, 13])))
    n = word(b, runs)
    L, ts = terms(runs)
    assert sum(c * b ** e for c, e in ts) == m * n and len(ts) == K
    stats["words"] += 1
    for p in (2, 3):
        Z = power(ts, p)
        J = sorted(Z)
        assert J[0] == 0 and J[-1] == p * L
        assert len(J) <= comb(K + p - 1, p) <= K ** p
        maxJ[(K, p)] = max(maxJ.get((K, p), 0), len(J))
        assert sum(abs(v) for v in Z.values()) <= (K * m) ** p
        dg = digits(n ** p, b)
        assert p * (L - 1) + 1 <= len(dg) <= p * L
        for gi in range(len(J) - 1):
            lo, hi = J[gi], J[gi + 1]
            up = [(e, Z[e]) for e in J if e >= hi]
            X = sum(z for e, z in up)
            U = sum(e * z for e, z in up)
            g = gcd(X, m)  # gcd(0,m)=m
            q = m // g
            F3 = {}
            for i in range(lo, min(hi, len(dg))):
                P0 = sum(z * comb(e - i - 1, 2) for e, z in up)
                if p == 2:
                    F = Fr(X, m) + U - (i + 1) * X
                else:
                    F = P0 + Fr(U - (i + 1) * X, m) + Fr(X, m * m)
                    F3[i] = F
                ph = frac(F / m)
                pred = floor(b * ph)
                if i >= lo + 2 * p + 1:
                    stats["pos_checked"] += 1
                    if ph != 0:
                        assert pred == dg[i], (b, runs, p, i)
                    else:
                        stats["zero_phase"] += 1
                        assert dg[i] in (0, m), (b, runs, p, i)
                elif ph != 0 and pred != dg[i]:
                    stats["fail_less_trim"] += 1   # informational: the formula does fail inside the trimmed zone
                if p == 2:
                    Ni = (X // m + U - (i + 1) * X) % m
                    beta = Fr(X % m, m)
                    lam = floor(beta + Fr(Ni, m) + beta / m)
                    assert lam in (0, 1) and Ni + lam == pred
                    stats["linear_checked"] += 1
            if p == 3 and F3:
                idx = sorted(F3)
                for r0 in range(q):
                    cl = [i for i in idx if i % q == r0]
                    if not cl:
                        continue
                    stats["split_classes"] += 1
                    assert len({frac(F3[i]) for i in cl}) == 1
                    fl = [floor(F3[i]) for i in cl]
                    for a in range(len(fl) - 2):
                        assert (fl[a + 2] - 2 * fl[a + 1] + fl[a]) % m == 0
        # anchor gap for every run with l > (p-1)t
        t = 0
        for (x, l) in runs:
            if l > (p - 1) * t:
                lo, hi = p * L - (t + l), p * L - p * t
                assert lo in Z and hi in Z
                assert not any(lo < e < hi for e in J)
                assert sum(z for e, z in Z.items() if e >= hi) == x ** p
                stats["anchor_checked"] += 1
            t += l
print("stats", stats)
print("max number of junctions seen, (K,p): seen / C(K+p-1,p) / K^p")
for (K, p) in sorted(maxJ):
    print("  K=%d p=%d: %d / %d / %d" % (K, p, maxJ[(K, p)], comb(K + p - 1, p), K ** p))
print("entries: text bound k+K^2+2+3(K^3+2), my structural bound k+(C(K+1,2)+1)+3(C(K+2,3)+1), intervals 5K^3+1")
for K in list(range(2, 12)) + [20, 50, 100, 1000]:
    k = K - 1
    text = k + K * K + 2 + 3 * (K ** 3 + 2)
    mine = k + (comb(K + 1, 2) - 1 + 2) + 3 * (comb(K + 2, 3) - 1 + 2)
    assert mine <= text <= 5 * K ** 3 < 5 * K ** 3 + 1
    print("  K=%d: text %d, mine %d, 5K^3 = %d" % (K, text, mine, 5 * K ** 3))
print("ALL ASSERTIONS PASSED")
