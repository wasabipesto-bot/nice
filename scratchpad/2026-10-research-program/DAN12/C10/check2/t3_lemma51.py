# Lemma 5.1 by brute force over all h in [0, b^w).
# A(w,Q,V) = {h : ||h/b^w - r|| <= V b^-w, r rational with denominator <= Q}; p = ceil(log_b 2Q^2), s = ceil(log_b(2V+1)).
# (a) p+s<=w: sum_{h in A} omega(h) <= 4 G^{p+s}, omega = prod_{j<=p} g(a_j) prod_{j>w-s} g(a_j)  (largest admissible omega)
# (b) always: sum_{h in A} Gamma(h) <= 4 G^{p+s}.
# Also the intermediate claim: per prefix pi, the (a_1..a_{w-s}) of members lie in <= 4 strings (we report the max; proof's
# own argument actually gives <= 2).
# Falsifier: any ratio > 1, or > 4 strings per prefix.
from fractions import Fraction as F
from math import floor, ceil, gcd
import itertools, sys

def ceil_log(x, b):
    p = 0
    while b ** p < x:
        p += 1
    return p

def run(b, w, Q, V):
    N = b ** w
    g = [1.0 if min(a, b - 1 - a) == 0 else min(1.0, 1.0 / min(a, b - 1 - a)) for a in range(b)]
    G = sum(g)
    p = ceil_log(2 * Q * Q, b)
    s = ceil_log(2 * V + 1, b)
    inA = bytearray(N)
    rats = set()
    for q in range(1, Q + 1):
        for a in range(q):
            if gcd(a, q) == 1:
                rats.add(F(a, q))
    for r in rats:
        lo = ceil(r * N - V)
        hi = floor(r * N + V)
        for h in range(lo, hi + 1):
            inA[h % N] = 1
    def digits(h):  # a_1 (most significant) .. a_w
        d = []
        for _ in range(w):
            d.append(h % b)
            h //= b
        return d[::-1]
    SG = 0.0
    SW = 0.0
    strings = {}
    for h in range(N):
        if not inA[h]:
            continue
        a = digits(h)
        gam = 1.0
        for x in a:
            gam *= g[x]
        SG += gam
        if p + s <= w:
            om = 1.0
            for x in a[:p]:
                om *= g[x]
            for x in a[w - s:]:
                om *= g[x]
            SW += om
            strings.setdefault(tuple(a[:p]), set()).add(tuple(a[:w - s]))
    bound = 4 * G ** (p + s)
    maxstr = max((len(v) for v in strings.values()), default=0)
    return dict(b=b, w=w, Q=Q, V=float(V), p=p, s=s, nA=sum(inA), N=N,
                ratio_b=SG / bound, ratio_a=(SW / bound if p + s <= w else None), max_strings=maxstr)

cases = []
for b, w in [(4, 6), (4, 7), (8, 4), (8, 5), (16, 3), (16, 4), (6, 4), (10, 4)]:
    N = b ** w
    if N > 70000:
        continue
    for Q in [1, 2, 3, 4, 5, 6, 8, 11]:
        for V in [F(0), F(1, 3), F(1), F(3, 2), F(3), F(7), F(b - 1, 2), F(b * b - 1, 2), F(b * b * b - 1, 2), F(b ** 2), F(b ** 3)]:
            cases.append((b, w, Q, V))
worst_a = worst_b = 0
nearedge = 0
for c in cases:
    r = run(*c)
    if r['ratio_a'] is not None:
        worst_a = max(worst_a, r['ratio_a'])
        if r['p'] + r['s'] >= r['w'] - 1:
            nearedge += 1
            print('near p+s=w:', r)
    worst_b = max(worst_b, r['ratio_b'])
    if (r['ratio_a'] or 0) > 1 or r['ratio_b'] > 1 or r['max_strings'] > 4:
        print('VIOLATION', r)
print('cases', len(cases), 'near-edge (p+s>=w-1) cases', nearedge)
print('worst ratio (a) =', worst_a, ' worst ratio (b) =', worst_b)
