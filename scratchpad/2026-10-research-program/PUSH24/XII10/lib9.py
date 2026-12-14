#!/usr/bin/env python3
"""XII-9 library: constants, the resonant bounds S9 / S1 of PROOF.md section 3, class tables, cube roots,
exact digits and ends (definitional, for tests).  Standard library only."""
import math
from math import gcd, pi, sin, sqrt, floor, ceil
from fractions import Fraction

ALPHA_NUM, ALPHA_DEN = 177, 2000          # alpha = 0.0885
ALPHA = ALPHA_NUM / ALPHA_DEN
G = 9

# ---------------------------------------------------------------- minorant pair [X5.3]
def Ftr(t):
    t = abs(t)
    if t >= 2: return 0.0
    return (2 - t + sin(pi * t) / pi) / 4

def fmin(z):
    """f(z) = sinc^2(2z)/(1-4z^2)."""
    if abs(abs(z) - 0.5) < 1e-9: return 0.0
    if abs(z) < 1e-12: return 1.0
    s = sin(2 * pi * z) / (2 * pi * z)
    return s * s / (1 - 4 * z * z)

def sinc(u):
    if abs(u) < 1e-12: return 1.0
    return sin(pi * u) / (pi * u)

def DT(T, z):
    """Fejer kernel D_T(z) = (sin(pi T z)/(T sin(pi z)))^2, z real."""
    z = z - round(z)
    if abs(z) < 1e-15: return 1.0
    return (sin(pi * T * z) / (T * sin(pi * z))) ** 2

