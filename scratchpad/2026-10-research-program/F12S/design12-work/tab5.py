"""Round 12 design, test T1: the lists of pairs (q, |t|) of nine-dyadic section 3, inequality (5).

Written by the designer of round 12 from the text of nine-dyadic section 3 (not a copy of the contributed
audit.py). Floating point (double) for the search and the margins; the sums are of at most 143 terms of
size <= 1, so the rounding error is below 1e-12.

For d in {1, 8, 9}: K = 9 (d = 9) or 9d; grid index 1 <= j < 2K; e = gcd(j, K/d), r = (K/d)/e, N = j/e.
Weight w_j = min(1, 2f(j/K) + 2/m0), 2f(z) = (2 - z + sin(pi z)/pi)/2, m0 = 9*2^58.
C(1) = 1, C(3) = .578, C(9) = 1/3.
S(d, q, t) = sum over j with q | N_j of w_j * C(r_j) * min(1, (7.18 q r_j / (N_j t))^2).
Admissible (q, t): 1 <= q <= 143, 1 <= t <= 700, gcd(q, t) = gcd(q, m), 2-part of q = 2-part of t,
d = 9 -> 3 | t, d != 9 and 3 !| q -> 3 !| t, q % 4 != 2, d = 8 -> q even.
Tab(d) = {admissible (q, t) : S >= .44}.  Output: Tab(d), the least margin above .44 inside, the largest
value below .44 outside, and whether S is weakly decreasing in t (so the text's early stop is the same set).
"""
import sys, json
from math import gcd, sin, pi

M0 = 9 * 2 ** 58


def twof(z):
    return (2 - z + sin(pi * z) / pi) / 2


def grid(d):
    K = 9 if d == 9 else 9 * d
    rows = []
    for j in range(1, 2 * K):
        e = gcd(j, K // d)
        r, N = (K // d) // e, j // e
        w = min(1.0, twof(j / K) + 2 / M0)
        rows.append((j, r, N, w))
    return K, rows


C = {1: 1.0, 3: 0.578, 9: 1 / 3}


def adm(d, q, t):
    if q % 4 == 2 or (d == 8 and q % 2):
        return False
    if gcd(q, t) != gcd(q, M0) or (q & -q) != (t & -t):
        return False
    if d == 9 and t % 3:
        return False
    if d != 9 and q % 3 and t % 3 == 0:
        return False
    return True


def S(rows, q, t):
    tot = 0.0
    for j, r, N, w in rows:
        if N % q == 0:
            tot += w * C[r] * min(1.0, (7.18 * q * r / (N * t)) ** 2)
    return tot


out = {}
for d in (1, 8, 9):
    K, rows = grid(d)
    tab, inside, outside = [], [], []
    mono = True
    nact = 0
    for q in range(1, 2 * K):
        prev = None
        if not any(N % q == 0 for _, _, N, _ in rows):
            continue
        nact += 1
        for t in range(1, 701):
            if not adm(d, q, t):
                continue
            v = S(rows, q, t)
            if prev is not None and v > prev + 1e-13:
                mono = False
            prev = v
            if v >= 0.44:
                tab.append((q, t))
                inside.append((v - 0.44, q, t))
            else:
                outside.append((0.44 - v, q, t))
    out[d] = tab
    print('d', d, 'K', K, 'pairs', len(tab), 'max q', max(q for q, t in tab), 'max t', max(t for q, t in tab))
    print('   Tab:', tab)
    print('   least margin inside  (S - .44, q, t):', min(inside))
    print('   least margin outside (.44 - S, q, t):', min(outside))
    print('   three closest outside:', sorted(outside)[:3])
    print('   S weakly decreasing in t for every q:', mono, '; q with an active index:', nact)
json.dump({str(d): out[d] for d in out}, open(sys.argv[1], 'w'))
