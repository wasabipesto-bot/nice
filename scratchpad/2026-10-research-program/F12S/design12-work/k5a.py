"""Round 12 design, test T10: the SHAPE of the frozen statement K5a `count_setup` (nine-dyadic section 4.1).

Exact integers, the Lean label formulas of Lumen.Address (as in hit.py). One digit per row at i (argument):
  d = 1: x = y,  y^3 = mH + 17            (q, t) = (1, 17)
  d = 8: x = 2y, 4y^3 = mH + 68, H odd    (q, t) = (4, 68)
  d = 9: x = 3y, 5*3y^3 = mH + 3          (q, t) = (5, 3)
For each, both sides (high: eps = 1, A = 1, k in [2, E-5]; low: eps = -1, A = 3, k in [-E, -1]) and several k0:
  U = Z q^2 lam,  V = Z q (2 k0 + q lam - 1)/2 + H   (the text's quadratic),  P = 2^kcnt, l = lstr, lam = lamc.
(a) collisions found WITHOUT the statement (random |j| < H0, k = k0 + q lam j, invert the cube digit to a square
    address of the window): all addresses lie in one class p0 mod l, and U C(j,2) + V j - h y^2 (mod P) is one
    constant kappa for all of them (a = p0 + l h).
(b) the statement's direction: random j, h := the solution of U C(j,2) + V j - h y^2 = kappa (mod P); if
    2 <= h <= 2S, compare the two digits and record w = h y^2 mod P.  The statement says: equality holds exactly
    on an arc of the coordinate, of length at least 2R - 1 for a good k0.  Checked: sorted by w, the samples form
    at most two runs (equal / not equal) around the circle; reported: the span of the equal run over P.
PASS: (a) and the two-run pattern for every k0, and for each digit and side some k0 with span >= 2R/P = .12.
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
        best = 0.0
        lo_in, hi_in = klo + q * lam * H0, khi - q * lam * H0
        for n0 in range(8):
            k0 = lo_in + (hi_in - lo_in) * (n0 + 1) // 9 + n0
            assert (q * (2 * k0 + q * lam - 1)) % 2 == 0
            V = Z * (q * (2 * k0 + q * lam - 1) // 2) + H
            col = []
            for _ in range(600):
                j = rng.randrange(-H0 + 1, H0)
                a = invert(cube_digit(x3, k0 + q * lam * j))
                if a is not None:
                    col.append((j, a))
            classes = {a % l for _, a in col}
            if len(col) < 3 or len(classes) != 1:
                print('d', d, 'side', side, 'k0#', n0, 'collisions', len(col), 'classes mod l', len(classes),
                      'FAIL (a)' if len(classes) > 1 else 'too few collisions')
                ok_all = ok_all and len(classes) <= 1
                continue
            r = classes.pop()
            p0 = A - 2 * l + ((r - (A - 2 * l)) % l)
            ks = {(U * (j * (j - 1) // 2) + V * j - ((a - p0) // l) * y * y) % P for j, a in col}
            if len(ks) != 1:
                print('d', d, 'side', side, 'k0#', n0, 'collisions', len(col), 'constants', len(ks), 'FAIL (a)')
                ok_all = False
                continue
            kappa = ks.pop()
            rec = []
            for _ in range(6000):
                j = rng.randrange(-H0 + 1, H0)
                h = ((U * (j * (j - 1) // 2) + V * j - kappa) * invy2) % P
                if 2 <= h <= 2 * S:
                    a = p0 + l * h
                    assert A <= a <= A + E - 5 and klo <= k0 + q * lam * j <= khi
                    rec.append(((h * y * y) % P, cube_digit(x3, k0 + q * lam * j) == square_digit(x2, eps, a)))
            rec.sort()
            flags = [e for _, e in rec]
            trans = sum(flags[n] != flags[n - 1] for n in range(len(flags)))
            neq = sum(flags)
            span = 0.0
            if neq == len(flags):
                span = 1.0
            elif neq:
                # the equal run, circularly: from the first equal after an unequal to the last equal
                n = len(rec)
                st = next(n1 for n1 in range(n) if flags[n1] and not flags[n1 - 1])
                en = st
                while flags[(en + 1) % n]:
                    en += 1
                span = ((rec[en % n][0] - rec[st][0]) % P) / P
            good = trans <= 2
            ok_all = ok_all and good
            best = max(best, span)
            print('d', d, 'side', side, 'k0#', n0, 'collisions', len(col), 'one class, one constant;',
                  'samples', len(rec), 'equal', neq, 'runs', trans, 'span/P %.4f' % span, 'ok' if good else 'FAIL (b)')
        print('d', d, 'side', side, 'best span/P %.4f' % best, 'needs .12:', 'PASS' if best >= 0.12 else 'FAIL')
        ok_all = ok_all and best >= 0.12
print('ALL PASS' if ok_all else 'SOME FAIL')