# ---------------------------------------------------------------- windows, error terms
def Eend(m):
    """E = ceil(alpha m)."""
    return -((-ALPHA_NUM * m) // ALPHA_DEN)

def Twin(m):
    return (Eend(m) - 5) // 2

def Ebar(m, d):
    """Upper bound of the non-resonant part rho (b/n2 - 1/2) + 3 pi^2/(4 b^3), rho = sqrt(m/d)/T, valid for the
    base m and (being decreasing in m, PROOF section 2) for every larger m.  Uses t = (alpha m - 6)/2 <= T,
    n2 >= t/2."""
    b = m + 1
    t = (ALPHA * m - 6) / 2
    return sqrt(m / d) / t * (2 * b / t - 0.5) + 3 * pi * pi / (4 * b ** 3)

def Eexact(m, d):
    b = m + 1; T = Twin(m); n2 = (T + 1) // 2
    return sqrt(m / d) / T * (b / n2 - 0.5) + 3 * pi * pi / (4 * b ** 3)

def wbar(j, b0):
    """Upper bound of 2 F(jM/b) for every b >= b0:  2F(j/9) + 17/(9 b0)."""
    return 2 * Ftr(j / 9) + 17 / (9 * b0)

P12 = [1, 2, 4, 5, 7, 8, 10, 11, 13, 14, 16, 17]

def pr(j):
    """j/9 = p/r in lowest terms."""
    g = gcd(j, 9)
    return j // g, 9 // g

BCUT = 20.0

def kappa(z):
    """(pi z / sin(pi z))^2 for |z| < 1/2."""
    z = abs(z)
    if z < 1e-12: return 1.0
    return (pi * z / sin(pi * z)) ** 2

# ---------------------------------------------------------------- resonant bounds
def S9(q0, t, M0, B=BCUT):
    """Upper bound, valid for every prime M >= M0, of the resonant part 2 sum_j F(jM/b) D_T(j xi) for a digit
    x = 3x' with q0 x'^3 = t (mod 3M) (xi = a/q0 + t/(3M q0), gcd(a, q0) = 1).  PROOF section 3.1."""
    b0 = 9 * M0 + 1
    th = 1.5 * ALPHA                   # T/(3M) lies in [th - 1/M, th]
    tot = 0.0
    i = 1
    while i * q0 <= 17:
        u = th * i * abs(t)
        val = sinc(u) ** 2 + pi * i * abs(t) / M0          # Lipschitz slack for theta in [th - 1/M0, th]
        val *= kappa(i * abs(t) / (3 * M0))
        tot += wbar(i * q0, b0) * min(1.0, val)
        i += 1
    tail = sum(wbar(j, b0) for j in range(1, 18) if j % q0) / (4 * B * B)
    return tot + tail

def S9_empty(M0, B=BCUT):
    b0 = 9 * M0 + 1
    return sum(wbar(j, b0) for j in range(1, 18)) / (4 * B * B)

def S1(q0, tau, M0, B=BCUT):
    """Upper bound, valid for every prime M >= M0, of the resonant part for a digit x, 3 !| x, with
    q0 x^3 = tau (mod m) (X/m = a/q0 + tau/(m q0) mod 1, gcd(a, q0) = 1, 3 !| q0).  PROOF section 3.2."""
    m0 = 9 * M0; b0 = m0 + 1
    th = ALPHA / 2                     # T/m lies in [th - 3/m, th]
    Tlow = (ALPHA * m0 - 6) / 2
    tot = 0.0; tail = 0.0
    for j in range(1, 18):
        p, r = pr(j)
        w = wbar(j, b0) / sqrt(r)
        extra = (r - 1) * r * r / Tlow ** 2
        if p % q0 == 0:
            i = p // q0
            u = th * i * abs(tau) / r
            val = sinc(u) ** 2 + pi * i * abs(tau) * 3 / (m0 * r)
            val *= kappa(i * abs(tau) / (m0 * r))
            tot += w * (min(1.0, val) + extra)
        else:
            tail += w * (1 / (4 * B * B) + extra)
    return tot + tail

def S1_empty(M0, B=BCUT):
    m0 = 9 * M0; b0 = m0 + 1
    Tlow = (ALPHA * m0 - 6) / 2
    return sum(wbar(j, b0) / sqrt(pr(j)[1]) * (1 / (4 * B * B) + (pr(j)[1] - 1) * pr(j)[1] ** 2 / Tlow ** 2)
               for j in range(1, 18))

def table9(M0, B=BCUT):
    """The classes (q0, |t|) of 3 | x that the certificate does not exclude at M >= M0."""
    thr = 0.5 - Ebar(9 * M0, 9)
    tmax = int(B / (1.5 * ALPHA - 1 / M0)) + 1
    out = []
    for q0 in range(1, 18):
        for t in range(1, tmax + 1):
            g = gcd(q0, t)
            # lowest terms: no prime other than 3 divides gcd(q0, t); 3 | q0 forces 3 | t; 9 | q0 forces v3(t) = 1
            while g % 3 == 0: g //= 3
            if g != 1: continue
            if q0 % 3 == 0 and t % 3: continue
            if q0 % 9 == 0 and t % 9 == 0: continue
            s = S9(q0, t, M0, B)
            if s >= thr: out.append((q0, t, s))
    return thr, out

def table1(M0, B=BCUT):
    """The classes (q0, |tau|) of 3 !| x that the certificate does not exclude at M >= M0."""
    m0 = 9 * M0
    thr = 0.5 - Ebar(m0, 1)
    tmax = int(9 * B / (ALPHA / 2 - 3 / m0)) + 1
    out = []
    for q0 in P12:
        for tau in range(1, tmax + 1):
            if gcd(q0, tau) != 1: continue
            if (tau - q0) % 9 and (tau + q0) % 9: continue        # x^3 = +-1 (mod 9)
            s = S1(q0, tau, M0, B)
            if s >= thr: out.append((q0, tau, s))
    return thr, out

# ---------------------------------------------------------------- walls (PROOF section 4)
def wall_bound(M, q, tau, Gc=9):
    """Run bound of Lemma W6: M/2 + 1 + Gq(6 + sqrt(2M/(Gq|tau|)))  (cube digits pairwise distinct on consecutive
    positions); valid when M >= 100 G q |tau|, q odd, M !| tau."""
    return M / 2 + 1 + Gc * q * (6 + sqrt(2 * M / (Gc * q * abs(tau))))

# ---------------------------------------------------------------- arithmetic helpers
def cres(a, n):
    a %= n
    return a - n if a > n // 2 else a

def isprime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d = n - 1; s = 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else:
            return False
    return True

def cube_roots(c, p):
    """All x mod p (p prime > 3) with x^3 = c (mod p), c != 0 mod p."""
    c %= p
    if p % 3 == 2:
        return [pow(c, (2 * p - 1) // 3, p)]
    if pow(c, (p - 1) // 3, p) != 1: return []
    # p = 1 mod 3: write p - 1 = 3^e * s, 3 !| s
    s = p - 1; e = 0
    while s % 3 == 0: s //= 3; e += 1
    # generator of the 3-Sylow subgroup
    g = 2
    while pow(g, (p - 1) // 3, p) == 1: g += 1
    z = pow(g, s, p)                       # order 3^e
    # x0 = c^k with 3k = 1 (mod s)
    k = pow(3, -1, s) if s > 1 else 0
    x = pow(c, k, p)                       # x^3 = c * c^(3k-1), and c^(3k-1) has order dividing 3^(e-1)
    err = pow(x, 3, p) * pow(c, -1, p) % p # in the 3-Sylow subgroup, a cube there
    # solve y^3 = err^{-1} in <z>: discrete log base z^3 (group of order 3^(e-1)) by brute force over digits
    z3 = pow(z, 3, p)
    target = pow(err, -1, p)
    # find n with z3^n = target, 0 <= n < 3^(e-1), digit by digit
    n = 0; order = 3 ** (e - 1)
    cur = 1
    for i in range(e - 1):
        # choose digit d so that (target * z3^{-n})^{order/3^{i+1}} = (z3^{3^i d})^{order/3^{i+1}}
        h = pow(target * pow(pow(z3, n, p), -1, p) % p, order // 3 ** (i + 1), p)
        base = pow(z3, order // 3, p)
        d = 0; acc = 1
        while acc != h:
            acc = acc * base % p; d += 1
            if d > 3: raise ArithmeticError('cube root')
        n += d * 3 ** i
    y = pow(z, n, p)
    x = x * y % p
    w = pow(z, 3 ** (e - 1), p)            # primitive cube root of unity
    rts = sorted({x, x * w % p, x * w * w % p})
    assert all(pow(r, 3, p) == c for r in rts) and len(rts) == 3
    return rts

def crt(r1, n1, r2, n2):
    """x = r1 (mod n1), x = r2 (mod n2), coprime moduli; 0 <= x < n1 n2."""
    return (r1 + n1 * ((r2 - r1) * pow(n1, -1, n2) % n2)) % (n1 * n2)

def class9_digits(M, q0, t):
    """All digits x = 3x', 0 < x' < 3M, M !| x', in the class (q0, t) of PROOF section 3.1:
    q0 y = 3M a + t with y = x'^3 mod 3M and gcd(a, q0) = 1 (the fraction a/q0 in lowest terms)."""
    out = []
    if q0 % 3 == 0:
        if t % 3: return out
        if (q0 // 3) % M == 0: return out
        cand = cube_roots(t // 3 * pow(q0 // 3, -1, M), M)
    else:
        c = t * pow(q0, -1, M) % M
        if c == 0: return out
        cand = cube_roots(c, M)
    for r in cand:
        for i in range(3):
            xp = r + i * M
            y = pow(xp, 3, 3 * M)
            if (q0 * y - t) % (3 * M): continue
            a = (q0 * y - t) // (3 * M)
            if gcd(a, q0) == 1: out.append(3 * xp)
    return sorted(set(out))

def class1_digits(M, q0, tau):
    """All digits 0 < x < 9M, 3 !| x, M !| x, in the class (q0, tau) of PROOF section 3.2:
    q0 (x^3 mod m) = a m + tau with gcd(a, q0) = 1 (automatic when gcd(q0, tau) = 1 and 3 !| q0)."""
    out = []
    m = 9 * M
    c = tau * pow(q0, -1, M) % M
    if c == 0: return out
    for r in cube_roots(c, M):
        for i in range(9):
            x = r + i * M
            if x % 3 == 0: continue
            X = pow(x, 3, m)
            if (q0 * X - tau) % m: continue
            if gcd((q0 * X - tau) // m, q0) == 1: out.append(x)
    return sorted(set(out))

def classify(m, x, tcap9=160, tcap1=4100):
    """Class of a digit of the base m + 1, m = 9M:  ('M|x',), (9, q0, t) with q0 x'^3 = t (mod 3M) for the least
    q0 <= 17 having |t| <= tcap9, (1, q0, tau) with q0 x^3 = tau (mod m) for the least q0 in P12 having
    |tau| <= tcap1, or (9, None) / (1, None)."""
    M = m // 9
    if x % M == 0: return ('M|x',)
    if x % 3 == 0:
        c = pow(x // 3, 3, 3 * M)
        for q0 in range(1, 18):
            t = cres(q0 * c, 3 * M)
            if abs(t) <= tcap9: return (9, q0, t)
        return (9, None)
    X = pow(x, 3, m)
    for q0 in P12:
        t = cres(q0 * X, m)
        if abs(t) <= tcap1: return (1, q0, t)
    return (1, None)

# ---------------------------------------------------------------- exact digits (definitions), for tests
def cube_digit(b, x, k):
    """D(k) = floor(b {F(k)/m}), F(k) = X C(k,2) + X k/m + X/m^2 (Lemma N(i) of XII2); exact integers."""
    m = b - 1; X = x ** 3
    num = (X * (k * (k - 1) // 2) * m * m + X * k * m + X) % (m ** 3)      # m^2 F(k) mod m^3
    return b * num // m ** 3

def psi_frac(b, x, k):
    """psi(k) = {b F(k)/m} as a Fraction."""
    m = b - 1; X = x ** 3
    num = (X * (k * (k - 1) // 2) * m * m + X * k * m + X) % (m ** 3)
    return Fraction(b * num % m ** 3, m ** 3)

def low_digits(b, x, n):
    """The n lowest digits of x^2/m^2 and of -x^3/m^3 (b-adic), by the carry recurrences [C12]."""
    x2 = x * x; x3 = x2 * x; k2 = k3 = 0; sq = []; cu = []
    for j in range(n):
        t = x2 * (j + 1) + k2; sq.append(t % b); k2 = t // b
        t = x3 * ((j + 1) * (j + 2) // 2) + k3; cu.append(t % b); k3 = t // b
    return sq, cu

def high_digits(b, x, n):
    """Digits 1..n after the point of (x/m)^2 and (x/m)^3, by long division."""
    m = b - 1; r2 = x * x; r3 = r2 * x; m2 = m * m; m3 = m2 * m; sq = []; cu = []
    for _ in range(n):
        r2 *= b; sq.append(r2 // m2); r2 %= m2
        r3 *= b; cu.append(r3 // m3); r3 %= m3
    return sq, cu

def J_exact(b, x, cap=None):
    L = (b + 4) // 5
    cap = L - 1 if cap is None else min(cap, L - 1)
    x2 = x * x; x3 = x2 * x; k2 = k3 = 0; seen = set(); v = 0
    for j in range(cap):
        t = x2 * (j + 1) + k2; s = t % b; k2 = t // b
        t = x3 * ((j + 1) * (j + 2) // 2) + k3; q = t % b; k3 = t // b
        if s == q or s in seen or q in seen: break
        seen.add(s); seen.add(q); v = j + 1
    return v

def K_exact(b, x, cap=None):
    m = b - 1; L = (b + 4) // 5
    if x == m: return min(L - 1, 2)
    if L - 1 < 8: return L - 1
    cap = L - 1 if cap is None else min(cap, L - 1)
    r2 = x * x; r3 = r2 * x; m2 = m * m; m3 = m2 * m
    S = []; C = []
    def nxt2():
        nonlocal r2
        r2 *= b; d = r2 // m2; r2 %= m2; return d
    def nxt3():
        nonlocal r3
        r3 *= b; d = r3 // m3; r3 %= m3; return d
    for _ in range(8): S.append(nxt2())
    for _ in range(8): C.append(nxt3())
    z2 = 0
    while z2 < 8 and S[z2] == 0: z2 += 1
    z3 = 0
    while z3 < 8 and C[z3] == 0: z3 += 1
    assert z2 <= 1 and z3 <= 2
    seen = set()
    for d in S[z2:5] + C[z3:4]:
        if d in seen: return 7
        seen.add(d)
    K = 8; isq = 5; icu = 4
    for u in range(9, cap + 1):
        ds = S[isq] if isq < 8 else nxt2(); isq += 1
        dc = C[icu] if icu < 8 else nxt3(); icu += 1
        if ds in seen: break
        seen.add(ds)
        if dc in seen: break
        seen.add(dc)
        K = u
    return K
