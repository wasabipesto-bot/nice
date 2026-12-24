"""Round 12 design, test T10: the SHAPE of the frozen statement K5a `count_setup` (nine-dyadic section 4.1).

Exact integers, the Lean label formulas of Lumen.Address (as in hit.py). One digit per row at i (argument):
  d = 1: x = y,  y^3 = mH + 17            (q, t) = (1, 17)
  d = 8: x = 2y, 4y^3 = mH + 68, H odd    (q, t) = (4, 68)
  d = 9: x = 3y, 5*3y^3 = mH + 3          (q, t) = (5, 3)
For each, both sides (high: eps = 1, A = 1, k in [2, E-5]; low: eps = -1, A = 3, k in [-E, -1]) and several k0:
  U = Z q^2 lam,  V = Z q (2 k0 + q lam - 1)/2 + H   (the text's quadratic),  P = 2^kcnt, l = lstr, lam = lamc.
(a) collisions found WITHOUT the statement (random |j| < H0, k = k0 + q lam j, invert the cube digit to a square
    address of the window), grouped by the class of the address modulo l (for g = 1 the rounding rule (6) has two
    representations, delta and delta - 1, hence up to two classes; the text uses one): inside a class,
    U C(j,2) + V j - h y^2 (mod P) is ONE constant kappa for all collisions (a = p0 + l h).
(b) the statement's direction: random j, h := the solution of U C(j,2) + V j - h y^2 = kappa (mod P); if
    2 <= h <= 2S, compare the two digits and record w = h y^2 mod P.  The statement needs an arc of the coordinate
    w, of length at least 2R - 1, on which EVERY such solution is a match.  Measured: the longest run of
    consecutive samples (sorted by w, circularly) that are all matches, as a fraction of P.  (Near the two ends of
    the true arc the outcome depends on j, by the drift d|t| lam H0/m <= .0071 of the text.)
PASS: one constant in every class of every k0 (40 values of k0 per digit and side), and for each digit and side
some k0 and class with an all-match arc of length >= 2R/P = .12 (the text's construction promises > .29).
"""
import sys, random
from math import gcd

i = int(sys.argv[1])
m = 9 * 2 ** i
b = m + 1
E = (111 * m + 1249) // 1250
rng = random.Random(20261224)

def cuberoot2(c, n):
    y = 1
    for _ in range(8):
        y = (y - (y ** 3 - c) * pow(3 * y * y, -1, 2 ** n)) % 2 ** n
    assert (y ** 3 - c) % 2 ** n == 0
    return y

def crt(r2, n2, r3, n3):
    return (r2 + n2 * (((r3 - r2) * pow(n2, -1, n3)) % n3)) % (n2 * n3)

