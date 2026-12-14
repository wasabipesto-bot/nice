#!/usr/bin/env python3
"""Referee C, PR4: small exact/float checks of section 3.1-3.2 statements that are scale free.  Own code.

T1  expansion  e(h d/b) = sum_{j mod M} c_j e((h+jb) x/M),  d = floor(b x/M), M = m^3, every x on the grid,
    every nonzero h in (-b/2, b/2];  |c_j| <= 2/(1+|j|);  sum_j |c_j| <= 20 L0.            (m = 3..9)
T9  uniqueness of the bin (pure arithmetic): for every h in [1, b/2], the number of j, |j| <= J, for which
    (h + j b)/m has reduced denominator <= R is at most one when 2 J R^2 < m; and how often it is 2 or more
    when that size condition is broken (to see that the condition is what carries the claim).
T10 shift bound on synthetic quadratic phases  u_n = e((alpha n + beta n(n-1)/2 * 1)/...) with second
    difference of exact order d | m:  H |sum_{n<N} u_n| <= sqrt(N m H) + 2 H^2,  H <= d, N <= m.
T11 drift: (p/r) P(k) is constant mod 1 on classes k mod 2r for integer-valued P with integer binomial
    coefficients, and the residual step is -2pX/m: exact rational arithmetic on random data.
T12 alignment: q e0 = 2 p tau over Z whenever |q e0 - 2 p tau| < m (random data).
"""
import cmath, math, sys
from fractions import Fraction
from math import gcd
from random import Random

rng = Random(71)


def e(x):
    return cmath.exp(2j * math.pi * x)


def t1():
    worst = 0.0
    nchk = 0
    for m in range(3, 10):
        b, M = m + 1, m ** 3
        L0 = 10 + math.log2(b)
        tab = [e(t / M) for t in range(M)]
        js = range(-(M - 1) // 2 + (M % 2 == 0), M // 2 + 1)
        assert len(js) == M
        for h in range(-(b - 1) // 2 + (b % 2 == 0), b // 2 + 1):
            if h == 0:
                continue
            assert -b < 2 * h <= b
            cs = []
            for j in js:
                cj = sum(e(-(h / b) * y / M) * tab[(-j * y) % M] for y in range(M)) / M
                assert abs(cj) <= 2 / (1 + abs(j)) + 1e-12, (m, h, j, abs(cj))
                cs.append(cj)
            assert sum(abs(z) for z in cs) <= 20 * L0
            for x in range(M):
                d = b * x // M
                lhs = e(h * d / b)
                rhs = sum(cj * tab[((h + j * b) * x) % M] for cj, j in zip(cs, js))
                worst = max(worst, abs(lhs - rhs))
                nchk += 1
    print(f"T1 expansion: {nchk} grid points, m=3..9, all nonzero h; max |lhs-rhs| = {worst:.2e}; envelope and 20*L0 ok")


def t9():
    for m, J, R in [(999, 5, 9), (1008, 5, 9), (1011, 5, 9), (10080, 8, 24), (10007, 8, 24), (100800, 12, 60),
                    (1008, 5, 12), (1008, 20, 9), (10080, 8, 40), (10080, 60, 24)]:
        b = m + 1
        ok = 2 * J * R * R < m
        two = 0
        lifted = 0
        for h in range(1, b // 2 + 1):
            n = 0
            for j in range(-J, J + 1):
                nu = h + j * b
                if m // gcd(nu, m) <= R:
                    n += 1
            lifted += n >= 1
            two += n >= 2
        print(f"T9 m={m} J={J} R={R} size condition 2JR^2<m: {ok};  h with a lift: {lifted};  h with two or more lifts: {two}")
        if ok:
            assert two == 0


def t10():
    worst = 0.0
    n = 0
    for _ in range(4000):
        m = rng.randrange(50, 3000)
        X = rng.randrange(1, m)
        nu = rng.randrange(1, 5 * m)
        d = m // gcd(nu * X, m)
        if d < 2:
            continue
        N = rng.randrange(1, m + 1)
        H = rng.randrange(1, d + 1)
        al, c0 = rng.random(), rng.random()
        # phase with second difference nu X / m: q(n) = c0 + al n + (nu X/m) n(n-1)/2, reduced mod 1 exactly
        s = 0j
        for k in range(N):
            quad = ((nu * X * (k * (k - 1) // 2)) % m) / m
            s += e(c0 + al * k + quad)
        lhs = H * abs(s)
        rhs = math.sqrt(N * m * H) + 2 * H * H
        worst = max(worst, lhs / rhs)
        n += 1
        assert lhs <= rhs + 1e-6
    print(f"T10 shift bound: {n} random quadratic phases (m<3000, N<=m, H<=d): max lhs/rhs = {worst:.4f}")


def t11():
    n = 0
    for _ in range(20000):
        m = rng.randrange(2, 5000)
        # P(k) = sum_e Z_e C(e-k-1, 2) over a few exponents
        Zs = [(rng.randrange(0, 4000), rng.randrange(-m ** 3, m ** 3)) for _ in range(rng.randrange(1, 5))]
        X = sum(z for _, z in Zs)
        U = sum(ee * z for ee, z in Zs)
        def P(k):
            return sum(z * ((ee - k - 1) * (ee - k - 2) // 2) for ee, z in Zs)
        def F3(k):
            return Fraction(P(k)) + Fraction(U - (k + 1) * X, m) + Fraction(X, m * m)
        nu = rng.randrange(-m * m, m * m)
        if nu == 0:
            continue
        zf = Fraction(nu, m)
        p, r = zf.numerator, zf.denominator
        k = rng.randrange(-3000, 3000)
        # (p/r) P is constant mod 1 along k -> k + 2r
        assert (p * (P(k + 2 * r) - P(k))) % r == 0
        # full phase step over 2r:  nu*phi(k+2r) - nu*phi(k) = -2pX/m  (mod 1),  phi = F3/m
        step = zf * (F3(k + 2 * r) - F3(k)) + Fraction(2 * p * X, m)
        assert step.denominator == 1
        # second difference of nu*phi is nu X/m
        sd = zf * (F3(k + 2) - 2 * F3(k + 1) + F3(k)) - Fraction(nu * X, m)
        assert sd == 0
        # M phi integral
        assert (F3(k) * m * m).denominator == 1
        n += 1
    print(f"T11 drift identities: {n} random cases ok (2r-periodicity of (p/r)P, step -2pX/m, second difference nu X/m, m^2 F3 integral)")


def t12():
    n = 0
    for _ in range(200000):
        m = rng.randrange(10, 10 ** 9)
        q = rng.randrange(1, 200)
        if gcd(q, m) > 1:
            continue
        tau = rng.choice([-1, 1]) * rng.randrange(1, 200)
        X = (tau * pow(q, -1, m)) % m
        assert (q * X - tau) % m == 0
        p = rng.choice([-1, 1]) * rng.randrange(1, 5000)
        e0 = (2 * p * X) % m
        if 2 * e0 > m:
            e0 -= m
        if abs(q * e0 - 2 * p * tau) < m:
            assert q * e0 == 2 * p * tau
            n += 1
    print(f"T12 alignment q e0 = 2 p tau under the size bound: {n} cases ok")


if __name__ == '__main__':
    which = sys.argv[1:] or ['t1', 't9', 't10', 't11', 't12']
    for w in which:
        globals()[w]()
