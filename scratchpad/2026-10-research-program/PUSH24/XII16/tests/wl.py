#!/usr/bin/env python3
"""XII-16 library: exact cube digits, walls of both kinds, the two-pair criterion (PROOF.md Proposition 4), the
collision rules of Corollary 5 / Proposition 6, and the end bound of Proposition 7 (Law B').

Notation of PROOF.md: m = b - 1, X = x^3, a relation is (q, t, z) with q X = m z + t (t = tau, z = zeta), D | m,
N = m / D, E(s) = t (s - 1) + 2 z.
  wall of type I: s even and N | E(s)          (centre c = s/2 an integer)
  wall of type H: q D odd, s odd, 2N | E(s)    (centre s/2 half-integral)
  pair j at s: positions (s - j q D)/2 and (s + j q D)/2   (j even for type I, odd for type H)
Z(k) is the cube digit at position k (written D(k) in XII-14 and XII-15)."""
import math
from fractions import Fraction as Fr


def Z(b, X, k):
    m = b - 1
    m3 = m ** 3
    return b * (X * ((k * (k - 1) // 2) * m * m + k * m + 1) % m3) // m3


def factor(n):
    f = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1
            n //= p
        p += 1 if p == 2 else 2
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f


_dv = {}


def divisors(n):
    if n in _dv:
        return _dv[n]
    ds = [1]
    for p, e in factor(n).items():
        ds = [d * p ** k for d in ds for k in range(e + 1)]
    _dv[n] = sorted(ds)
    return _dv[n]


def centred(a, n):
    r = a % n
    return r - n if 2 * r > n else r


def dist1(y):
    f = y - (y.numerator // y.denominator)
    return min(f, 1 - f)


def eps_of(m, t, D):
    return Fr(D * abs(t) * (m + 1), m * m)


def pair_rule(m, q, t, D, typ, j1, j2):
    """Proposition 4: True if a collision in pair j1 or pair j2 is guaranteed at EVERY wall of this type."""
    N = m // D
    eps = eps_of(m, t, D)
    if j2 * eps >= 1:
        return False
    n = (j2 - j1) // 2
    p = (j1 + j2) // 2
    Om = Fr(n * p * t * q * D, 2 * N)
    if typ == 'I':
        assert j1 % 2 == 0 and j2 % 2 == 0 and 0 < j1 < j2
        heven = (n % 2 == 0)
    else:
        assert (q * D) % 2 == 1 and j1 % 2 == 1 and j2 % 2 == 1 and 0 < j1 < j2
        heven = (p % 2 == 0)
    if heven:
        return dist1(Om) >= p * eps
    return dist1(2 * Om) >= 2 * p * eps


def walls(m, q, t, z, D, typ):
    """the set of walls s as (s0, step) (s = s0 mod step), or None if there is none."""
    N = m // D
    if typ == 'I':
        # s = 2c, 2 t c = t - 2 z (mod N)
        g = math.gcd(2 * t, N)
        if (t - 2 * z) % g:
            return None
        st = N // g
        c0 = ((t - 2 * z) // g * pow((2 * t // g) % st, -1, st)) % st if st > 1 else 0
        return (2 * c0, 2 * st)
    if (q * D) % 2 == 0:
        return None
    # s = 2e + 1, t e + z = 0 (mod N)
    g = math.gcd(t, N)
    if z % g:
        return None
    st = N // g
    e0 = ((-z) // g * pow((t // g) % st, -1, st)) % st if st > 1 else 0
    return (2 * e0 + 1, 2 * st)


def is_wall(m, q, t, z, D, s):
    N = m // D
    E = t * (s - 1) + 2 * z
    if s % 2 == 0:
        return E % N == 0
    return (q * D) % 2 == 1 and E % (2 * N) == 0


def pair_collides(b, X, q, D, s, j):
    return Z(b, X, (s - j * q * D) // 2) == Z(b, X, (s + j * q * D) // 2)


def rule_I(m, q, t, D, rmax=None):
    """Proposition 6 for type I walls of (q, t, D).  Returns (kind, lam) or None:
       ('pairs', r): pairs (2r, 6r) collide at every wall, span lam = 6 r q D;
       ('trans', 0): N | 4 t q D, two of Z(c - qD), Z(c + qD), Z(c + 3qD) are equal (span 4qD about c + qD)."""
    N = m // D
    b = m + 1
    eps = eps_of(m, t, D)
    w = centred(4 * t * q * D, N)
    if w == 0:
        return ('trans', 0) if 4 * eps < 1 else None
    a = Fr(4 * abs(t) * b, m)          # exception threshold: |w| < a
    r = 1 if abs(w) >= a else (a / abs(w)).__floor__() + 1
    if rmax is not None and r > rmax:
        return None
    if 2 * r * r * abs(w) > N or 6 * r * eps >= 1:
        return None
    assert pair_rule(m, q, t, D, 'I', 2 * r, 6 * r)
    return ('pairs', r)


def rule_H(m, q, t, D, rmax=None):
    """type H analogue: pairs (r, 3r), r odd; w = t q D mod N; ('trans') if N | t q D."""
    if (q * D) % 2 == 0:
        return None
    N = m // D
    b = m + 1
    eps = eps_of(m, t, D)
    w = centred(t * q * D, N)
    if w == 0:
        return ('trans', 0) if 2 * eps < 1 else None
    a = Fr(2 * abs(t) * b, m)
    r = 1 if abs(w) >= a else (a / abs(w)).__floor__() + 1
    if r % 2 == 0:
        r += 1
    if rmax is not None and r > rmax:
        return None
    if 2 * r * r * abs(w) > N or 3 * r * eps >= 1:
        return None
    assert pair_rule(m, q, t, D, 'H', r, 3 * r)
    return ('pairs', r)


def maxgap(progs):
    """largest gap between consecutive elements of a union of progressions (s0, step)."""
    P = 1
    for _, st in progs:
        P = P * st // math.gcd(P, st)
    pts = set()
    for s0, st in progs:
        if P // st > 4096:
            return None
        for i in range(P // st):
            pts.add((s0 + i * st) % P)
    pts = sorted(pts)
    return max([pts[i + 1] - pts[i] for i in range(len(pts) - 1)] + [pts[0] + P - pts[-1]])


def wall_bound(m, q, t, z, D, rmax=None):
    """Proposition 7 for the relation (q, t, z) and the divisor D: the best of (type I alone, type H alone, both).
    Returns (bound on the number of consecutive positions with distinct cube digits, description) or None."""
    best = None
    rI = rule_I(m, q, t, D, rmax)
    rH = rule_H(m, q, t, D, rmax)
    WI = walls(m, q, t, z, D, 'I') if rI else None
    WH = walls(m, q, t, z, D, 'H') if rH else None
    qD = q * D
    cand = []
    if WI:
        lam = 4 * qD if rI[0] == 'trans' else 6 * rI[1] * qD
        sh = 2 * qD if rI[0] == 'trans' else 0
        cand.append(('I', [((WI[0] + sh) % WI[1], WI[1])], lam))
    if WH:
        lam = 2 * qD if rH[0] == 'trans' else 3 * rH[1] * qD
        sh = qD if rH[0] == 'trans' else 0
        cand.append(('H', [((WH[0] + sh) % WH[1], WH[1])], lam))
    if len(cand) == 2:
        cand.append(('IH', cand[0][1] + cand[1][1], max(cand[0][2], cand[1][2])))
    for name, pr, lam in cand:
        G = maxgap(pr)
        if G is None:
            continue
        bd = Fr(G, 2) + lam
        if best is None or bd < best[0]:
            best = (bd, (name, q, D, G, lam))
    return best


def law_Bp(m, x, Q, rs=(1,), rmax=None, divs=None):
    """Law B' for the digit x with the primitive relation Q x^3 = m z + t (t the centred residue): minimum of
    wall_bound over the multiples (rQ, rt, rz), r in rs, and the divisors D < m of m."""
    X = x ** 3
    t = centred(Q * X, m)
    if t == 0:
        return None
    z = (Q * X - t) // m
    best = None
    for r in rs:
        for D in (divs or divisors(m)):
            if D == m:
                continue
            wb = wall_bound(m, r * Q, r * t, r * z, D, rmax)
            if wb and (best is None or wb[0] < best[0]):
                best = wb
    return best


def find_class(m, x, Qmax=13):
    """(g, Q, t, A) minimising 2Q + |t|/g with Q x^3 = g m A + t, gcd(Q, A) = 1, t != 0 (g = gcd(x^2, m))."""
    g = math.gcd(x * x, m)
    X = x ** 3
    best = None
    for Q in range(1, Qmax + 1):
        t = centred(Q * X, g * m)
        if t == 0:
            continue
        A = (Q * X - t) // (g * m)
        if math.gcd(Q, A) != 1:
            continue
        key = 2 * Q + Fr(abs(t), g)
        if best is None or key < best[0]:
            best = (key, (g, Q, t, A))
    return best[1] if best else None


# exact ends, straight from [C12] (big integers), for small bases
def ends(b, x):
    m = b - 1
    L = -(-b // 5)
    n = L + 2
    bn = b ** n
    inv2 = sum((j + 1) * b ** j for j in range(n)) % bn
    ninv3 = sum((j + 1) * (j + 2) // 2 * b ** j for j in range(n)) % bn
    v2 = x * x * inv2 % bn
    v3 = x ** 3 * ninv3 % bn
    ls, lc = [], []
    for _ in range(n):
        ls.append(v2 % b); v2 //= b
        lc.append(v3 % b); v3 //= b
    J = 0
    seen = set()
    for v in range(1, L):
        s, c = ls[v - 1], lc[v - 1]
        if s == c or s in seen or c in seen:
            break
        seen.add(s); seen.add(c)
        J = v
    hs, hc = [None], [None]
    r2, r3 = x * x, x ** 3
    m2, m3 = m * m, m ** 3
    for j in range(1, L + 2):
        r2 *= b; hs.append(r2 // m2); r2 %= m2
        r3 *= b; hc.append(r3 // m3); r3 %= m3
    z2 = 0
    while hs[z2 + 1] == 0:
        z2 += 1
    z3 = 0
    while hc[z3 + 1] == 0:
        z3 += 1
    if L - 1 < 8:
        return J, L - 1

    def ok(u):
        vals = [hs[j] for j in range(z2 + 1, u - 2)] + [hc[j] for j in range(z3 + 1, u - 3)]
        return len(vals) == len(set(vals))
    if not ok(8):
        return J, 7
    K = 8
    for u in range(9, L):
        if ok(u):
            K = u
        else:
            break
    return J, K


# helpers for constructed slow digits (tests W3b, T-walls)
def is_prime(n):
    if n < 2:
        return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0:
            return n == p
    d, s = n - 1, 0
    while d % 2 == 0:
        d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        y = pow(a, d, n)
        if y in (1, n - 1):
            continue
        for _ in range(s - 1):
            y = y * y % n
            if y == n - 1:
                break
        else:
            return False
    return True


def cuberoot_mod(a, fac):
    """x with x^3 == a modulo prod p^e; primes p == 2 (mod 3) by exponentiation, the others (small) by search."""
    m = 1
    x = 0
    for p, e in fac.items():
        pe = p ** e
        if p % 3 == 2 and p != 2:
            phi = pe - pe // p
            r = pow(a % pe, pow(3, -1, phi), pe)
        else:
            r = next((y for y in range(pe) if (y ** 3 - a) % pe == 0), None)
            if r is None:
                return None
        x = x + m * ((r - x) * pow(m, -1, pe) % pe)
        m *= pe
    return x % m


def set_divisors(fac):
    m = 1
    ds = [1]
    for p, e in fac.items():
        m *= p ** e
        ds = [d * p ** k for d in ds for k in range(e + 1)]
    _dv[m] = sorted(ds)
    return m
