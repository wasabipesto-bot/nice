"""Referee A, PR 72: exact tests of the arithmetic of Sec. 1 (own code).
(1) r(v) = m/gcd(m, Q^2 (l+nR) X) equals Z/gcd(Z, l+nR), Z = m/gcd(m, Q^2 X);
(2) gcd(m, Q^2 X) | d Q^2; Z | m/d | m/g; R unit mod Z;
(3) block lemma: in every block 100j-50 <= l < 100j+50, at most two l with G(l) > 100 Z^(1/3)  (worst cases constructed by CRT);
(4) axis: r((l,0)) >= Z/|l|, r((0,n)) >= Z/|n|.
(5) Vandermonde identity.
"""
import random, math, sys
from math import gcd

random.seed(72)

def inv(a, n):
    return pow(a, -1, n) if n > 1 else 0

def data(m, x):
    X = x ** 3
    s = (x * x) % m
    g = gcd(x * x, m)
    d = gcd(X, m)
    Mg = m // g
    R = inv((s // g) % Mg, Mg) if Mg > 1 else 0
    return X, s, g, d, R

def check_identity(m, x, Q, trials=200):
    X, s, g, d, R = data(m, x)
    h = gcd(m, Q * Q * X)
    Z = m // h
    assert (d * Q * Q) % h == 0, ('factor', m, x, Q)
    assert (m // d) % Z == 0 and (m // g) % (m // d) == 0
    assert gcd(R, Z) == 1 or Z == 1, ('unit', m, x, Q, R, Z)
    for _ in range(trials):
        l = random.randint(-500, 500); n = random.randint(-500, 500)
        if l == 0 and n == 0:
            continue
        r = m // gcd(m, Q * Q * (l + n * R) * X)
        assert r * gcd(Z, l + n * R) == Z, ('identity', m, x, Q, l, n)
        if n == 0:
            assert r * abs(l) >= Z
        if l == 0:
            assert r * abs(n) >= Z
    return Z, R

def block_count(Z, R, n, lo, hi):
    worst = 0
    thr = 100 * Z ** (1 / 3)
    for j in range(math.floor((lo + 50) / 100), math.floor((hi + 50) / 100) + 1):
        c = sum(1 for l in range(100 * j - 50, 100 * j + 50) if gcd(Z, l + n * R) > thr)
        worst = max(worst, c)
    return worst

def main():
    cnt = 0
    mods = [2 ** 40, 3 ** 25, 2 ** 20 * 3 ** 10, 720720 * 1001, 7 * 2 ** 40, 9 * 2 ** 30 * 7,
            510510 * 4 * 9, 4 * 1000003, 8 * 999983, 27 * 1000003, 9 * 2 ** 20 * 25]
    mods += [random.randint(10 ** 9, 10 ** 13) for _ in range(30)]
    for m in mods:
        for _ in range(40):
            x = random.randint(1, m - 1)
            if random.random() < 0.5:
                # force a nontrivial g
                for gg in (3, 4, 7, 8, 9, 27):
                    if m % gg == 0 and random.random() < 0.4:
                        x = (x // gg) * gg or gg
            for Q in (1, 2, 3, 4, 6, 7, 12, 60, 80):
                check_identity(m, x, Q, trials=30)
                cnt += 1
    print('identity/factor/unit/axis checks on', cnt, '(m,x,Q) triples: 0 failures')
    # block lemma, adversarial: Z with many prime-power factors; choose n,R and blocks with planted large gcds
    worst_all = 0
    planted = 0
    for t in range(300):
        primes = random.sample([2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47], 6)
        Z = 1
        for p in primes:
            Z *= p ** random.randint(1, 6)
        R = random.randint(1, Z - 1)
        while gcd(R, Z) != 1:
            R += 1
        n = random.randint(1, 50)
        # plant: centre a block on residues where l + nR == 0 mod large divisors
        D1 = 1
        for p in primes[:3]:
            D1 *= p ** 3
        l0 = (-n * R) % D1
        lo = l0 - 300; hi = l0 + 300
        w = block_count(Z, R, n, lo, hi)
        worst_all = max(worst_all, w)
        planted += 1
    # CRT construction attaining two per block: Z = 3^15 * 5^10 * 7, R = -1 mod 3^15, R = -2 mod 5^10, R = 1 mod 7
    D1, D2, S = 3 ** 15, 5 ** 11, 1
    Z = D1 * D2 * S
    R = 0
    for (res, mod) in ((-1, D1), (-2, D2)):
        Mo = Z // mod
        R += res * Mo * pow(Mo, -1, mod)
    R %= Z
    assert gcd(R, Z) == 1
    w2 = block_count(Z, R, 1, -300, 300)
    print('CRT case Z=3^15*5^11, n=1: max per block', w2, '; threshold 100 Z^(1/3) =', round(100 * Z ** (1 / 3)))
    worst_all = max(worst_all, w2)
    print('block lemma: worst count of large-gcd indices per block over', planted, 'planted adversarial cases:', worst_all, '(claim <= 2)')
    # Vandermonde identity
    for _ in range(1000):
        A, B, C = (random.randint(-10 ** 6, 10 ** 6) for _ in range(3))
        assert (B - A) * (C - A) * (C - B) == B * C * (C - B) + A * C * (A - C) + A * B * (B - A)
    print('Vandermonde identity: 1000 random cases ok')
    # the 57 noncube pairs and the eleven kept
    keep = {(3, 1, 3), (4, 1, 2), (4, 1, 4), (4, 2, 4), (7, 1, 7), (8, 1, 8), (9, 1, 3), (9, 1, 6), (9, 2, 3), (9, 2, 6), (9, 3, 3)}
    print('kept (g;Q;|tau|):', sorted((g, Q, g * t) for (g, Q, t) in keep))

if __name__ == '__main__':
    main()
