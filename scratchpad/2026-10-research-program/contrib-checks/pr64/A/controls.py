"""Referee A, PR 64: controls.
(a) validation of the digit routines of common.py against the definitions (b-adic recursion, long division) at small m;
(b) shape: every class digit (gcd(x^2,m)=4, x^3 = 2mA + 8e, A odd) at every m = 0 mod 4 up to a bound, by brute force,
    against the arithmetic of PROOF.md §1.2 and §4 (R, h, P, identities, s = 4(w0 P + 1), |B - m(h/2R)^2| <= 5);
(c) exact J(x), K(x) from the [C12] definitions for class digits at real moduli, compared with m/16 and m/16 + 100 sqrt m.
Usage: python3 -I controls.py a|b|c [args]"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from math import gcd, isqrt
from common import Digit, badic_digits, real_digits


def class_digits_brute(m):
    out = []
    for x in range(2, m, 2):
        if gcd(x*x, m) != 4: continue
        X = x**3
        for e in (-1, 1):
            if (X - 8*e) % (2*m) == 0 and ((X - 8*e)//(2*m)) % 2 == 1:
                out.append((x, e))
    return out


def part_a():
    n = 0
    for m in list(range(8, 400, 4)) + [1096, 2000, 4004]:
        b = m + 1
        for x in range(1, m):
            if x % 7 and m > 400: continue
            D = Digit(m, x)
            nd = 25
            sqb = badic_digits(x*x, m*m, b, nd)
            cbl = badic_digits(-x**3, m**3, b, nd)
            sqh = real_digits(x*x, m*m, b, nd)
            cbh = real_digits(x**3, m**3, b, nd)
            for j in range(nd):
                assert D.cube(-j - 1) == cbl[j], (m, x, j)
                if j >= 1: assert D.cube(j - 1) == cbh[j-1]
                if j >= 2: assert D.sq_low(j) == sqb[j], (m, x, j)
                if j >= 1: assert D.sq_high(j) == sqh[j-1]
                n += 1
    print('part a: digit routines = definitions on', n, 'positions')


def part_b(mmax):
    cnt = 0; Rs = {}
    for m in range(8, mmax + 1, 4):
        M = m//4
        for x, e in class_digits_brute(m):
            y = x//2
            A = (x**3 - 8*e)//(2*m)
            assert y**3 == M*A + e
            num, den = y - e, M
            g_ = gcd(num, den); h, R = num//g_, den//g_
            assert R % 2 == 1 and h % 2 == 1 and 0 < h < 2*R and gcd(h, R) == 1
            P = M//R
            assert m == 4*R*P and y == h*P + e and (y*y + e*y + 1) % R == 0
            assert R*A == h*(h*h*P*P + 3*e*h*P + 3)
            assert R % 9 and all(p == 3 or p % 3 == 1 for p in range(2, R + 1) if R % p == 0 and all(p % q for q in range(2, isqrt(p) + 1)))
            if R == 3: assert P % 3 == 0
            q2, s = divmod(x*x, m)
            if P > 1:
                w0 = (h*(h*P + 2*e)) % R
                assert s == 4*(w0*P + 1) and q2 == (h*(h*P + 2*e) - w0)//R
                assert abs(Fr(q2) - m*Fr(h, 2*R)**2) <= 5
                if R > 1: assert gcd(s//4, R) == 1
            Rs[R] = Rs.get(R, 0) + 1
            cnt += 1
    print(f'part b: {cnt} class digits for 4 | m <= {mmax}, all identities hold; R histogram (first 15):',
          sorted(Rs.items())[:15])


def cube_roots_mod(c, pk, p):
    if p < 1000:                       # lift roots p^j -> p^(j+1) by trying all p lifts
        roots, q = [y for y in range(p) if (y*y*y - c) % p == 0], p
        while q < pk:
            roots = [r + t*q for r in roots for t in range(p) if ((r + t*q)**3 - c) % (q*p) == 0]
            q *= p
        return roots
    if pk <= 3_000_000:
        return [y for y in range(pk) if (y*y*y - c) % pk == 0]
    assert pk == p, 'large prime power'
    c %= p
    if p % 3 == 2:
        return [pow(c, (2*p - 1)//3, p)]
    # p = 1 mod 3 and c = +-1 mod p here
    assert c in (1, p - 1)
    g = 2
    while pow(g, (p - 1)//3, p) == 1: g += 1
    w = pow(g, (p - 1)//3, p)
    return sorted({c*1 % p, c*w % p, c*w*w % p})


def factor(n):
    f = {}; p = 2
    while p*p <= n and p < 200000:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1; n //= p
        p += 1
    if n > 1: f[n] = f.get(n, 0) + 1
    return f


def class_digits_crt(m):
    M = m//4; mod = 2*M
    out = []
    for e in (-1, 1):
        c = e + M                       # y^3 = e + M (mod 2M)  <=>  y^3 = M A + e with A odd
        sols = [(0, 1)]
        for p, k in factor(mod).items():
            pk = p**k
            rs = cube_roots_mod(c, pk, p)
            new = []
            for (a, n) in sols:
                for r in rs:
                    # CRT combine a mod n with r mod pk
                    t = ((r - a)*pow(n, -1, pk)) % pk
                    new.append((a + n*t, n*pk))
            sols = new
        for (y, n) in sols:
            assert n == mod
            x = 2*y
            if 0 < x < m and gcd(x*x, m) == 4:
                X = x**3
                assert (X - 8*e) % (2*m) == 0 and ((X - 8*e)//(2*m)) % 2 == 1
                out.append((x, e))
    return out


def J_end(m, x):
    b = m + 1; L = -(-b//5)
    seen = bytearray(m + 1)
    rs, rc = x*x, -x**3
    m2, m3 = m*m, m**3
    for v in range(1, L):
        ds = rs % b; rs = (rs - ds*m2)//b
        dc = (-rc) % b; rc = (rc - dc*m3)//b      # inverse of m^3 mod b is -1
        if seen[ds] or seen[dc] or ds == dc:
            return v - 1
        seen[ds] = 1; seen[dc] = 1
    return L - 1


def K_end(m, x):
    b = m + 1; L = -(-b//5)
    m2, m3 = m*m, m**3
    state = {'s': x*x, 'c': x**3}
    def nxt(key, Q):
        r = state[key]*b
        state[key] = r % Q
        return r//Q
    z2 = 0
    while x*x*b**(z2 + 1) < m2: z2 += 1
    z3 = 0
    while x**3*b**(z3 + 1) < m3: z3 += 1
    seen = bytearray(m + 1)
    hit = False
    for j in range(1, 5):
        d = nxt('s', m2)
        if j > z2:
            hit |= bool(seen[d]); seen[d] = 1
    for j in range(1, 4):
        d = nxt('c', m3)
        if j > z3:
            hit |= bool(seen[d]); seen[d] = 1
    if hit: return 7, z2, z3
    u = 7
    while u + 1 <= L - 1:
        a1 = nxt('s', m2); a2 = nxt('c', m3)     # square digit u-2, cube digit u-3 (both > z2, z3 here)
        use1, use2 = (u - 2) > z2, (u - 3) > z3
        if (use1 and seen[a1]) or (use2 and seen[a2]) or (use1 and use2 and a1 == a2):
            return u, z2, z3
        if use1: seen[a1] = 1
        if use2: seen[a2] = 1
        u += 1
    return L - 1, z2, z3


def part_c(ms):
    for m in ms:
        assert m % 4 == 0
        digs = class_digits_crt(m)
        if m <= 200000:
            assert sorted(digs) == sorted(class_digits_brute(m)), m
        for x, e in digs:
            J = J_end(m, x)
            K, z2, z3 = K_end(m, x)
            bar = m/16 + 100*m**0.5
            print(f'm={m} fac={factor(m)} x={x} e={e:+d} J={J} K={K} m/16={m/16:.1f} '
                  f'J/m={J/m:.5f} K/m={K/m:.5f} maxEnd-m/16={max(J,K)-m/16:.1f} (in sqrt m: {(max(J,K)-m/16)/m**0.5:.3f}) '
                  f'below m/16+100sqrt(m): {max(J,K) < bar} z2={z2} z3={z3}', flush=True)


if __name__ == '__main__':
    what = sys.argv[1]
    if what == 'a': part_a()
    elif what == 'b': part_b(int(sys.argv[2]))
    else: part_c([int(t) for t in sys.argv[2:]])
