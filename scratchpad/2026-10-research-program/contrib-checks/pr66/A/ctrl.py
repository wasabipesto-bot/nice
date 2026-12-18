#!/usr/bin/env python3
"""PR 66 referee A controls (own code, standard library only).

1. Z(k) = floor(b*F(k)/m) mod b, F(k) = X C(k,2) + Xk/m + X/m^2, checked against the cube digits computed
   independently by modular arithmetic: high digit j>=1 of (x/m)^3 = floor(b*((X b^(j-1)) mod m^3)/m^3) = Z(j-1);
   low digit j>=0 of -X/m^3 (b-adic) = floor(b*((X b^-(j+1)) mod m^3)/m^3) = Z(-j-1).
2. Class digits of the five g = 9 classes at real m = 2^e 3^f H (f >= 2, gcd(H,6) = 1), found by CRT lifting.
3. For each digit and several window starts a: the collision Z(l) = Z(l+2R) with a <= l, 20(l+2R-a) < m,
   located by my own phase search (positions l = k + 2Hi, k the residue fixed mod H), verified with the
   independent digit functions of 1.
4. Small m: brute-force count of gap-2R collisions inside whole windows of length ceil(m/20).
"""
import sys, random
from math import gcd

def v(p, n):
    c = 0
    while n % p == 0:
        n //= p; c += 1
    return c

