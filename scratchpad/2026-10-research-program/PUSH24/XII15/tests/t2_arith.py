#!/usr/bin/env python3
"""XII-15 test 2 (exact integer / rational arithmetic).

D1  Lemma D(i):  for independent v, v' in Z^2:  (m/d) | r_Q(v) r_Q(v') Q^2 det(v, v'),  r_Q(v) = m/gcd(m, Q^2 (l+nR) X).
D2  Lemma D(ii): r_Q((l,0)) >= m/(d Q^2 |l|),  r_Q((0,n)) >= m/(g^2 Q^2 |n|).
D3  Lemma D(iii): brute force, all v in a box: the 'small' modes (r_Q(v) < sqrt(m/d)/(Q |v|_2)) are pairwise dependent.
P1  progression identities: for Q X = g m A + tau, T(k) = F(k) - eps x^2/m:  T(k+Q) - T(k) = tau/m (mod g), and
    n V + l y on k = k* + Q v is a quadratic polynomial in v with second difference Q^2 (l + n R) X / m (mod 1).
G1  Lemma G (divisibility): g*rad(g) | tau for every Q, A with Q X = g m A + tau;  d <= DMAX[g] for g <= 10.
G2  Lemma H (drifting grid): exhaustive exact search for k* (all integers within Q/2 of [k1, k2]), against the bound.
R1  Lemma R (resultant, g = 1): m | r0 Q^2 (l0 + n0 R) X  ==>  m | r0 Q^3 tau (l0^3 tau^2 + n0^3 Q^2).
U1  unit digits: the classes x = Z + (m/h) a with Q x^3 = m A + Q Z: line (1,-1) has r_Q small (m | h' (x^2-1) ...).
Usage: t2_arith.py [seed]
"""
import sys, random
from fractions import Fraction as Fr
from math import gcd, isqrt

DMAX = {1: 1, 2: 2, 3: 3, 4: 8, 5: 5, 6: 6, 7: 7, 8: 8, 9: 27, 10: 10}

def rad(n):
    r, p = 1, 2
    while p * p <= n:
        if n % p == 0:
            r *= p
            while n % p == 0: n //= p
        p += 1
    return r * (n if n > 1 else 1)

