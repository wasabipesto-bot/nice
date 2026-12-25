"""Auditor's own instance test of K5a `count_setup41` (round 15, TD 6.1), at the exponents given as arguments.

For EVERY pair of NonCube41 d (d = 1: (1, 5) ... (1, 29); d = 8: (4, 20), (4, 28); d = 3: (1, 3), (3, 3)), BOTH
signs of t, and BOTH sides: the digit x of the row with q Z = m H + t (gcd(H, q) = 1), the window of
Lumen.Address.high / low at the length E0c d m (E' for d = 3), the strides lam = lamc41 d, l = lstr41 d,
P = 2^kcnt d i, H0 = P // 10000, S = 4P // 100, R = 4P // 1000, the step w y^2 (w = wrow d),
U = Z q^2 lam, V = Z q (2 k0 + q lam - 1)/2 + H (the statement's parity clause is checked for these U, V).
For k0 spread over the cube window inset by q lam H0:
 (a) collisions: random |j| < H0, cube label at k = k0 + q lam j, every square address a of the window with the
     same label; per class a mod l the value U C(j,2) + V j - h w y^2 mod P, h = (a - p0)/l, must be ONE constant;
 (b) with that constant: random j, h solved from the congruence; kept if |h - (S+1)| < S; labels compared;
     longest circular run of consecutive all-match samples sorted by the coordinate h w y^2 mod P, in units of P.
PASS for a case: some k0 and class with (a) one constant and (b) an all-match run >= 2R/P (= .008, what the
statement needs for z0), and NO class anywhere with two constants.
Labels: Lean's `lab` form (cube_eq, square_eq of Lumen.Address): exact integers; cross-checked against the
definitions with Fractions on the first samples.
"""
import sys, random
from fractions import Fraction as Fr
from math import gcd

def oddcuberoot(c, n):
    """the unique odd y mod 2^n with y^3 = c (c odd)"""
    y = 1
    for k in range(1, n + 1):          # lift bit by bit: y^3 = c mod 2^k
        if (y ** 3 - c) % (2 ** k):
            y += 2 ** (k - 1)
    assert (y ** 3 - c) % 2 ** n == 0 and y % 2 == 1
    return y % 2 ** n

