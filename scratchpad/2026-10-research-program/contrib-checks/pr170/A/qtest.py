# Referee A, PR 170: own tests of the two WQ gadgets, from the pinned definitions (W3/C4-PROVE.md section 1).
# Standard library only. Usage: python3 qtest.py
import itertools, random, sys
from math import gcd

def pinned(b):
    L = (b + 3) // 5
    s = L // 2
    e = L - 2 * s
    return L, s, e, b ** s, b ** (s + e)

def digs(m, b, k):
    out = []
    for _ in range(k):
        m, r = divmod(m, b)
        out.append(r)
    return out

def length(m, b):
    # number of base-b digits of m (0 for m = 0), exact
    if m == 0:
        return 0
    from math import log2
    k = max(0, int(m.bit_length() / log2(b)) - 2)
    while b ** k <= m:
        k += 1
    return k

def window(b, x, y):
    L, s, e, B, U = pinned(b)
    n = x * B + y
    return (n ** 3 // b ** L) % B

def forced_low(b, y):
    L, s, e, B, U = pinned(b)
    return digs(y * y % B, b, s) + digs(y ** 3 % B, b, s)

def wq(b, F, y, A):
    # WQ of section 3.4 with the full range: the x in A whose s window digits avoid F
    L, s, e, B, U = pinned(b)
    return [x for x in A if not (set(digs(window(b, x, y), b, s)) & F)]

def gadget1(d, spacing=2, fix3=True):
    c = 10 * d + 1
    if fix3 and c % 3 == 0:
        c += 10
    b = 3 * c * c + 9
    L, s, e, B, U = pinned(b)
    g = spacing
    def X(u):
        P = sum(ui * b ** (s - 2 * d - 2 - g * i) for i, ui in enumerate(u))
        f = b - 2 - sum(u) - c - d
        assert 0 <= f < b
        return B + P + f * b ** (s - 8 * d - 8)
    def Y(v):
        Yv = sum(vj * b ** (2 * d + 2 + g * j) for j, vj in enumerate(v)) + (d - sum(v)) * b ** (4 * d + 2)
        return c + Yv
    return b, c, X, Y

def gadget2(d, hshift=0):
    s0 = 4 * d + 10
    b = 10 * s0 + 2
    L, s, e, B, U = pinned(b)
    assert s == s0
    h = s // 2 + hshift
    def X(u):
        return B + 1 + sum((i + 1) * ui * b ** (h + i) for i, ui in enumerate(u))
    return b, X

def dot(u, v):
    return sum(a * c for a, c in zip(u, v))

def test1(d, sample=None, spacing=2, fix3=True, rng=None):
    b, c, X, Y = gadget1(d, spacing, fix3)
    L, s, e, B, U = pinned(b)
    assert e == 1 and L == 2 * s + 1
    vecs = list(itertools.product((0, 1), repeat=d))
    us = vecs if sample is None else [tuple(rng.randint(0, 1) for _ in range(d)) for _ in range(sample)]
    vs = vecs if sample is None else [tuple(rng.randint(0, 1) for _ in range(d)) for _ in range(sample)]
    xs = {u: X(u) for u in us}
    bad = 0; stats = dict(units=0, sieve=0, len_ok=0, fail_forced=0, other_digits_mult3=0, pairs=0)
    A = sorted(set(xs.values()))
    assert len(A) == len(set(us)), "prefixes not injective"
    assert all(U // b <= x < U for x in A)
    for v in vs:
        y = Y(v)
        assert 0 <= y < B
        ans = set(wq(b, {1}, y, A))
        want = {xs[u] for u in us if dot(u, v) == 0}
        if ans != want:
            bad += 1
        for u in us:
            n = xs[u] * B + y
            stats['pairs'] += 1
            stats['units'] += gcd(n, b) == 1
            stats['len_ok'] += (length(n * n, b) + length(n ** 3, b) == b) and n < b ** L
            stats['sieve'] += (n * n + n ** 3 - b * (b - 1) // 2) % (b - 1) == 0
            E = forced_low(b, y)
            stats['fail_forced'] += len(set(E)) < len(E)
            w = digs(window(b, xs[u], y), b, s)
            stats['other_digits_mult3'] += all(z % 3 == 0 for z in w[1:]) and w[0] == (dot(u, v) > 0)
    return b, s, bad, stats

def test2(d, sample=None, hshift=0, rng=None):
    b, X = gadget2(d, hshift)
    L, s, e, B, U = pinned(b)
    assert e == 1
    vecs = list(itertools.product((0, 1), repeat=d))
    us = vecs if sample is None else [tuple(rng.randint(0, 1) for _ in range(d)) for _ in range(sample)]
    vs = vecs if sample is None else [tuple(rng.randint(0, 1) for _ in range(d)) for _ in range(sample)]
    xs = {u: X(u) for u in us}
    A = sorted(set(xs.values()))
    assert len(A) == len(set(us)) and all(U // b <= x < U for x in A)
    y = b
    bad = 0; formula_bad = 0; fail_forced = len(set(forced_low(b, y))) < 2 * s
    for u in us:
        E = xs[u] - B - 1
        if window(b, xs[u], y) != B // b + 3 + 6 * E + 3 * b:
            formula_bad += 1
    for v in vs:
        F = {6 * (i + 1) for i, vi in enumerate(v) if vi}
        ans = set(wq(b, F, y, A))
        want = {xs[u] for u in us if dot(u, v) == 0}
        bad += ans != want
    return b, s, bad, formula_bad, fail_forced

if __name__ == '__main__':
    rng = random.Random(170)
    for d in range(1, 5):
        print('G1 exhaustive d=%d' % d, test1(d), flush=True)
    for d in (6, 8):
        print('G1 sample d=%d' % d, test1(d, sample=12, rng=rng), flush=True)
    print('G1 MUTANT spacing 1, d=2', test1(2, spacing=1)[:3], flush=True)
    print('G1 MUTANT spacing 1, d=3', test1(3, spacing=1)[:3], flush=True)
    print('G1 MUTANT no 3-fix (c=21), d=2', test1(2, fix3=False)[:3], test1(2, fix3=False)[3]['units'], flush=True)
    for d in range(1, 8):
        print('G2 exhaustive d=%d' % d, test2(d), flush=True)
    print('G2 sample d=12', test2(12, sample=20, rng=rng), flush=True)
    for hs in (-3, -1):
        try:
            print('G2 MUTANT h shift %d d=3' % hs, test2(3, hshift=hs), flush=True)
        except AssertionError as ex:
            print('G2 MUTANT h shift %d d=3 assertion' % hs, ex, flush=True)