def setup(m, x):
    X = x**3; q2, s = divmod(x * x, m); g = gcd(x * x, m); d = gcd(X, m); M = m // g
    R = pow(s // g, -1, M) if M > 1 else 0
    return X, q2, s, g, d, M, R

def rQ(m, Q, l, n, R, X):
    return m // gcd(m, Q * Q * (l + n * R) * X)

def mlist(rng):
    adv = [720, 840, 1260, 2520, 5040, 55440, 720720, 1024, 4096, 2**20, 729, 3**9, 3**12, 5**6, 7**5, 2 * 3**8, 4 * 3**7, 9 * 2**10,
           2**5 * 3**3 * 7, 2310, 30030, 510510, 4 * 1009, 9 * 1013, 8 * 997, 3 * 2003, 4 * 250007, 7 * 100003, 27 * 10007,
           2**6 * 3**4 * 5 * 7, 1000, 999, 1001, 6561, 8192, 16 * 81 * 49, 12 * 100003, 36 * 10007]
    return adv + [rng.randrange(50, 10**6) for _ in range(40)] + [rng.randrange(10**8, 10**12) for _ in range(20)]

def main(seed):
    rng = random.Random(seed)
    cnt = dict(D1=0, D2=0, D3=0, D3small=0, P1=0, G1=0, G1d=0, G2=0, R1=0, U1=0)
    ms = mlist(rng)
    for m in ms:
        for _ in range(30):
            x = rng.choice([rng.randrange(1, m), rng.randrange(1, m), 2 * rng.randrange(1, m // 2 + 1) % m or 1,
                            3 * rng.randrange(1, m // 3 + 1) % m or 1, m - 2, m - 3, 6 * rng.randrange(1, m // 6 + 1) % m or 1])
            if not (1 <= x < m): continue
            X, q2, s, g, d, M, R = setup(m, x)
            if s == 0: continue
            for _ in range(8):
                Q = rng.choice([1, 1, 2, 3, 4, 5, 6, 12, 44, 60])
                l, n, l2, n2 = [rng.randrange(-30, 31) for _ in range(4)]
                det = l * n2 - l2 * n
                if det != 0:
                    r1, r2 = rQ(m, Q, l, n, R, X), rQ(m, Q, l2, n2, R, X)
                    assert (r1 * r2 * Q * Q * det) % (m // d) == 0; cnt['D1'] += 1
                    assert r1 * r2 * Q * Q * abs(det) >= m // d
                if l != 0:
                    assert rQ(m, Q, l, 0, R, X) * d * Q * Q * abs(l) >= m; cnt['D2'] += 1
                if n != 0:
                    assert rQ(m, Q, 0, n, R, X) * g * g * Q * Q * abs(n) >= m; cnt['D2'] += 1
            # G1: divisibility of tau and the d table
            if g <= 10:
                assert d <= DMAX[g] and d % g == 0; cnt['G1d'] += 1
            for Q in (1, 2, 3, 4, 5, 7):
                A = (Q * X) // (g * m) + rng.randrange(-2, 3)
                tau = Q * X - g * m * A
                assert tau % (g * rad(g)) == 0; cnt['G1'] += 1
            # P1: progression identities
            Q = rng.choice([1, 2, 3, 4, 5])
            # find tau = centred residue of Q X mod g m
            tau = (Q * X) % (g * m)
            if tau > g * m // 2: tau -= g * m
            A = (Q * X - tau) // (g * m)
            for eps in (1, -1):
                def T(k): return Fr(X * (k * (k - 1) // 2)) + Fr(X * k, m) + Fr(X, m * m) - eps * Fr(x * x, m)
                k = rng.randrange(-50, 50)
                diff = T(k + Q) - T(k) - Fr(tau, m)
                assert (diff / g).denominator == 1; cnt['P1'] += 1
                # quadratic structure of n V + l y on the progression, with t(v) = t* + tau v/m
                l, n = rng.randrange(-5, 6), rng.randrange(-5, 6)
                ts = Fr(rng.randrange(-99, 100), 100)
                def phase(v):
                    kk = k + Q * v
                    t = ts + Fr(tau * v, m)
                    Fk = Fr(X * (kk * (kk - 1) // 2)) + Fr(X * kk, m) + Fr(X, m * m)
                    V = Fr(R, m) * (Fk - eps * Fr(x * x, m) - t)
                    y = Fk / m + eps * Fr(s, m) + t / 2
                    return n * V + l * y
                d2 = phase(2) - 2 * phase(1) + phase(0) - Fr(Q * Q * (l + n * R) * X, m)
                assert d2.denominator == 1
                d2b = phase(7) - 2 * phase(6) + phase(5) - Fr(Q * Q * (l + n * R) * X, m)
                assert d2b.denominator == 1; cnt['P1'] += 1
            # R1: resultant for unit digits
            if g == 1:
                for _ in range(4):
                    Q = rng.choice([1, 2, 3, 4, 5]); l0, n0 = rng.randrange(-8, 9), rng.randrange(-8, 9)
                    if l0 == 0 or n0 == 0: continue
                    A = (Q * X) // m + rng.randrange(-1, 2); tau = Q * X - m * A
                    r0 = rQ(m, Q, l0, n0, R, X)
                    assert (r0 * Q**3 * tau * (l0**3 * tau**2 + n0**3 * Q**2)) % m == 0; cnt['R1'] += 1
    # D3: brute force on small m
    for m in [60, 64, 81, 96, 105, 120, 128, 144, 210, 243, 256, 360, 420, 512, 729, 840, 1001, 1024, 1260, 2520] + [rng.randrange(30, 3000) for _ in range(20)]:
        for x in [rng.randrange(1, m) for _ in range(12)] + [m - 1, m - 2, 1, 2]:
            if not (1 <= x < m): continue
            X, q2, s, g, d, M, R = setup(m, x)
            if s == 0: continue
            for Q in (1, 2, 3):
                small = []
                Bx = 40
                for l in range(-Bx, Bx + 1):
                    for n in range(-Bx, Bx + 1):
                        if (l, n) == (0, 0): continue
                        r = rQ(m, Q, l, n, R, X)
                        # small  <=>  r < sqrt(m/d)/(Q |v|)  <=>  r^2 Q^2 (l^2+n^2) d < m
                        if r * r * Q * Q * (l * l + n * n) * d < m: small.append((l, n))
                cnt['D3'] += 1; cnt['D3small'] += len(small)
                for i in range(len(small)):
                    a = small[i]; b = small[0]
                    assert a[0] * b[1] - a[1] * b[0] == 0, (m, x, Q, a, b)
    # G2: drifting grid, exact
    for _ in range(700):
        g = rng.choice([1, 2, 3, 4, 7, 8, 9]); Q = rng.randrange(1, 13); A = rng.randrange(0, 100)
        if gcd(A, Q) != 1: continue
        m = rng.randrange(500, 6000); tau = rng.choice([-1, 1]) * g * rng.randrange(1, 15)
        c0 = Fr(rng.randrange(0, 10**6), 10**6) * g
        k1 = rng.randrange(-100, 100); k2 = k1 + rng.randrange(m // 20, m // 8)
        def dist(k):
            v = (c0 + Fr(g * A * k, Q) + Fr(tau * k, Q * m)) % g
            return min(v, g - v)
        bound = max(Fr(0), Fr(g, Q) - Fr(abs(tau) * (k2 - k1), Q * m)) / 2 + Fr(abs(tau), 2 * m)
        lo, hi = k1 - Q // 2, k2 + (Q + 1) // 2          # k* within Q/2 of [k1, k2]
        best = min(dist(k) for k in range(lo, hi + 1))
        assert best <= bound, (g, Q, A, m, tau, float(best), float(bound)); cnt['G2'] += 1
    # U1: unit digits near +-1
    for _ in range(3000):
        h = rng.choice([1, 2, 3, 4, 6, 7, 8, 9, 12, 13, 18, 19, 21, 27]); Nn = rng.randrange(50, 5000); m = h * Nn
        Z = rng.choice([1, -1]); a = rng.randrange(0, h + 1); x = Z + Nn * a
        if not (1 <= x < m) or gcd(x, m) != 1: continue
        X, q2, s, g, d, M, R = setup(m, x)
        for Q in (1, 2, 3):
            if (Q * (X - Z)) % m: continue
            A = Q * (X - Z) // m
            if gcd(A, Q) != 1: continue
            r0 = rQ(m, Q, 1, -1, R, X)
            assert (r0 * Q * Q * (x * x - 1)) % m == 0
            hh = gcd(m, r0 * Q * Q)
            assert (x - Z) % (m // hh) == 0 and hh % Q == 0; cnt['U1'] += 1
    print(cnt)

if __name__ == '__main__':
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