def Zf(m, X, k):
    b = m + 1
    N = X * (m * m * k * (k - 1) + 2 * m * k + 2)   # = 2 m^2 F(k)
    return (b * N // (2 * m ** 3)) % b

def hi_digit(m, X, j):          # digit j >= 1 after the point of X/m^3
    b = m + 1; M3 = m ** 3
    return b * ((X * pow(b, j - 1, M3)) % M3) // M3

def lo_digit(m, X, j):          # digit j >= 0 of the b-adic integer -X/m^3, 0 < X < m^3
    b = m + 1; M3 = m ** 3
    ib = pow(b, -1, M3)
    return b * ((X * pow(ib, j + 1, M3)) % M3) // M3

def Zind(m, X, k):
    return hi_digit(m, X, k + 1) if k >= 0 else lo_digit(m, X, -k - 1)

def roots_pp(p, k, Q, t):
    """all y mod p^k with Q y^3 = t (mod p^k), by lifting"""
    mod = p; sols = [y for y in range(p) if (Q * y ** 3 - t) % p == 0]
    for _ in range(1, k):
        nm = mod * p
        sols = [y + s * mod for y in sols for s in range(p) if (Q * (y + s * mod) ** 3 - t) % nm == 0]
        mod = nm
        if len(sols) > 50:
            sols = sols[:50]
    return sols

def crt(rs, ms):
    x, M = 0, 1
    for r, mm in zip(rs, ms):
        # x = r mod mm
        t = ((r - x) * pow(M, -1, mm)) % mm
        x += M * t; M *= mm
    return x % M

def factor_small(n):
    f = {}; d = 2
    while d * d <= n:
        while n % d == 0:
            f[d] = f.get(d, 0) + 1; n //= d
        d += 1
    if n > 1: f[n] = f.get(n, 0) + 1
    return f

CLASSES = [(1, 27), (1, 54), (2, 27), (2, 54), (3, 27)]

def class_digits(m, maxper=2):
    """x with gcd(x^2,m)=9 and Q x^3 = 9 m A + e T. x = 3y, need Q y^3 = e T/27 (mod m/3)."""
    out = []
    M = m // 3
    fac = factor_small(M) if M < 10 ** 12 else None
    if fac is None:
        H = M; fac = {}
        for p in (2, 3):
            while H % p == 0:
                fac[p] = fac.get(p, 0) + 1; H //= p
        for p, k in factor_small(H).items():
            fac[p] = k
    for (Q, T) in CLASSES:
        if T == 27 and Q == 3:
            pass
        for e in (1, -1):
            if (Q * 27) % 81 == 0 and True:
                pass
            t = e * T // 27
            per = []
            ok = True
            for p, k in fac.items():
                r = roots_pp(p, k, Q, t)
                if not r:
                    ok = False; break
                per.append((r, p ** k))
            if not ok:
                out.append((Q, T, e, None)); continue
            cnt = 0
            rng = random.Random(1000 * Q + T + e)
            for trial in range(maxper):
                rs = [rng.choice(r) for r, _ in per]
                y = crt(rs, [mm for _, mm in per])
                x = (3 * y) % m
                X = x ** 3
                assert (Q * X - e * T) % (9 * m) == 0
                if gcd(x * x, m) != 9:
                    continue
                out.append((Q, T, e, x)); cnt += 1
    return out

def find_collision(m, H, R, X, A0, Q, T, e, a):
    """my own construction. Returns (l, i) or None."""
    b = m + 1; D = 2 * m ** 3
    # the relation in the form 2X = 9 m A + 54 e (class reduction): only (1,27) and (2,54) survive
    if (Q, T) == (1, 27):
        A = 2 * A0
    elif (Q, T) == (2, 54):
        A = A0
    else:
        return 'class-should-not-occur'
    assert 2 * X == 9 * m * A + 54 * e
    # k in [a, a+H) with 3e(2k+2R-1)+A = 0 mod H
    ks = [k for k in range(a, a + H) if (3 * e * (2 * k + 2 * R - 1) + A) % H == 0]
    assert len(ks) == 1, ks
    k = ks[0]
    def f(i):
        l = k + 2 * H * i
        return (e * b * X * (m * m * l * (l - 1) + 2 * m * l + 2)) % D
    C = 216 * m * m * H * H
    w = (f(1) - f(0)) % D
    # increments delta(i) = w + iC mod D; pick first n with delta(n) mod D in [D/32, D/32 + C)
    target = D // 32
    y0 = (target - w) % D
    n = y0 // C + (1 if y0 % C else 0)
    for i in range(max(0, n - 2), n + 40):
        fi = f(i)
        if 0 < fi and 8 * fi <= D:
            l = k + 2 * H * i
            return (l, i, n)
    return ('nohit', n)

def run_large(cases, apos):
    print("== large m: class digits and constructed collisions ==")
    for (H, e2, f3) in cases:
        m = 2 ** e2 * 3 ** f3 * H
        R = m // (9 * H)
        assert m == 9 * R * H and gcd(H, 6) == 1
        print(f"m={m} (2^{e2} 3^{f3} {H}) R={R} R>=50000H:{R >= 50000 * H} m>=1e16:{m >= 10**16}")
        digs = class_digits(m)
        for (Q, T, e, x) in digs:
            if x is None:
                print(f"  class ({Q};{T}) e={e:+d}: no solution mod m/3")
                continue
            X = x ** 3; A0 = (Q * X - e * T) // (9 * m)
            # Z formula vs independent digits at a few positions
            for kk in (0, 1, 5, -1, -2, -7, 10 ** 6, -10 ** 6, m // 7, -(m // 7)):
                assert Zf(m, X, kk) == Zind(m, X, kk), (m, x, kk)
            for a in apos(m):
                res = find_collision(m, H, R, X, A0, Q, T, e, a)
                if not isinstance(res, tuple) or len(res) != 3:
                    print(f"  class ({Q};{T}) e={e:+d} x={x} a={a}: {res}")
                    continue
                l, i, n = res
                z1, z2 = Zind(m, X, l), Zind(m, X, l + 2 * R)
                z1f, z2f = Zf(m, X, l), Zf(m, X, l + 2 * R)
                ok = (z1 == z2 == z1f == z2f) and a <= l and 20 * (l + 2 * R - a) < m and 6 * H * i <= R
                print(f"  ({Q};{T}) e={e:+d} x={x} a={a}: l-a={l - a} i={i} (n={n}) Z={z1},{z2} "
                      f"20(l+2R-a)/m={20 * (l + 2 * R - a) / m:.4f} {'OK' if ok else 'FAIL'}")

def run_small(H, e2, f3, starts):
    m = 2 ** e2 * 3 ** f3 * H; R = m // (9 * H); W = -(-m // 20)
    print(f"== small m brute force: m={m} (2^{e2} 3^{f3} {H}) R={R} R>=50000H:{R >= 50000 * H} W=ceil(m/20)={W}")
    digs = class_digits(m, maxper=1)
    for (Q, T, e, x) in digs:
        if x is None:
            print(f"  ({Q};{T}) e={e:+d}: none"); continue
        X = x ** 3
        for j in range(1, 300):
            assert Zf(m, X, j - 1) == hi_digit(m, X, j)
        for j in range(0, 300):
            assert Zf(m, X, -j - 1) == lo_digit(m, X, j)
        for a in starts(m, W):
            first = None; cnt = 0
            for l in range(a, a + W - 2 * R):
                if Zf(m, X, l) == Zf(m, X, l + 2 * R):
                    cnt += 1
                    if first is None: first = l
            print(f"  ({Q};{T}) e={e:+d} x={x} window [{a},{a + W}): gap-2R collisions={cnt} first at l-a={None if first is None else first - a}")

if __name__ == '__main__':
    which = sys.argv[1]
    if which == 'large':
        cases = [(7, 48, 2), (7, 0, 32), (7, 3, 30), (11, 1, 30), (13, 2, 29), (35, 20, 18), (49, 40, 3),
                 (10559, 30, 4), (31883, 20, 10), (31883, 1, 30), (7, 2, 31), (5, 30, 12)]
        rnd = random.Random(7)
        def apos(m):
            W = -(-m // 20)
            return [-W, -1, 0, -(m // 3), m // 2, rnd.randrange(-m, m)]
        run_large(cases, apos)
    else:
        def starts(m, W):
            return [-W, 0, 1234567]
        run_small(7, 19, 2, starts)       # 9 || m, R = 2^19
        run_small(7, 0, 14, starts)       # v2 = 0, R = 3^12
