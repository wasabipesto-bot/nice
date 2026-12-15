# The block-formula family (contributed recipe, NOTES of contrib/lumen/c6-witnesses, re-implemented from the text only):
# parameters (k, m, s, V, v, u, g, a, c) -> certificate row (f, A, B, Delta, M, C). recover() inverts a row.
import math


def iroot(x, e):
    lo, hi = 0, 1
    while hi ** e <= x:
        hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** e <= x:
            lo = mid
        else:
            hi = mid
    return lo


def Rf(x, p):
    """least nonnegative R with 3R = x (mod p); for 3 | p, x must be = 0 (mod 3)."""
    d = math.gcd(3, p)
    x %= p
    if d == 1:
        return x * pow(3, -1, p) % p
    assert x % 3 == 0, "incompatible input"
    return x // 3            # 3R = x (mod p) with 0 <= R < p/3 (least solution)


def fhead(k):
    b = 1 << k
    jj = {1: 1, 2: 3, 3: 2}[k % 4]
    return iroot(b ** jj, 5)


def row(k, m, s, V, v, u, g, a, c):
    b = 1 << k; p = b - 1; d = math.gcd(3, p)
    J = (m % 3) if k % 2 else (u % 3)
    assert (J * p - m) % 3 == 0, "J"
    Ds = (J * p - m) // 3
    beta = m * (m - 1) // 2
    v2 = v - V
    h = Rf(v, p); z = Rf(-v2 - m, p)
    K0 = (3 * h - v) // p; K2 = (3 * z + v2 + m) // p
    assert (3 * h - v) % p == 0 and (3 * z + v2 + m) % p == 0
    A = h + p * Rf(a - K0 - 3 * h * h, p)
    B = Ds + p * Rf(u - m * v - beta - J - 6 * h * Ds, p)
    M = p * p // d
    Dl = p * ((-Ds * Ds) % (p // d))
    C = z + p * Rf(-(s - 1) * (u - g) - K2 - m * v2 - beta - c + 3 * z * z, p)
    return dict(k=k, m=m, s=s, f=fhead(k), A=A, B=B, Dl=Dl, M=M, C=C)


def recover(k, m, s, f, A, B, Dl, M, C):
    b = 1 << k; p = b - 1; d = math.gcd(3, p)
    L = (b + 3) // 5
    h = A % p; Ds = B % p; z = C % p
    J = (3 * Ds + m) // p
    v = (3 * h) % p
    v2 = (-3 * z - m) % p
    V = v - v2
    F = s * m + V
    beta = m * (m - 1) // 2
    out = []
    for g in (-3, 0, 3):
        num = m * F - 3 * g
        if num % p == 0:
            q = num // p          # (m - t)/5
            t = m - 5 * q
            out.append((g, t))
    K0 = (3 * h - v) // p; K2 = (3 * z + v2 + m) // p
    uu = (3 * (B // p) + m * v + beta + J + 6 * h * Ds) % (p // d)
    u = uu if uu < p // (2 * d) else uu - p // d
    a = (3 * (A // p) + K0 + 3 * h * h) % p
    res = []
    for g, t in out:
        c = (-3 * (C // p) - (s - 1) * (u - g) - K2 - m * v2 - beta + 3 * z * z) % p
        res.append(dict(g=g, t=t, V=V, v=v, u=u, a=a, c=c, J=J, F=F, s_nearest=round(F / m), cap=(L - 3) // m))
    return res


if __name__ == '__main__':
    import sys, os
    R = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..'))
    for line in open(os.path.join(R, 'contrib-checks', 'pr6', 'rows.txt')):
        k, m, s, f, A, B, Dl, M, C, Dc = map(int, line.split())
        p = (1 << k) - 1
        for r in recover(k, m, s, f, A, B, Dl, M, C):
            back = row(k, m, s, r['V'], r['v'], r['u'], r['g'], r['a'], r['c'])
            same = all(back[x] == y for x, y in (('f', f), ('A', A), ('B', B), ('Dl', Dl), ('M', M), ('C', C)))
            print(k, m, s, {x: r[x] for x in ('g', 't', 'V', 'v', 'u', 'J', 's_nearest', 'cap')},
                  'a/p=%.5f c/p=%.5f v/p=%.5f' % (r['a'] / p, r['c'] / p, r['v'] / p), 'roundtrip:', same,
                  'slopes', (r['u'], r['g'] - 2 * r['u'], r['u'] - r['g']))