def run(i, nk0, nsamp, seed):
    rng = random.Random(seed)
    m = 3 * 2 ** i; b = m + 1
    E = (84 * m + 999) // 1000; Ep = (116 * m + 999) // 1000
    m2, m3 = m * m, m ** 3
    def cub(x3, k):
        return (b * ((x3 * (m2 * (k * (k - 1) // 2) + m * k + 1)) % m3)) // m3
    def sqr(x2, eps, a):
        return (b * ((x2 * (eps + m * a)) % m2)) // m2
    def fr_digit(u):
        v = (m + 1) * (u - (u.numerator // u.denominator)); return v.numerator // v.denominator
    cases = []
    for t in (5, 7, 11, 13, 17, 19, 23, 25, 29):
        for sg in (1, -1):
            tt = sg * t
            # y^3 = tt mod 2^i, y = tt mod 3 (cubing is the identity mod 3), y in [0, m)
            r2 = oddcuberoot(tt % 2 ** i, i)
            y = next(v for v in range(r2, m, 2 ** i) if (v - tt) % 3 == 0)
            cases.append((1, y, y, 1, tt))
    for t4 in (5, 7):
        for sg in (1, -1):
            tt = 4 * sg * t4
            c = (sg * t4 + 2 ** (i - 2)) % 2 ** (i - 1)
            r2 = oddcuberoot(c, i - 1)
            y = next(v for v in range(r2, 3 * 2 ** (i - 1), 2 ** (i - 1)) if (v - sg * t4) % 3 == 0)
            cases.append((8, 2 * y, y, 4, tt))
    for (q, inv) in ((1, 3), (3, 9)):
        for sg in (1, -1):
            c = (sg * pow(inv, -1, 2 ** i)) % 2 ** i
            y = oddcuberoot(c, i)
            cases.append((3, 3 * y, y, q, 3 * sg))
    allok = True; lines = []
    import os
    only = os.environ.get('K5A_ONLY_D')
    for d, x, y, q, t in cases:
        if only and d != int(only): continue
        Z = 9 * y ** 3 if d == 3 else y ** 3
        assert x ** 3 == d * Z and 0 < x < m and (q * Z - t) % m == 0
        H = (q * Z - t) // m
        assert gcd(H, q) == 1, (d, q, t)
        if d != 3: assert x % 3 != 0
        E0 = Ep if d == 3 else E
        w = 3 if d == 3 else 1
        lam = 1 if d == 3 else 3
        l = {1: 3, 8: 6, 3: 1}[d]
        P = 2 ** (i - 3 if d == 8 else i)
        H0, S, R = P // 10000, 4 * P // 100, 4 * P // 1000
        x2, x3 = x * x, x ** 3
        g = gcd(x2, m); N0 = m // g
        assert g == {1: 1, 8: 4, 3: 3}[d] and N0 == l * P
        assert (x2 // g - w * y * y) % N0 == 0          # s/g = w y^2 (mod N0)
        ix = pow((x2 // g) % N0, -1, N0)
        iw = pow(w * y * y, -1, P)
        U = Z * q * q * lam
        par = (U % 2 == 1)
        for side in (1, -1):
            eps, A = (1, 1) if side == 1 else (-1, 3)
            klo, khi = (2, E0 - 5) if side == 1 else (-E0, -1)
            chi, clo = divmod((x2 * eps) % m2, m)
            def addrs(D):
                outl = []
                for u in (D, D - 1):
                    if not (0 <= u < m): continue
                    if (b * (m * u + clo)) // m2 != D: continue
                    if (u - chi) % g: continue
                    a = (((u - chi) // g) * ix) % N0
                    a += ((A - a + N0 - 1) // N0) * N0
                    while a <= A + E0 - 5:
                        assert sqr(x2, eps, a) == D
                        outl.append(a); a += N0
                return outl
            lin, hin = klo + q * lam * H0, khi - q * lam * H0
            best = 0.0; twoconst = 0; ncls = 0; nk = 0
            for n0 in range(nk0):
                k0 = lin + (hin - lin) * (2 * n0 + 1) // (2 * nk0) + rng.randrange(0, 1000)
                assert lin <= k0 <= hin
                V = Z * (q * (2 * k0 + q * lam - 1) // 2) + H
                if d == 8:
                    v2 = (U & -U).bit_length() - 1
                    par_ok = (V % 2 == 1) and 2 <= v2 <= 10
                else:
                    par_ok = par
                assert par_ok, ('parity', d, q, t)
                col = {}
                for _ in range(400):
                    j = rng.randrange(-H0 + 1, H0)
                    for a in addrs(cub(x3, k0 + q * lam * j)):
                        col.setdefault(a % l, []).append((j, a))
                nk += bool(col)
                for r, cl in col.items():
                    if len(cl) < 3: continue
                    p0 = A - 2 * l + ((r - (A - 2 * l)) % l)
                    ks = {(U * (j * (j - 1) // 2) + V * j - ((a - p0) // l) * w * y * y) % P for j, a in cl}
                    ncls += 1
                    if len(ks) != 1:
                        twoconst += 1; continue
                    kap = ks.pop(); rec = []
                    for s_ in range(nsamp):
                        j = rng.randrange(-H0 + 1, H0)
                        h = ((U * (j * (j - 1) // 2) + V * j - kap) * iw) % P
                        if abs(h - (S + 1)) < S:
                            a = p0 + l * h; k = k0 + q * lam * j
                            assert A <= a <= A + E0 - 5 and klo <= k <= khi
                            c1, c2 = cub(x3, k), sqr(x2, eps, a)
                            if s_ < 3:   # cross-check against the definitions (Fractions)
                                ph = Fr(x3) * Fr(k * (k - 1), 2) + Fr(x3 * k, m) + Fr(x3, m * m)
                                assert fr_digit(ph / m) == c1
                                assert fr_digit(Fr(x2) * (eps + m * a) / m2) == c2
                            rec.append(((h * w * y * y) % P, c1 == c2))
                    rec.sort(); n = len(rec); fl = [e for _, e in rec]
                    if n == 0: continue
                    if all(fl): span = 1.0
                    else:
                        span = 0.0
                        for st in range(n):
                            if fl[st] and not fl[st - 1]:
                                en = st
                                while fl[(en + 1) % n]: en += 1
                                span = max(span, ((rec[en % n][0] - rec[st][0]) % P) / P)
                    best = max(best, span)
            ok = best >= 2 * R / P and twoconst == 0
            allok &= ok
            st = 'PASS' if ok else ('NO-DATA' if ncls == 0 and twoconst == 0 else 'FAIL')
            lines.append('i=%d d=%d q=%d t=%+d side=%+d: k0 with collisions %d/%d, classes %d, two-constant classes %d,'
                         ' best all-match run %.4f (need %.4f) %s' % (i, d, q, t, side, nk, nk0, ncls, twoconst, best,
                                                                       2 * R / P, st))
    return allok, lines

if __name__ == '__main__':
    nk0 = int(sys.argv[1]); nsamp = int(sys.argv[2])
    tot = True
    for i in map(int, sys.argv[3:]):
        ok, lines = run(i, nk0, nsamp, 1000 + i)
        print('\n'.join(lines), flush=True)
        print('EXPONENT %d: %s' % (i, 'ALL PASS' if ok else 'SOME FAIL'), flush=True)
        tot &= ok
    print('TOTAL', 'ALL PASS' if tot else 'SOME FAIL')
