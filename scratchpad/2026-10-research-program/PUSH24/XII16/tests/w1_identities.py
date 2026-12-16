#!/usr/bin/env python3
"""XII-16 test W1: Lemma 1 (pair identity) and Lemma 3 (left ends), in exact rational arithmetic, at walls of both
types, for random m (prime, composite, smooth, 5 | m), random digits, ANY representative tau of q x^3 mod m, random
divisors D and random admissible (j1, j2).  Also the parity claims on H.
usage: w1_identities.py NCASES SEED"""
import sys, random, math
from fractions import Fraction as Fr
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from wl import divisors, walls, is_wall, Z

ncases, seed = int(sys.argv[1]), int(sys.argv[2])
random.seed(seed)


def F(m, X, k):
    return X * (k * (k - 1) // 2) + Fr(X * k, m) + Fr(X, m * m)


def frac(y):
    return y - (y.numerator // y.denominator)


moduli = [720, 840, 1260, 2520, 5040, 2 ** 10, 3 ** 6, 5 ** 4, 7 ** 4, 2310, 30030, 4 * 1009, 9 * 1013, 8 * 997,
          3 * 2003, 7 * 1009, 49 * 101, 12 * 1009, 36 * 1009, 5 * 1013, 10 * 1009, 6 * 1013, 2 * 1019, 101 * 103,
          4 * 101 * 103, 9 * 97 * 101, 31 * 31 * 4, 3 * 37 * 37, 2 ** 7 * 3 ** 4, 2 ** 5 * 3 ** 3 * 11, 1009, 10007]
st = {'L1': 0, 'L3': 0, 'Hpar': 0, 'digit': 0}
bad = 0
done = 0
while done < ncases:
    m = random.choice(moduli) if random.random() < 0.7 else random.randrange(30, 200000)
    b = m + 1
    x = random.randrange(1, m)
    X = x ** 3
    q = random.randrange(1, 9)
    t = (q * X) % m + m * random.randrange(-2, 3)
    if t == 0:
        continue
    z = (q * X - t) // m
    assert q * X == m * z + t
    D = random.choice(divisors(m))
    N = m // D
    typ = random.choice('IH')
    W = walls(m, q, t, z, D, typ)
    if W is None:
        continue
    s = W[0] + W[1] * random.randrange(-50, 50)
    assert is_wall(m, q, t, z, D, s)
    if typ == 'I':
        j1 = 2 * random.randrange(1, 6)
        j2 = j1 + 2 * random.randrange(1, 6)
    else:
        j1 = 2 * random.randrange(0, 5) + 1
        j2 = j1 + 2 * random.randrange(1, 6)
    qD = q * D
    # Lemma 1
    for j in (j1, j2):
        km, kp = (s - j * qD) // 2, (s + j * qD) // 2
        d = F(m, X, kp) - F(m, X, km) - Fr(j * D * t, m)
        if d.denominator != 1 or d.numerator % m:
            bad += 1
        st['L1'] += 1
        # the digit consequence: phi(k+) = phi(k-) + j D t / m^2 (mod 1)
        if frac(frac(F(m, X, kp) / m) - frac(F(m, X, km) / m) - Fr(j * D * t, m * m)) != 0:
            bad += 1
        # Z from the exact fraction equals the integer formula of wl.Z
        if (b * frac(F(m, X, km) / m)).__floor__() != Z(b, X, km):
            bad += 1
        st['digit'] += 1
    # Lemma 3
    n = (j2 - j1) // 2
    p = (j1 + j2) // 2
    k1, k2 = (s - j1 * qD) // 2, (s - j2 * qD) // 2
    u1 = b * frac(F(m, X, k1) / m)
    u2 = b * frac(F(m, X, k2) / m)
    E = t * (s - 1) + 2 * z
    assert E % N == 0
    tt = E // N
    w = s - 1 - p * qD
    H = b * n * (z * D * w + tt) - n * p * t * q * D * D
    Om = Fr(n * p * t * q * D, 2 * N)
    rhs = Fr(H, 2) - Om + Fr(n * D * t * b, m * m)
    if (u1 - u2 - rhs).denominator != 1:
        bad += 1
    st['L3'] += 1
    # parity of H
    if typ == 'I' and n % 2 == 0 and H % 2:
        bad += 1
    if typ == 'H' and p % 2 == 0 and H % 2:
        bad += 1
    if typ == 'H' and tt % 2:
        bad += 1
    st['Hpar'] += 1
    done += 1
print("W1 cases", st, "failures", bad)
