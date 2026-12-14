"""Referee A: exact tests of the identities of PROOF.md section 2 and 5 on real two-run words.
Usage: python3 -I ident.py SEED NWORDS BMIN BMAX"""
import sys
from random import Random
from math import gcd
from fractions import Fraction
from collections import Counter
sys.path.insert(0, sys.argv[5] if len(sys.argv) > 5 else '.')
from lib import word_value, digits, coeffs, junctions, moments, phase_F, label_from_F

seed, nw, bmin, bmax = map(int, sys.argv[1:5])
rng = Random(seed)
T = Counter()
fails = []


def pick(b):
    m = b - 1
    L = -(-b // 5)
    kind = rng.choice(['gen', 'a=c', 'c=0', 'u=1', 'v=1', 'shared', 'shortv', 'shortu', 'Lfree'])
    a = rng.randrange(1, b)
    c = rng.randrange(0, b)
    if kind == 'a=c':
        c = a
    if kind == 'c=0':
        c = 0
    if kind == 'shared':
        g = [d for d in range(2, 60) if m % d == 0]
        if g:
            d = rng.choice(g)
            a = d * rng.randrange(1, max(2, m // d))
            c = d * rng.randrange(0, max(1, m // d))
    if kind == 'Lfree':
        L = rng.randrange(2, 2 * L)
    u = rng.randrange(1, L)
    if kind == 'u=1':
        u = 1
    if kind == 'v=1':
        u = L - 1
    if kind == 'shortv':
        u = L - rng.randrange(1, 4)
    if kind == 'shortu':
        u = rng.randrange(1, 4)
    return kind, a % b, c % b, u, L - u


for _ in range(nw):
    b = rng.randrange(bmin, bmax + 1)
    m = b - 1
    kind, a, c, u, v = pick(b)
    if a == 0:
        a = 1
    L = u + v
    n = word_value(a, c, u, v, b)
    assert digits(n, b) == [c] * v + [a] * u or (c == 0 and digits(n, b)[:1] == [0])
    lens = {}
    for p in (2, 3):
        Z = coeffs(a, c, u, v, p)
        # (m n)^p identity
        assert sum(z * b**e for e, z in Z.items()) == (m * n)**p
        dg = digits(n**p, b)
        lens[p] = len(dg)
        J = junctions(u, v, p)
        for lo, hi in zip(J, J[1:]):
            for k in range(lo, min(hi, len(dg))):
                F = phase_F(Z, k, m, p)
                lab, zero = label_from_F(F, m)
                inner = k >= lo + p + 1
                if inner:
                    if zero:
                        T['zero phase'] += 1
                        if dg[k] not in (0, m):
                            fails.append(('zero', b, a, c, u, v, p, k))
                    else:
                        T['formula'] += 1
                        if lab != dg[k]:
                            fails.append(('formula', b, a, c, u, v, p, k, lab, dg[k]))
                else:
                    T['low-place tested'] += 1
                    if zero or lab != dg[k]:
                        T['low-place differs'] += 1
                # linear form
                if inner and not zero:
                    X, U, P = moments(Z, k)
                    if p == 2 or X % m == 0:
                        N = F.__floor__() % m
                        beta = F - F.__floor__()
                        lam = (beta + Fraction(N, m) + beta / m).__floor__()
                        assert lam in (0, 1)
                        T['linear form'] += 1
                        if N + lam != dg[k]:
                            fails.append(('linform', b, a, c, u, v, p, k))
            # step / split structure on the interval
            ks = [k for k in range(lo + p + 1, min(hi, len(dg)))]
            if len(ks) >= 3:
                X, U, P = moments(Z, ks[0])
                if p == 2:
                    Fs = [phase_F(Z, k, m, p) for k in ks]
                    for F0, F1 in zip(Fs, Fs[1:]):
                        T['square steps'] += 1
                        if (F1.__floor__() - F0.__floor__() + X) % m != 0 or F1 - F1.__floor__() != F0 - F0.__floor__():
                            fails.append(('sqstep', b, a, c, u, v, lo))
                else:
                    q = m // gcd(X, m)
                    if q <= 40 and len(ks) >= 3 * q:
                        for k0 in ks[:q]:
                            cl = [k for k in ks if (k - k0) % q == 0]
                            Fs = [phase_F(Z, k, m, p) for k in cl]
                            fr = {F - F.__floor__() for F in Fs}
                            N = [F.__floor__() % m for F in Fs]
                            d1 = {(y - x) % m for x, y in zip(N, N[1:])}
                            T['cube split classes'] += 1
                            if len(fr) != 1 or len(d1) > 1:
                                fails.append(('cubesplit', b, a, c, u, v, lo, q))
    T['words'] += 1
    T['kind ' + kind] += 1
    if L == -(-b // 5):
        s = lens[2] + lens[3]
        T['length checked'] += 1
        if not (5 * L - 3 <= s <= 5 * L):
            fails.append(('len', b, a, c, u, v, s))
    # end coefficients and the named intervals (section 5)
    Z3 = coeffs(a, c, u, v, 3)
    Z2 = coeffs(a, c, u, v, 2)
    if moments(Z2, 2 * L - 1)[0] != a * a or moments(Z3, 3 * L - 1)[0] != a**3:
        fails.append(('highend', b, a, c, u, v))
    if moments(Z2, 0)[0] != -c * c or moments(Z3, 0)[0] != c**3:
        fails.append(('lowend', b, a, c, u, v))
    w = min(u, v)
    X1 = moments(Z3, v)[0]
    X7 = moments(Z3, 2 * L + v - w)[0]
    J3 = junctions(u, v, 3)
    # [v, v+w) and [2L+v-w, 2L+v) must lie between consecutive junctions
    ok1 = all(not (v < e < v + w) for e in J3) and (v + w) in J3
    ok7 = all(not (2 * L + v - w < e < 2 * L + v) for e in J3) and (2 * L + v - w) in J3
    T['X1/X7 tested'] += 1
    if X1 != c * c * (3 * a - 2 * c) or X7 != a * a * (3 * c - 2 * a) or not ok1 or not ok7:
        fails.append(('X1X7', b, a, c, u, v, X1, X7, ok1, ok7))
    if X1 != 0 and (c**6 * (27 * a**3 - 8 * c**3)) % X1 != 0:
        fails.append(('div', b, a, c))
    # 5.1 grouping: gaps between groups
    if 3 * w < L:
        x = a if v == w else c
        if v == w:
            gaps = [(2 * L + v, 3 * L), (L + 2 * v, 2 * L), (3 * v, L)]
        else:
            gaps = [(2 * L, 3 * L - 3 * u), (L, 2 * L - 2 * u), (0, L - u)]
        Xs = [moments(Z3, lo)[0] for lo, hi in gaps]
        inside = [all(not (lo < e < hi) for e in J3) for lo, hi in gaps]
        omitted = 3 * L - sum(hi - lo for lo, hi in gaps)
        T['5.1 grouping'] += 1
        if Xs != [x**3, -2 * x**3, x**3] or not all(inside) or omitted > 12 * w:
            fails.append(('group', b, a, c, u, v, Xs, inside, omitted))

print(dict(sorted(T.items())))
print('failures', len(fails))
for f in fails[:30]:
    print(f)
