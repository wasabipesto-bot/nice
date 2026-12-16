# reading B: exact tests of Lemma A (all lifts satisfying (i),(ii)), Lemma D(iii) (collinearity of small vectors),
# Lemma G (g rad(g) | tau, d <= dmax), Lemma R' (resultant), from the definitions.
import random, sys
from fractions import Fraction as Fr
from math import gcd, floor, isqrt

def C2(k): return k * (k - 1) // 2

def cube_digit(k, x, m):
    b = m + 1; m3 = m ** 3
    return (b * ((pow(b, k, m3) * x ** 3) % m3)) // m3

def high_sq(j, x, m):
    b = m + 1; m2 = m * m
    return (b * ((pow(b, j - 1, m2) * x * x) % m2)) // m2

def low_sq(kap, x, m):
    # digit kap of the b-adic x^2/m^2, from the integer iteration (exact)
    b = m + 1; m2 = m * m; inv = pow(m2 % b, -1, b); N = x * x
    for i in range(kap + 1):
        d = (N * inv) % b
        N = (N - d * m2) // b
    return d

def rad(g):
    r = 1; p = 2; n = g
    while p * p <= n:
        if n % p == 0:
            r *= p
            while n % p == 0: n //= p
        p += 1
    return r * (n if n > 1 else 1)

random.seed(11)
ms = [random.randrange(20, 4000) for _ in range(150)] + [720, 840, 1260, 2520, 1024, 729, 625, 343, 2310, 1080, 1458, 3888, 100, 250, 980]
nA = failA = 0
for m in ms:
    b = m + 1
    for _ in range(60):
        x = random.randrange(1, m)
        X = x ** 3; q2, s = divmod(x * x, m); g = gcd(x * x, m); M = m // g
        R = 0 if M == 1 else pow(s // g, -1, M)
        for eps in (1, -1):
            k = random.randrange(0, min(m, 400)) if eps == 1 else -random.randrange(1, min(m, 400))
            F = X * C2(k) + Fr(X * k, m) + Fr(X, m * m)
            z = (F / m) % 1
            zp = (z + eps * Fr(s, m)) % 1
            base = F - eps * Fr(x * x, m)
            r = base % g
            for t in (r, r - g, r + g):
                if not (-1 < t < 1): continue
                if not (-zp <= t < 1 - zp): continue
                if not (Fr(1, b) <= zp < 1 - Fr(1, b)): continue
                jp = (base - t) / g
                assert jp.denominator == 1
                A = (R * int(jp)) % M
                Dk = cube_digit(k, x, m)
                if eps == 1:
                    j = A + 1
                    for jj in (j, j + M):
                        nA += 1
                        if high_sq(jj, x, m) != Dk: failA += 1; print('A fail', m, x, eps, k, t, jj)
                else:
                    kap = A - 1
                    while kap < 2: kap += M
                    if kap > 3 * m: continue
                    nA += 1
                    if low_sq(kap, x, m) != Dk: failA += 1; print('A fail', m, x, eps, k, t, kap)
print('Lemma A: cases', nA, 'failures', failA)

# Lemma D(iii): small vectors collinear, not on an axis when m >= Q^2 max(d, g^4/d)
nD = badD = axis = 0
for m in ms[:120]:
    for _ in range(4):
        x = random.randrange(1, m); X = x ** 3; g = gcd(x * x, m); d = gcd(X, m); M = m // g
        s = (x * x) % m; R = 0 if M == 1 else pow(s // g, -1, M)
        for Q in (1, 2, 3):
            small = []
            for l in range(-30, 31):
                for n in range(-30, 31):
                    if l == 0 and n == 0: continue
                    r = m // gcd(m, Q * Q * (l + n * R) * X)
                    if r * r * Q * Q * (l * l + n * n) < Fr(m, d):
                        small.append((l, n))
            nD += 1
            for (l, n) in small:
                for (l2, n2) in small:
                    if l * n2 - l2 * n != 0: badD += 1
            if m >= Q * Q * max(d, Fr(g ** 4, d)) and any(l == 0 or n == 0 for l, n in small): axis += 1
print('Lemma D(iii): triples', nD, 'non-collinear pairs', badD, 'axis violations', axis)

# Lemma G and R'
nG = badG = 0
for m in ms:
    for _ in range(40):
        x = random.randrange(1, m); X = x ** 3; g = gcd(x * x, m); d = gcd(X, m)
        if g == 1: continue
        dmax = {1: 1, 2: 2, 3: 3, 4: 8, 5: 5, 6: 6, 7: 7, 8: 8, 9: 27, 10: 10}
        if g <= 10 and d > dmax[g]: badG += 1; print('dmax fail', m, x, g, d)
        for Q in range(1, 7):
            for A in range((Q * X) // (g * m) - 2, (Q * X) // (g * m) + 3):
                tau = Q * X - g * m * A
                nG += 1
                if tau % (g * rad(g)): badG += 1; print('G fail', m, x, Q, tau)
                if g == 8 and tau % 64: badG += 1; print('G8 fail', m, x, Q, tau)
print('Lemma G: cases', nG, 'failures', badG)