def cube_digit(x3, k):
    num = (x3 * (m * m * (k * (k - 1) // 2) + m * k + 1)) % (m ** 3)
    return (b * num) // (m ** 3)

def square_digit(x2, eps, a):
    num = (x2 * (eps + m * a)) % (m * m)
    return (b * num) // (m * m)

def instances():
    y = crt(cuberoot2(17, i), 2 ** i, 2, 9)
    yield 1, y, y, 1, 17
    y = crt(cuberoot2(17 + 2 ** (i - 2), i - 1), 2 ** (i - 1), 2, 9)
    yield 8, 2 * y, y, 4, 68
    y = crt(cuberoot2(pow(5, -1, 2 ** i), i), 2 ** i, 2, 3)
    yield 9, 3 * y, y, 5, 3

ok_all = True
for d, x, y, q, t in instances():
    Z = 3 * y ** 3 if d == 9 else y ** 3
    assert 0 < x < m and x ** 3 == d * Z and y % 2 == 1 and (q * Z - t) % m == 0
    H = (q * Z - t) // m
    assert gcd(H, q) == 1
    lam = 1 if d == 9 else 9
    l = {1: 9, 8: 18, 9: 1}[d]
    P = 2 ** (i - 3 if d == 8 else i)
    H0, S, R = P // 10000, 4 * P // 100, 6 * P // 100
    x2, x3 = x * x, x ** 3
    g = gcd(x2, m)
    N0 = m // g
    assert N0 == l * P
    inv = pow((x2 // g) % N0, -1, N0)
    invy2 = pow(y * y, -1, P)
    U = Z * q * q * lam
    for side in (1, -1):
        eps, A = (1, 1) if side == 1 else (-1, 3)
        klo, khi = (2, E - 5) if side == 1 else (-E, -1)
        chi, clo = divmod((x2 * eps) % (m * m), m)
        def invert(D):
            for u in (D, D - 1):
                if u < 0 or u >= m:
                    continue
                carry = 1 if m * (u + clo) + clo >= m * m else 0
                if u + carry != D or (u - chi) % g:
                    continue
                a = (((u - chi) // g) * inv) % N0
                a += ((A - a + N0 - 1) // N0) * N0
                if a <= A + E - 5 and square_digit(x2, eps, a) == D:
                    return a
            return None
        best, bestn, nk, ncls = 0.0, 0, 0, 0
        lo_in, hi_in = klo + q * lam * H0, khi - q * lam * H0
        for n0 in range(40):
            k0 = lo_in + (hi_in - lo_in) * (n0 + 1) // 41 + n0
            assert (q * (2 * k0 + q * lam - 1)) % 2 == 0
            V = Z * (q * (2 * k0 + q * lam - 1) // 2) + H
            col = {}
            for _ in range(300):
                j = rng.randrange(-H0 + 1, H0)
                a = invert(cube_digit(x3, k0 + q * lam * j))
                if a is not None:
                    col.setdefault(a % l, []).append((j, a))
            nk += bool(col)
            for r, cl in col.items():
                if len(cl) < 3:
                    continue
                ncls += 1
                p0 = A - 2 * l + ((r - (A - 2 * l)) % l)
                ks = {(U * (j * (j - 1) // 2) + V * j - ((a - p0) // l) * y * y) % P for j, a in cl}
                if len(ks) != 1:
                    print('d', d, 'side', side, 'k0#', n0, 'class', r, 'collisions', len(cl), 'constants', len(ks),
                          'FAIL (a)')
                    ok_all = False
                    continue
                kappa = ks.pop()
                rec = []
                for _ in range(3000):
                    j = rng.randrange(-H0 + 1, H0)
                    h = ((U * (j * (j - 1) // 2) + V * j - kappa) * invy2) % P
                    if 2 <= h <= 2 * S:
                        a = p0 + l * h
                        assert A <= a <= A + E - 5 and klo <= k0 + q * lam * j <= khi
                        rec.append(((h * y * y) % P,
                                    cube_digit(x3, k0 + q * lam * j) == square_digit(x2, eps, a)))
                rec.sort()
                n = len(rec)
                flags = [e for _, e in rec]
                if all(flags):
                    span, cnt = 1.0, n
                else:
                    span, cnt = 0.0, 0
                    for st in range(n):
                        if flags[st] and not flags[st - 1]:
                            en = st
                            while flags[(en + 1) % n]:
                                en += 1
                            sp = ((rec[en % n][0] - rec[st][0]) % P) / P
                            if sp > span:
                                span, cnt = sp, en - st + 1
                if span > best:
                    best, bestn = span, cnt
        print('d', d, '(q, t)', (q, t), 'side', side, ': k0 with collisions', nk, 'of 40; classes tested', ncls,
              '; longest all-match arc / P %.4f' % best, 'on', bestn, 'consecutive samples;',
              'PASS' if best >= 0.12 else 'FAIL', '(text: > .29: %s)' % ('yes' if best > 0.29 else 'no'))
        ok_all = ok_all and best >= 0.12
print('ALL PASS' if ok_all else 'SOME FAIL')
