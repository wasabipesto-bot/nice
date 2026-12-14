#!/usr/bin/env python3
"""XII-13 library (m = 3M, M prime).  Standard library only.

Part 0: constants, minorant pair, the class tables of PROOF section 3 (certificate at the resonant frequencies).
Part A: digits with 3 | x: cube and square digits modulo 3 and modulo M, matched rectangles, Lemma R counts.
Part A1: digits with 3 !| x of a class (1; tau): the same on the sublattices modulo 3.
Part B: Hann weights, the discrepancy lemma, the weighted certificate for 3 !| x.
Part D: the middle of the word (Theorem 2 of XII-8) for pairs of digits divisible by 3.
Exact digits and ends (definitions) for tests."""
import math
from math import gcd, pi, sin, cos, sqrt, floor, ceil
from fractions import Fraction

G = 3
BCUT = 20.0

# ------------------------------------------------------------------------------------------------ basics
def Ftr(t):
    t = abs(t)
    if t >= 2: return 0.0
    return (2 - t + sin(pi * t) / pi) / 4

def sinc(u):
    if abs(u) < 1e-12: return 1.0
    return sin(pi * u) / (pi * u)

def DT(T, z):
    """Fejer kernel D_T(z) = (sin(pi T z)/(T sin(pi z)))^2."""
    z = z - round(z)
    if abs(z) < 1e-15: return 1.0
    return (sin(pi * T * z) / (T * sin(pi * z))) ** 2

def kappa(z):
    z = abs(z)
    if z < 1e-12: return 1.0
    return (pi * z / sin(pi * z)) ** 2

def cres(a, n):
    a %= n
    return a - n if 2 * a > n else a

def Eend(m, num, den):
    """E = ceil(num m / den)."""
    return -((-num * m) // den)

def Lof(b):
    return (b + 4) // 5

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

def next_prime(n):
    while not isprime(n): n += 1
    return n

def cube_roots(c, p):
    """All x mod p (p prime > 3) with x^3 = c (mod p), c != 0 mod p."""
    c %= p
    if p % 3 == 2:
        return [pow(c, (2 * p - 1) // 3, p)]
    if pow(c, (p - 1) // 3, p) != 1: return []
    s = p - 1; e = 0
    while s % 3 == 0: s //= 3; e += 1
    g = 2
    while pow(g, (p - 1) // 3, p) == 1: g += 1
    z = pow(g, s, p)
    k = pow(3, -1, s) if s > 1 else 0
    x = pow(c, k, p)
    err = pow(x, 3, p) * pow(c, -1, p) % p
    z3 = pow(z, 3, p)
    target = pow(err, -1, p)
    n = 0; order = 3 ** (e - 1)
    for i in range(e - 1):
        h = pow(target * pow(pow(z3, n, p), -1, p) % p, order // 3 ** (i + 1), p)
        base = pow(z3, order // 3, p)
        d = 0; acc = 1
        while acc != h:
            acc = acc * base % p; d += 1
            if d > 3: raise ArithmeticError('cube root')
        n += d * 3 ** i
    y = pow(z, n, p)
    x = x * y % p
    w = pow(z, 3 ** (e - 1), p)
    rts = sorted({x, x * w % p, x * w * w % p})
    assert all(pow(r, 3, p) == c for r in rts) and len(rts) == 3
    return rts

# ------------------------------------------------------------------------------------------------ part 0: tables
def Ebar(m, d, al):
    """Upper bound of the non-resonant part rho (b/n2 - 1/2) + 3 pi^2/(4 b^3), rho = sqrt(m/d)/T, for the end
    bound E = ceil(al m): uses t = (al m - 6)/2 <= T, n2 >= t/2.  Decreasing in m (PROOF Lemma 4)."""
    b = m + 1
    t = (al * m - 6) / 2
    return sqrt(m / d) / t * (2 * b / t - 0.5) + 3 * pi * pi / (4 * b ** 3)

def Eexact(m, d, num, den):
    b = m + 1; T = (Eend(m, num, den) - 5) // 2; n2 = (T + 1) // 2
    return sqrt(m / d) / T * (b / n2 - 0.5) + 3 * pi * pi / (4 * b ** 3)

def wbar(j, b0):
    """Upper bound of 2 F(jM/b) for every b >= b0 (m = 3M):  2F(j/3) + 5/(3 b0)."""
    return 2 * Ftr(j / 3) + 5 / (3 * b0)

P4 = [1, 2, 4, 5]

def pr(j):
    """j/3 = p/r in lowest terms."""
    g = gcd(j, 3)
    return j // g, 3 // g

def S3(q0, t, M0, al, B=BCUT):
    """Upper bound, valid for every prime M >= M0, of the resonant part sum_j 2F(jM/b) D_T(j y/M) for a digit
    x = 3x' with q0 y = M a + t (y = 3x'^3 mod M, gcd(a, q0) = 1), at the end bound ceil(al m).  T/M lies in
    [1.5 al - 3/M0, 1.5 al]."""
    b0 = 3 * M0 + 1
    th = 1.5 * al
    tot = 0.0
    i = 1
    while i * q0 <= 5:
        u = th * i * abs(t)
        val = sinc(u) ** 2 + pi * 3 * i * abs(t) / M0
        val *= kappa(i * abs(t) / M0)
        tot += wbar(i * q0, b0) * min(1.0, val)
        i += 1
    tail = sum(wbar(j, b0) for j in range(1, 6) if j % q0) / (4 * B * B)
    return tot + tail

def S3_empty(M0, B=BCUT):
    b0 = 3 * M0 + 1
    return sum(wbar(j, b0) for j in range(1, 6)) / (4 * B * B)

def S1(q0, tau, M0, al, B=BCUT):
    """Upper bound, valid for every prime M >= M0, of the resonant part for a digit x, 3 !| x, with
    q0 (x^3 mod m) = a m + tau, gcd(a, q0) = 1, q0 in {1, 2, 4, 5}.  T/m lies in [al/2 - 3/m0, al/2]."""
    m0 = 3 * M0; b0 = m0 + 1
    th = al / 2
    Tlow = (al * m0 - 6) / 2
    tot = 0.0; tail = 0.0
    for j in range(1, 6):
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

def S1_empty(M0, al, B=BCUT):
    m0 = 3 * M0; b0 = m0 + 1
    Tlow = (al * m0 - 6) / 2
    return sum(wbar(j, b0) / sqrt(pr(j)[1]) * (1 / (4 * B * B) + (pr(j)[1] - 1) * pr(j)[1] ** 2 / Tlow ** 2)
               for j in range(1, 6))

def table3(M0, al, B=BCUT):
    """The classes (q0, |t|) of 3 | x that the certificate does not exclude at M >= M0."""
    thr = 0.5 - Ebar(3 * M0, 3, al)
    tmax = int(B / (1.5 * al - 3 / M0)) + 1
    out = []
    for q0 in range(1, 6):
        for t in range(1, tmax + 1):
            if gcd(q0, t) != 1: continue
            s = S3(q0, t, M0, al, B)
            if s >= thr: out.append((q0, t, s))
    return thr, out

def table1(M0, al, B=BCUT):
    """The classes (q0, |tau|) of 3 !| x that the certificate does not exclude at M >= M0."""
    m0 = 3 * M0
    thr = 0.5 - Ebar(m0, 1, al)
    tmax = int(3 * B / (al / 2 - 3 / m0)) + 1
    out = []
    for q0 in P4:
        for tau in range(1, tmax + 1):
            if gcd(q0, tau) != 1 or tau % 3 == 0: continue
            s = S1(q0, tau, M0, al, B)
            if s >= thr: out.append((q0, tau, s))
    return thr, out

def wall_bound(M, q, tau, Gc=3):
    """Run bound of Theorem W of XII-9: M/2 + 1 + Gq(6 + sqrt(2M/(Gq|tau|))); needs M >= 100 G q |tau|, q odd."""
    return M / 2 + 1 + Gc * q * (6 + sqrt(2 * M / (Gc * q * abs(tau))))

# ------------------------------------------------------------------------------------------------ classes
def class3_digits(M, q0, t):
    """All digits x = 3x', 0 < x' < M, of the class (q0; t): q0 y = M a + t, y = 3x'^3 mod M, gcd(a, q0) = 1."""
    out = []
    c = t * pow(3 * q0, -1, M) % M
    if c == 0: return out
    for xp in cube_roots(c, M):
        y = 3 * pow(xp, 3, M) % M
        if (q0 * y - t) % M: continue
        if gcd((q0 * y - t) // M, q0) == 1: out.append(3 * xp)
    return sorted(set(out))

def class1_digits(M, q0, tau):
    """All digits 0 < x < 3M, 3 !| x, M !| x, of the class (q0; tau): q0 (x^3 mod m) = a m + tau, gcd(a, q0) = 1."""
    out = []
    m = 3 * M
    c = tau * pow(q0, -1, M) % M
    if c == 0: return out
    for r in cube_roots(c, M):
        for i in range(3):
            x = r + i * M
            if x % 3 == 0: continue
            X = pow(x, 3, m)
            if (q0 * X - tau) % m: continue
            if gcd((q0 * X - tau) // m, q0) == 1: out.append(x)
    return sorted(set(out))

def classify(m, x, tcap3=300, tcap1=2000):
    """('M|x',), (3, q0, t) with q0 y = M a + t, gcd(a, q0) = 1, for the least q0 <= 5 having |t| <= tcap3,
    (1, q0, tau) for the least q0 in {1, 2, 4, 5} having |tau| <= tcap1 (gcd(a, q0) = 1), or (3, None)/(1, None)."""
    M = m // 3
    if x % M == 0: return ('M|x',)
    if x % 3 == 0:
        y = 3 * pow(x // 3, 3, M) % M
        for q0 in range(1, 6):
            t = cres(q0 * y, M)
            if abs(t) <= tcap3 and gcd((q0 * y - t) // M, q0) == 1: return (3, q0, t)
        return (3, None)
    X = pow(x, 3, m)
    for q0 in P4:
        t = cres(q0 * X, m)
        if abs(t) <= tcap1 and gcd((q0 * X - t) // m, q0) == 1: return (1, q0, t)
    return (1, None)

def K3_digits(M):
    return sorted(class3_digits(M, 1, 1) + class3_digits(M, 1, -1))

# ------------------------------------------------------------------------------------------------ exact digits
def cube_digit(b, x, k):
    """D(k) = floor(b {F(k)/m}), F(k) = X C(k,2) + X k/m + X/m^2 ([N]); exact integers, any integer k."""
    m = b - 1; X = x ** 3
    num = (X * (k * (k - 1) // 2) * m * m + X * k * m + X) % (m ** 3)
    return b * num // m ** 3

def sq_low(b, x, p):
    """digit p >= 2 of the b-adic x^2/m^2 ([X5.1])."""
    m = b - 1; q2, s = divmod(x * x, m)
    N = ((p + 1) * s - q2 - 1) % m
    return N + (1 if N >= s else 0)

def sq_high(b, x, j):
    """digit j >= 1 after the point of (x/m)^2 ([X5.1])."""
    m = b - 1; q2, s = divmod(x * x, m)
    N = (q2 + (j - 1) * s) % m
    return N + (1 if N + s >= m else 0)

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

# ------------------------------------------------------------------------------------------------ part A: thresholds
def geomA3(q0, t, M0, al):
    """Uniform constants of Lemma 4 for the class (q0; t), 3 | x, end bound ceil(al m), every prime M >= M0:
    ell = min(1/2, (1 - (g_inf + eps_g)/2)/2, D_inf - eps_g); returns (ell, g_inf, eps_g, D_inf)."""
    at = abs(t)
    Dinf = 9 * al * at / q0
    ginf = 3.0 / q0 - Dinf
    epsg = 3 * at * (6 + 2 * q0) / (q0 * M0)
    ell = min(0.5, (1 - (ginf + epsg) / 2) / 2, Dinf - epsg)
    return ell, ginf, epsg, Dinf

def epsS_uniform(ell, c2, M0, Rcut, N, prof_exc=None):
    """Uniform bound (every M >= M0) of eps_S of Lemma 6 for T3 = floor((ell M - 6)/2), T2 >= c2 M - 2 and a
    profile |nu_M(r)| >= N (1 <= r <= Rcut), or >= prof_exc(r, M0) when given (None there means M/5-type bound)."""
    tau3 = ell / 2
    tot = 0.0
    kap = 1.0 / (1 - (pi * (Rcut + 1) / M0) ** 2 / 6) ** 2
    for r in range(1, Rcut + 1):
        u = r * tau3
        s2 = (sin(pi * u) / (pi * u)) ** 2 + pi * r * 4.0 / M0
        fej = min(1.0, s2 * kap)
        nu = N if prof_exc is None else prof_exc(r)
        f = min(1.0, (1.0 / (pi * nu * (c2 - 2.0 / M0) * (1 - (pi * nu / M0) ** 2 / 6))) ** 2)
        tot += 2 * fej * f
    tail = (1 - c2 + 2.0 / M0) / ((c2 - 2.0 / M0) * (tau3 - 4.0 / M0) ** 2 * pi ** 2 * (Rcut + 1) ** 2) * kap
    return tot + tail

def thrA3_holds(q0, t, M0, Rcut, N, al):
    """Does (*) of Theorem A hold at M0 (then for every M >= M0)?  Returns (holds, ratio, epsS, ell)."""
    at = abs(t)
    ell, ginf, epsg, Dinf = geomA3(q0, t, M0, al)
    if ell <= 16.0 / M0: return False, 0.0, 9.9, ell
    c2 = 1.5 * al
    epsS = epsS_uniform(ell, c2, M0, Rcut, N)
    lhs = (ell / (6 * at) - 1.0 / M0) * (c2 - 2.0 / M0) * (ell / 2 - 4.0 / M0) * (1 - epsS)
    rhs = (1 + 8 / sqrt(M0)) / sqrt(M0)
    return lhs > rhs, lhs / rhs, epsS, ell

def MI3(q0, t, Rcut, N):
    """Lemma 7: for M >= MI3 every digit of (q0; t) outside the exceptional ones has |nu_M(r)| >= N, r <= Rcut."""
    return q0 * q0 * (N - 1) ** 3 + 3 * Rcut ** 3 * t * t + 1

def MA3(q0, t, Rcut, N, al, hi=10 ** 13):
    """Least integer M0 >= MI3 at which (*) holds (it then holds for every larger M)."""
    lo = MI3(q0, t, Rcut, N)
    if thrA3_holds(q0, t, lo, Rcut, N, al)[0]: return lo
    if not thrA3_holds(q0, t, hi, Rcut, N, al)[0]: return None
    a, b = lo, hi
    while b - a > 1:
        c = (a + b) // 2
        if thrA3_holds(q0, t, c, Rcut, N, al)[0]: b = c
        else: a = c
    return b

# ------------------------------------------------------------------------------------------------ part B: Hann, Lemma V
def hann_h(w):
    """|sinc(w)/(1 - w^2)|: normalised transform of the Hann window on an interval of length 1 at frequency w."""
    w = abs(w)
    if abs(w - 1) < 1e-9: return 0.5
    if w < 1e-12: return 1.0
    return abs(sin(pi * w) / (pi * w) / (1 - w * w))

def hann2_h(w):
    """normalised transform of the square of the Hann window: |sinc(w)| / |(1 - w^2)(1 - w^2/4)|."""
    def s(u):
        return 1.0 if abs(u) < 1e-12 else sin(pi * u) / (pi * u)
    return abs(0.375 * s(w) + 0.25 * (s(w - 1) + s(w + 1)) + 0.0625 * (s(w - 2) + s(w + 2))) / 0.375

def c_hann(zeta, m, ell):
    """|phi~(zeta)|/phi~(0) for the discrete Hann window on ell consecutive integers, frequency zeta/m (Lemma 8(a))."""
    z = zeta / m
    sz = sin(pi * z); sd = sin(pi / ell)
    den = ell * abs(sz) * abs(sz * sz - sd * sd)
    if den < 1e-300 or abs(abs(z) * ell - 1) < 1e-7 or abs(z) < 1e-15:
        if abs(z) < 1e-15: return 1.0
        return 0.5 + 1e-6
    return abs(sin(pi * ell * z)) * sd * sd * abs(cos(pi * z)) / den

def c_hann2(zeta, m, ell):
    """|transform of phi^2 at zeta|/(3 ell/8), by the five geometric sums."""
    import cmath
    z = zeta / m; d = 1.0 / ell
    def K(u):
        s = sin(pi * u)
        if abs(s) < 1e-13: return complex(ell, 0)
        return cmath.exp(1j * pi * (ell - 1) * u) * sin(pi * ell * u) / s
    v = 0.375 * K(z) - 0.25 * (K(z + d) + K(z - d)) + 0.0625 * (K(z + 2 * d) + K(z - 2 * d))
    return abs(v) / (0.375 * ell)

ETA_C = 3e-5        # Lemma 8(b'): c(r - j') <= h((r - j/3)/2) + ETA_C for |r| <= 28, 0 <= j <= 5, m >= 1.6e7
K0 = 1.0 / sin(pi / 3)

def hann_env_tail(R0, j):
    """Lemma 8(c'): for m >= 1.6e7 and R0 >= 6, the sum over R0 < |r| < m/2 of c(r - j') (j' = jM/b, 0 <= j <= 5) is
    at most sum_{r > R0} [env(r - j/3) + env(r + j/3 - 1e-6)] + 1e-8, env(u) = 8.005/(pi u (u^2 - 4.000001))."""
    def env(u): return 8.005 / (pi * u * (u * u - 4.000001))
    tot = 0.0
    jp = j / 3.0
    for r in range(R0 + 1, 100001):
        tot += env(r - jp) + env(r + jp - 1e-6)
    tot += 8.006 / (pi * (100000 - 3.0) ** 2) + 1e-8
    return tot

def hann2_env_tail(R0):
    """Lemma 8(d): sum over R0 < |r| < m/2 of c2(r) <= 2 sum_{r > R0} 128.01/(pi (r - 4.000001)^5) + 1e-8."""
    tot = 0.0
    for r in range(R0 + 1, 100001):
        tot += 2 * 128.01 / (pi * (r - 4.000001) ** 5)
    return tot + 1e-8

_tailcache = {}
def uniV(R0):
    if R0 in _tailcache: return _tailcache[R0]
    cb = {}; tl = {}
    for j in range(6):
        cb[j] = [(hann_h((r - j / 3.0) / 2) + ETA_C, hann_h((-r - j / 3.0) / 2) + ETA_C) for r in range(R0 + 1)]
        tl[j] = hann_env_tail(R0, j)
    c2 = [hann2_h(r / 2.0) + ETA_C for r in range(R0 + 1)]
    t2 = hann2_env_tail(R0)
    _tailcache[R0] = (cb, tl, c2, t2)
    return _tailcache[R0]

def errU(M0, al, R0, j, prof):
    """Uniform (M >= M0, m = 3M >= 1.6e7) bound of the relative error of Lemma V at the frequency jM.
    j = 0: the mass; 3 !| j: the whole sum relative to T ell/(2m); j = 3: the part beyond the main term c(-j')."""
    cb, tl, c2, t2 = uniV(R0)
    m0 = 3 * M0
    mu0 = 1.0 / (2 * (al / 2 - 3.0 / m0))            # m/(2T) <= mu0
    t0 = (al * m0 - 6) / 2
    tot = tl[j]
    if j % 3: tot += K0 * cb[j][0][0] / t0
    for r in range(1, R0 + 1):
        tot += (cb[j][r][0] + cb[j][r][1]) * min(1.0, mu0 / prof[r - 1])
    return tot

def err2U(M0, al, R0, prof):
    cb, tl, c2, t2 = uniV(R0)
    m0 = 3 * M0
    mu0 = 1.0 / (2 * (al / 2 - 3.0 / m0))
    tot = t2
    for r in range(1, R0 + 1):
        tot += 2 * c2[r] * min(1.0, mu0 / prof[r - 1])
    return tot

def DbarU(tau, M0, al):
    """Uniform bound (M >= M0) of D_T(tau/m), T = floor((ceil(al m) - 5)/2), for an integer tau != 0 with
    |tau| < m0/2: min(1, [sinc^2(al tau/2) + 3 pi |tau|/m0] kappa(|tau|/m0), 1/((al - 6/m0) |tau|)^2)."""
    m0 = 3 * M0; at = abs(tau)
    v1 = (sinc(al * at / 2) ** 2 + 3 * pi * at / m0) * kappa(at / m0)
    v2 = (1.0 / ((al - 6.0 / m0) * at)) ** 2
    return min(1.0, v1, v2)

def certU3(M0, al, R0, prof):
    """Pieces of the uniform bound of the right side of (W) for 3 !| x, every prime M >= M0 (3 M0 >= 1.6e7), every
    digit with |nu_M(r)| >= prof[r-1] (r <= R0):  (res124, c3, nonres, e0, e2, Xi) with
    res124 = sum_{j in 1,2,4,5} wbar_j 3^(-1/2) (1 + 18/t0^2) (err_j/(1 - err_0))^2,
    c3 = wbar_3 * min(1, ((h(1/2) + ETA_C + err_3')/(1 - err_0))^2)  (to be multiplied by a bound of D_T(X0/m))."""
    m0 = 3 * M0; b0 = m0 + 1
    t0 = (al * m0 - 6) / 2
    e0 = errU(M0, al, R0, 0, prof); e2 = err2U(M0, al, R0, prof)
    if e0 >= 1: return None
    res = 0.0
    for j in (1, 2, 4, 5):
        PQ = min(1.0, errU(M0, al, R0, j, prof) / (1 - e0)) ** 2
        res += wbar(j, b0) / sqrt(3) * (1 + 18.0 / t0 ** 2) * PQ
    cb = uniV(R0)[0]
    p3 = min(1.0, (cb[3][0][0] + errU(M0, al, R0, 3, prof)) / (1 - e0))
    c3 = wbar(3, b0) * p3 * p3
    Xi = (1 + e2) / (1 - e0) ** 2 / sqrt(1 - 1.0 / m0 ** 2)
    nonres = sqrt(m0) / t0 * (3 * b0 * Xi / t0 - 0.5) + 3 * pi * pi / (4 * b0 ** 3)
    return (res, c3, nonres, e0, e2, Xi)

# ------------------------------------------------------------------------------------------------ part A1: thresholds
def geomA1(tau, M0, al):
    """Uniform constants of Lemma 4_1 for the class (1; tau), 3 !| x, every prime M >= M0:
    D0 >= Dt := al|tau| - 7|tau|/m0, g <= gt := 1 - Dt, lam = min(Dt, (1 - max(0, gt)/2)/2), lam3 = 1 - lam - max(0, gt)/2."""
    at = abs(tau); m0 = 3 * M0
    Dt = al * at - 7.0 * at / m0
    gt = 1 - Dt
    lam = min(Dt, (1 - max(0.0, gt) / 2) / 2)
    lam3 = 1 - lam - max(0.0, gt) / 2
    return lam, lam3, Dt, gt

def epsS_prof(tau3, c2, M0, prof):
    """Uniform bound of eps_S of Lemma 6 for T3 in [tau3 M - 4, tau3 M], T2 >= c2 M - 2, profile prof[r-1] <= |nu_M(r)|,
    r = 1..len(prof)."""
    Rcut = len(prof)
    tot = 0.0
    kap = 1.0 / (1 - (pi * (Rcut + 1) / M0) ** 2 / 6) ** 2
    for r in range(1, Rcut + 1):
        u = r * tau3
        s2 = (sin(pi * u) / (pi * u)) ** 2 + pi * r * 4.0 / M0
        fej = min(1.0, s2 * kap)
        nu = prof[r - 1]
        f = min(1.0, (1.0 / (pi * nu * (c2 - 2.0 / M0) * (1 - (pi * nu / M0) ** 2 / 6))) ** 2)
        tot += 2 * fej * f
    tail = (1 - c2 + 2.0 / M0) / ((c2 - 2.0 / M0) * (tau3 - 4.0 / M0) ** 2 * pi ** 2 * (Rcut + 1) ** 2) * kap
    return tot + tail

def thrA1_holds(tau, M0, al, prof):
    """(*_1) for the class (1; tau), 3 !| x, at M0 (then for every M >= M0).  Returns (holds, ratio, epsS, lam, lam3)."""
    at = abs(tau)
    lam, lam3, Dt, gt = geomA1(tau, M0, al)
    if lam <= 0 or lam3 <= 16.0 / M0: return False, 0.0, 9.9, lam, lam3
    c2 = al / 2
    epsS = epsS_prof(lam3 / 2, c2, M0, prof)
    lhs = (lam / (2 * at) - 1.0 / M0) * (c2 - 2.0 / M0) * (lam3 / 2 - 4.0 / M0) * (1 - epsS)
    rhs = (1 + 8 / sqrt(M0)) / sqrt(M0)
    return lhs > rhs, lhs / rhs, epsS, lam, lam3

def least(pred, lo, hi=10 ** 13):
    if pred(lo): return lo
    if not pred(hi): return None
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if pred(mid): hi = mid
        else: lo = mid
    return hi

# ------------------------------------------------------------------------------------------------ part A: 3 | x
class Dig3:
    """A digit x = 3x' (0 < x' < M) of the base b = 3M + 1 with the quantities of PROOF section 5; E = the end bound."""
    def __init__(self, M, x, E):
        assert x % 3 == 0 and 0 < x < 3 * M and x % M
        self.M = M; self.m = 3 * M; self.b = 3 * M + 1; self.x = x; self.E = E
        self.xp = xp = x // 3
        self.c, self.y = divmod(3 * xp ** 3, M)
        self.q2, self.sp = divmod(3 * xp * xp, M)
        assert x * x == self.m * self.q2 + 3 * self.sp and x ** 3 == 3 * self.m * self.c + 9 * self.y
        self.inv_sp = pow(self.sp, -1, M)

    def cls(self, q0):
        """(a, t) with q0 y = M a + t, t the centred residue; None if gcd(a, q0) != 1."""
        t = cres(q0 * self.y, self.M)
        a = (q0 * self.y - t) // self.M
        return (a, t) if gcd(a, q0) == 1 else None

    def eta_rho(self, k):
        return divmod(3 * self.y * k + self.c, self.M)

    def cube_form(self, k):
        """(z_k, cbar_k, Lambda_k, D) of Lemma 1: D = 3 z + cbar + gamma with the exact carry."""
        M = self.M; y = self.y; c = self.c
        eta, rho = divmod(3 * y * k + c, M)
        z = (3 * y * (k * (k - 1) // 2) + c * k + eta // 3) % M
        cb = eta % 3
        iota = 3 * z + cb
        om = Fraction(rho, M) + Fraction(y, M * M)
        gam = 1 if om + (iota + om) / (3 * M) >= 1 else 0
        return z, cb, M - rho, iota + gam

    def sq_params(self, end):
        """(rho_S, sigma*, u0, first, last): u_p = (u0 + p s') mod M, y_p = 3u + rho_S + [u >= sigma*]."""
        M = self.M
        if end == 'low':
            rhoS = (-self.q2 - 1) % 3; kap = (-self.q2 - 1) // 3
            return rhoS, self.sp, (kap + self.sp) % M, 2, self.E - 1
        rhoS = self.q2 % 3
        return rhoS, M - self.sp, (self.q2 // 3 - self.sp) % M, 2, self.E - 3

    def sq_form(self, end, p):
        rhoS, sig, u0, _, _ = self.sq_params(end)
        u = (u0 + p * self.sp) % self.M
        return u, 3 * u + rhoS + (1 if u >= sig else 0)

    def sq_true(self, end, p):
        return sq_low(self.b, self.x, p) if end == 'low' else sq_high(self.b, self.x, p)

    def cube_range(self, end):
        return (-self.E, -1) if end == 'low' else (2, self.E - 5)

    def dnum(self, end, k):
        """G(k) = 3yk + c - M(rho_S + 1) + sigma*, reduced modulo 3M to (-1.5M, 1.5M]."""
        rhoS, sig, _, _, _ = self.sq_params(end)
        return cres(3 * self.y * k + self.c - (rhoS + 1) * self.M + sig, 3 * self.M)


class Rect:
    """A matched rectangle: cube positions k = kb + step*n (|n - n0| < T1), arc of half-width T3 around z0 (mod M),
    shift delta, square positions pos(p') = pb + pstep*p' with u = (ub + p' * s) mod M and |p' - p0| < T2."""
    pass


def proof_sizes3(q0, t, M, ell, E):
    at = abs(t)
    ell1 = ell - 1.5 * at / M
    T1 = (int(math.floor(ell1 * M / (3 * at))) + 1) // 2
    T3 = int(math.floor((ell * M - 6) / 2))
    T2 = (E - 3) // 2
    return T1, T2, T3


def proof_rectangle3(dg, q0, end, ell):
    """The rectangle constructed in the proof of Lemma 4 (3 | x), with exactly the sizes T1, T2, T3 of the lemma.
    Returns (Rect, case) or (None, reason)."""
    M = dg.M
    cl = dg.cls(q0)
    if cl is None: return None, 'no class'
    a, t = cl; at = abs(t)
    klo, khi = dg.cube_range(end)
    N0 = (khi - klo + 1) // q0
    T1, T2, T3 = proof_sizes3(q0, t, M, ell, dg.E)
    ell1 = ell - 1.5 * at / M
    rhoS, sig, u0, pfirst, plast = dg.sq_params(end)
    trav = []
    for i in range(q0):
        kf = klo + i
        d0 = dg.dnum(end, kf)
        for Lf in (-1, 0, 1):
            dA = d0 - 3 * M * Lf
            dB = dA + 3 * t * (N0 - 1)
            trav.append((Fraction(min(dA, dB), M), Fraction(max(dA, dB), M), kf, dA))
    case = None; pick = None
    fell = Fraction(ell).limit_denominator(10 ** 12); fell1 = fell - Fraction(3 * at, 2 * M)
    for lo, hi, kf, dA in trav:
        if lo <= 0 <= hi:
            al = max(lo, -fell); be = al + fell
            case = 1; pick = (kf, dA, al, be); break
    if pick is None:
        pos = [(lo, kf, dA) for lo, hi, kf, dA in trav if lo > 0]
        neg = [(-hi, kf, dA) for lo, hi, kf, dA in trav if hi < 0]
        a1 = min(pos) if pos else None; a2 = min(neg) if neg else None
        if a1 is not None and (a2 is None or a1[0] <= a2[0]):
            case = 2; pick = (a1[1], a1[2], a1[0], a1[0] + fell1)
        else:
            case = 3; pick = (a2[1], a2[2], -a2[0] - fell1, -a2[0])
    kf, dA, al, be = pick
    W = max(be, 0) - min(al, 0)
    # the n (0 <= n < N0) with al M <= dA + 3 t n <= be M
    ns = _lin_range(dA, 3 * t, al * M, be * M, N0)
    if ns is None: return None, 'empty window (case %d)' % case
    n1, n2 = ns
    cnt = n2 - n1 + 1
    if (cnt + 1) // 2 < T1: return None, 'T1 not reached (case %d): %d < %d' % (case, (cnt + 1) // 2, T1)
    n1 += (cnt + 1) // 2 - T1
    R = Rect(); R.q0 = q0; R.end = end; R.t = t; R.a = a; R.case = case; R.W = float(W)
    R.T1 = T1; R.n0 = n1 + T1 - 1; R.kb = kf; R.step = q0
    nA, nB = R.n0 - T1 + 1, R.n0 + T1 - 1
    dmin = min(dA + 3 * t * nA, dA + 3 * t * nB); dmax = max(dA + 3 * t * nA, dA + 3 * t * nB)
    dm = min(dmin, 0); dp = max(dmax, 0)
    R.dm, R.dp = dm, dp
    length = M - (dp - dm) - 7
    if (length + 1) // 2 < T3: return None, 'T3 not reached (case %d): arc %d' % (case, length)
    R.arclen = length; R.T3 = T3
    R.z0 = (sig - dm + 4 + T3 - 1) % M
    k0 = kf + q0 * R.n0
    eta0, rho0 = divmod(3 * dg.y * k0 + dg.c, M)
    R.c0 = eta0 % 3; R.rho0 = rho0; R.fl = eta0 // 3 - a * R.n0
    dcen = dA + 3 * t * R.n0
    num = dcen - (M * (R.c0 - rhoS - 1) + rho0 + sig)
    assert num % (3 * M) == 0
    R.delta = num // (3 * M)
    assert R.delta in (-1, 0, 1)
    R.T2 = T2; R.p0 = pfirst + T2 - 1; R.pb = 0; R.pstep = 1; R.ub = u0; R.s = dg.sp; R.inv_s = dg.inv_sp
    R.rhoS = rhoS; R.sig = sig; R.g = 3
    yy = dg.y; cc = dg.c
    R.Q = lambda n: (3 * yy * ((kf + q0 * n) * (kf + q0 * n - 1) // 2) + cc * (kf + q0 * n) + a * n + R.fl) % M
    R.cube_true = lambda n: cube_digit(dg.b, dg.x, kf + q0 * n)
    R.sq_true = lambda pp: dg.sq_true(end, pp)
    R.kpos = lambda n: kf + q0 * n
    R.ppos = lambda pp: pp
    R.M = M
    R.shift = R.delta                       # u = z - shift
    return R, case


def _lin_range(d0, step, lo, hi, N):
    """the integers n in [0, N) with lo <= d0 + step*n <= hi (lo, hi rationals, step != 0): (n1, n2) or None."""
    from math import floor as fl, ceil as ce
    if step > 0:
        n1 = ce(Fraction(lo - d0) / step); n2 = fl(Fraction(hi - d0) / step)
    else:
        n1 = ce(Fraction(hi - d0) / step); n2 = fl(Fraction(lo - d0) / step)
    n1 = max(int(n1), 0); n2 = min(int(n2), N - 1)
    if n1 > n2: return None
    return n1, n2


def predicted_digit(R, z):
    """The digit that the matched-arc lemma assigns to a cube position of the rectangle whose polynomial value is z
    (z not among the excluded residues): g (z - shift) + rho_S + [z - shift >= sigma*]."""
    u = z - R.shift
    return R.g * u + R.rhoS + (1 if u >= R.sig else 0)


def lemmaR_count(R, verify=True):
    """The weighted count of Lemma R on the rectangle and its solutions.  With verify: for every solution with
    2 <= z <= M - 3 the real digits (big integers, definitions) are compared with each other and with the
    predicted digit.  Returns (C, nsol, bad, nexc, first): bad = solutions that are not real collisions,
    nexc = solutions with z in {0, 1, M-2, M-1}, first = (k, p) of one real collision or None."""
    M = R.M
    total = 0; nsol = 0; bad = 0; nexc = 0; first = None
    lo = R.p0 - R.T2 + 1; hi = R.p0 + R.T2 - 1
    for n in range(R.n0 - R.T1 + 1, R.n0 + R.T1):
        z = R.Q(n)
        dz = (z - R.z0) % M
        if dz > M // 2: dz -= M
        if abs(dz) >= R.T3: continue
        pp = (z - R.shift - R.ub) * R.inv_s % M
        if pp < lo: pp += M * ((lo - pp + M - 1) // M)
        if pp > hi: continue
        total += (R.T1 - abs(n - R.n0)) * (R.T3 - abs(dz)) * (R.T2 - abs(pp - R.p0)); nsol += 1
        if z in (0, 1, M - 2, M - 1):
            nexc += 1; continue
        if verify:
            dcube = R.cube_true(n); dsq = R.sq_true(R.ppos(pp))
            if dcube != dsq or dcube != predicted_digit(R, z): bad += 1
            elif first is None: first = (R.kpos(n), R.ppos(pp))
    return total, nsol, bad, nexc, first


def S2_exact(R):
    """sum_p w2(p) w3(u_p + shift), by running over the arc."""
    M = R.M
    tot = 0
    lo = R.p0 - R.T2 + 1; hi = R.p0 + R.T2 - 1
    p = (R.z0 - (R.T3 - 1) - R.shift - R.ub) * R.inv_s % M
    for i in range(-(R.T3 - 1), R.T3):
        q = p
        if q < lo: q += M * ((lo - q + M - 1) // M)
        if q <= hi:
            tot += (R.T3 - abs(i)) * (R.T2 - abs(q - R.p0))
        p += R.inv_s
        if p >= M: p -= M
    return tot


def matched_ok3(dg, R, samples, rng):
    """Lemma 3 on the rectangle: for n in the window and z in the arc (z = Q(n) NOT required), 2 <= z <= M - 3, the
    digit that position k would have if Q(n) = z, namely 3z + c0 + e_n + gamma (exact carry), equals predicted_digit."""
    M = dg.M; y = dg.y
    pts = []
    for n in (R.n0 - R.T1 + 1, R.n0 + R.T1 - 1, R.n0):
        for i in (-(R.T3 - 1), R.T3 - 1, 0):
            pts.append((n, (R.z0 + i) % M))
    for _ in range(samples):
        pts.append((rng.randrange(R.n0 - R.T1 + 1, R.n0 + R.T1), (R.z0 + rng.randrange(-(R.T3 - 1), R.T3)) % M))
    for n, z in pts:
        if z < 2 or z > M - 3: continue
        e, rho = divmod(R.rho0 + 3 * R.t * (n - R.n0), M)
        iota = 3 * z + R.c0 + e
        if not (0 <= iota < 3 * M): return False
        om = Fraction(rho, M) + Fraction(y, M * M)
        gam = 1 if om + (iota + om) / (3 * M) >= 1 else 0
        if iota + gam != predicted_digit(R, z): return False
    return True


def nu_profile(M, s, Rmax):
    """|centred residue of r s mod M| for r = 1..Rmax."""
    return [abs(cres(r * s, M)) for r in range(1, Rmax + 1)]


def fejer_c(T, r, M):
    x = r % M
    if x == 0: return 1.0
    return (sin(pi * r * T / M) / (T * sin(pi * r / M))) ** 2


def epsS_bound(M, T2, T3, prof):
    """Lemma 6 with the true sizes and a profile prof[r-1] <= |nu_M(r)|, r = 1..len(prof)."""
    Rcut = len(prof)
    tot = 0.0
    for r in range(1, Rcut + 1):
        nu = prof[r - 1]
        f = min(1.0, (1.0 / (T2 * sin(pi * nu / M))) ** 2) if nu > 0 else 1.0
        tot += 2 * fejer_c(T3, r, M) * f
    tail = (M - T2) / (T2 * T3 * T3 * sin(pi * (Rcut + 1) / M) ** 2)
    return tot + tail

# ------------------------------------------------------------------------------------------------ part A1: 3 !| x, (1; tau)
class Dig1:
    """A digit x, 3 !| x, M !| x, of the base b = 3M + 1: X = x^3 = P m + tau (tau the centred residue)."""
    def __init__(self, M, x, E):
        assert x % 3 and 0 < x < 3 * M and x % M
        self.M = M; self.m = m = 3 * M; self.b = m + 1; self.x = x; self.E = E
        X = x ** 3
        self.tau = cres(X, m); self.P = (X - self.tau) // m
        self.q2, self.s = divmod(x * x, m)
        self.sM = self.s % M
        self.inv_sM = pow(self.sM, -1, M)

    def eta_rho(self, k):
        return divmod(self.tau * k + self.P, self.m)

    def cube_form(self, k):
        """(iota_k, Lambda_k, D): iota = (tau C(k,2) + P k + eta_k) mod m, D = the digit by the exact carry rule
        (PROOF Lemma 1_1), valid when omega_k >= 0."""
        m = self.m
        eta, rho = divmod(self.tau * k + self.P, m)
        iota = (self.tau * (k * (k - 1) // 2) + self.P * k + eta) % m
        om = Fraction(rho, m) + Fraction(self.tau, m * m)
        if om < 0: return iota, m - rho, None
        gam = 1 if om + (iota + om) / m >= 1 else 0
        return iota, m - rho, iota + gam

    def sq_params(self, end):
        """(sigma*, n0, first, last): N_p = (n0 + p s) mod m, y_p = N_p + [N_p >= sigma*]."""
        m = self.m
        if end == 'low':
            return self.s, (self.s - self.q2 - 1) % m, 2, self.E - 1
        return m - self.s, (self.q2 - self.s) % m, 2, self.E - 3

    def sq_form(self, end, p):
        sig, n0, _, _ = self.sq_params(end)
        N = (n0 + p * self.s) % self.m
        return N, N + (1 if N >= sig else 0)

    def sq_true(self, end, p):
        return sq_low(self.b, self.x, p) if end == 'low' else sq_high(self.b, self.x, p)

    def cube_range(self, end):
        return (-self.E, -1) if end == 'low' else (2, self.E - 5)


def proof_sizes1(tau, M, lam, lam3, E):
    at = abs(tau)
    c1 = int(math.floor(Fraction(lam).limit_denominator(10 ** 12) * 3 * M / at))
    T1 = (c1 // 3 + 1) // 2
    T3 = int(math.floor((lam3 * M - 3) / 2))
    T20 = (E - 3) // 2
    T2 = ((2 * T20 - 1) // 3 + 1) // 2
    return c1, T1, T2, T3


def proof_rectangle1(dg, end, lam, lam3):
    """The rectangle of Lemma 4_1 (3 !| x, class (1; tau)): a window of c1 consecutive cube positions with drift lam,
    its positions = k0 (mod 3), the arc of Lemma 3_1 restricted to z = rho (mod 3), the square positions = pbar (mod 3).
    Returns (Rect, case) or (None, reason)."""
    M = dg.M; m = dg.m; tau = dg.tau; at = abs(tau)
    klo, khi = dg.cube_range(end)
    N0 = khi - klo + 1
    sig, n0, pfirst, plast = dg.sq_params(end)
    c1, T1, T2, T3 = proof_sizes1(tau, M, lam, lam3, dg.E)
    flam = Fraction(lam).limit_denominator(10 ** 12)
    G0 = cres(tau * klo + dg.P + sig - m, m)
    trav = []
    for Lf in (-2, -1, 0, 1, 2):
        dA = G0 - m * Lf; dB = dA + tau * (N0 - 1)
        trav.append((Fraction(min(dA, dB), m), Fraction(max(dA, dB), m), dA))
    case = None; pick = None
    for lo, hi, dA in trav:
        if lo <= 0 <= hi:
            al = max(lo, -flam); be = al + flam
            if be > hi: continue
            case = 1; pick = (dA, al, be); break
    if pick is None:
        pos = [(lo, dA) for lo, hi, dA in trav if lo > 0]
        neg = [(-hi, dA) for lo, hi, dA in trav if hi < 0]
        a1 = min(pos) if pos else None; a2 = min(neg) if neg else None
        if a1 is not None and (a2 is None or a1[0] <= a2[0]):
            case = 2; pick = (a1[1], a1[0], a1[0] + flam)
        else:
            case = 3; pick = (a2[1], -a2[0] - flam, -a2[0])
    dA, al, be = pick
    W = max(be, 0) - min(al, 0)
    ns = _lin_range(dA, tau, al * m, be * m, N0)
    if ns is None: return None, 'empty window'
    n1, n2 = ns
    if n2 - n1 + 1 < c1: return None, 'c1 not reached (case %d): %d < %d' % (case, n2 - n1 + 1, c1)
    n2 = n1 + c1 - 1
    # sublattice: the positions k = klo + n, n1 <= n <= n2, with k = klo + n1 (mod 3)
    cnt = (n2 - n1) // 3 + 1
    if (cnt + 1) // 2 < T1: return None, 'T1 not reached'
    kf = klo + n1                                  # positions kf + 3 n, 0 <= n < cnt
    R = Rect(); R.end = end; R.t = tau; R.case = case; R.W = float(W); R.q0 = 1
    R.T1 = T1; R.n0 = (cnt + 1) // 2 - 1; R.kb = kf; R.step = 3
    nA, nB = R.n0 - T1 + 1, R.n0 + T1 - 1
    dvals = [dA + tau * (n1 + 3 * nA), dA + tau * (n1 + 3 * nB)]
    dm = min(min(dvals), 0); dp = max(max(dvals), 0)
    R.dm, R.dp = dm, dp
    length = m - (dp - dm) - 7
    k0 = kf + 3 * R.n0
    eta0, rho0 = divmod(tau * k0 + dg.P, m)
    dcen = dA + tau * (n1 + 3 * R.n0)
    num = dcen - (rho0 + sig - m)
    assert num % m == 0
    delta = num // m
    assert delta in (-1, 0, 1)
    R.delta = delta; R.eta0 = eta0; R.rho0 = rho0
    Q0 = lambda k: tau * (k * (k - 1) // 2) + dg.P * k + eta0
    rr = Q0(k0) % 3
    R.rr = rr
    # the arc: z = z1 + i (mod m), 0 <= i <= length - 1, z1 = sigma* - dm + 4; those with z = rr (mod 3)
    z1 = (sig - dm + 4) % m
    off = (rr - z1) % 3
    cz = (length - 1 - off) // 3 + 1 if length - 1 >= off else 0
    if (cz + 1) // 2 < T3: return None, 'T3 not reached (case %d): %d < %d' % (case, (cz + 1) // 2, T3)
    zfirst = ((z1 + off) % m - rr) // 3                    # z' of the first element
    R.T3 = T3; R.arclen = cz
    R.z0 = (zfirst + T3 - 1) % M
    R.Q = lambda n: ((Q0(kf + 3 * n) - rr) // 3) % M
    # squares: N_p = z - delta = 3 (z' + dprime) + rd
    dprime, rd = divmod(rr - delta, 3)
    s = dg.s
    pbar = (rd - n0) * pow(s % 3, -1, 3) % 3
    pb = pfirst + ((pbar - pfirst) % 3)
    T20 = (dg.E - 3) // 2
    cp = (2 * T20 - pb) // 3 + 1
    if (cp + 1) // 2 < T2: return None, 'T2 not reached'
    A0, chk = divmod(n0 + pb * s, 3)
    assert chk == rd
    R.T2 = T2; R.p0 = T2 - 1; R.pb = pb; R.pstep = 3; R.ub = A0 % M; R.s = dg.sM; R.inv_s = dg.inv_sM
    R.shift = -dprime                              # u = z' + dprime
    R.g = 3; R.rhoS = rd; R.M = M
    # predicted digit in terms of z' : N = 3 (z' + dprime) + rd = z - delta; digit N + [N >= sigma*]
    R.sig_m = sig
    R.cube_true = lambda n: cube_digit(dg.b, dg.x, kf + 3 * n)
    R.sq_true = lambda pp: dg.sq_true(end, pp)
    R.kpos = lambda n: kf + 3 * n
    R.ppos = lambda pq: pb + 3 * pq
    R.sig = None
    return R, case


def predicted_digit1(R, zp):
    """digit of Lemma 3_1 for the sublattice value z' : N = 3 (z' - shift) + rd, digit N + [N >= sigma*]."""
    N = 3 * (zp - R.shift) + R.rhoS
    return N + (1 if N >= R.sig_m else 0)


def lemmaR_count1(R, verify=True):
    """as lemmaR_count, for the rectangles of part A1 (excluded residues: z' in {0, M-1})."""
    M = R.M
    total = 0; nsol = 0; bad = 0; nexc = 0; first = None
    lo = R.p0 - R.T2 + 1; hi = R.p0 + R.T2 - 1
    for n in range(R.n0 - R.T1 + 1, R.n0 + R.T1):
        z = R.Q(n)
        dz = (z - R.z0) % M
        if dz > M // 2: dz -= M
        if abs(dz) >= R.T3: continue
        pp = (z - R.shift - R.ub) * R.inv_s % M
        if pp < lo: pp += M * ((lo - pp + M - 1) // M)
        if pp > hi: continue
        total += (R.T1 - abs(n - R.n0)) * (R.T3 - abs(dz)) * (R.T2 - abs(pp - R.p0)); nsol += 1
        if z in (0, M - 1):
            nexc += 1; continue
        if verify:
            dcube = R.cube_true(n); dsq = R.sq_true(R.ppos(pp))
            if dcube != dsq or dcube != predicted_digit1(R, z): bad += 1
            elif first is None: first = (R.kpos(n), R.ppos(pp))
    return total, nsol, bad, nexc, first

# ------------------------------------------------------------------------------------------------ part D: the middle
TS = 6                    # S(m) = digits x = 3x' with 3x'^3 = t (mod M), 1 <= |t| <= TS
H_D = 360                 # d_j(X7) >= 360 = 9 * 40 for generic pairs of S

def heights_D(tS=TS, H=H_D):
    """27 j^3 t_a^2 t_c = (eta + 2 j t_a)^3 (mod M), 1 <= j <= 5, |eta| <= H/9 - 1, |t| <= tS: the two sides are at
    most 27*125*tS^3 and (H/9 - 1 + 10 tS)^3 in absolute value; returns their sum."""
    return 27 * 125 * tS ** 3 + (H // 9 - 1 + 10 * tS) ** 3

def cube_pairs(tS=TS):
    """the pairs (t_a, t_c), 1 <= |t| <= tS, for which t_a^2 t_c is the cube of an integer."""
    out = []
    for ta in range(-tS, tS + 1):
        for tc in range(-tS, tS + 1):
            if ta == 0 or tc == 0: continue
            v = ta * ta * tc
            e = round(abs(v) ** (1.0 / 3))
            if any((e + d) ** 3 == abs(v) for d in (-1, 0, 1)): out.append((ta, tc))
    return out

def E_mid(m, th=0.07):
    """E(theta, 3, m) of XII-8 Lemma 5(a): 8 sqrt(m/3)(m+1)/((theta m - 4)((m+1)/5 - theta m - 4)); decreasing in m."""
    return 8 * sqrt(m / 3.0) * (m + 1) / ((th * m - 4) * ((m + 1) / 5.0 - th * m - 4))

def boundD_generic(M0, H=H_D, th=0.07):
    """uniform bound (M >= M0) of Phi of XII-8 Theorem 2 for a pair with d_j(X) >= H (1 <= j <= 5), w >= th m."""
    m0 = 3 * M0; b0 = m0 + 1
    cG = 3.0 / (th - 5.0 / m0)
    return (2.5 + 12.0 / b0) * (cG / H) ** 2 + E_mid(m0, th) + 3 * pi * pi / (4 * b0 ** 3), cG

def sup_sinc2(lo, hi, step=1e-5):
    """upper bound of sinc^2 on [lo, hi]: grid plus the Lipschitz term (|d sinc^2/du| <= pi)."""
    n = int((hi - lo) / step) + 1
    mx = 0.0
    for i in range(n + 1):
        u = lo + (hi - lo) * i / n
        mx = max(mx, sinc(u) ** 2)
    return mx + pi * (hi - lo) / n

def boundD_family(M0, t, th=0.07):
    """uniform bound (M >= M0, every split with th m <= w <= L/2) of Phi for the family a + c = m in the class
    (1; +-t), segment X5 (u >= v) or X3 (u < v): the phase is 10 j |t|/M, T1 in [(th m - 4)/2, (m + 5)/20]."""
    m0 = 3 * M0; b0 = m0 + 1; at = abs(t)
    res = 0.0
    for j in range(1, 6):
        lo = 30.0 * j * at * (th / 2 - 2.0 / m0)
        hi = 30.0 * j * at * (0.05 + 0.25 / m0)
        res += wbar(j, b0) * sup_sinc2(lo, hi) * kappa(10.0 * j * at / M0)
    return res + E_mid(m0, th) + 3 * pi * pi / (4 * b0 ** 3), res

def d_j(X, j, m, Gc=3):
    """distance from j X to the nearest multiple of G m."""
    r = (j * X) % (Gc * m)
    return min(r, Gc * m - r)

def Phi_exact(b, a, c, u, v, seg):
    """Phi of XII-8 Theorem 2 for the word [a]^u [c]^v (G = 3), designated segment seg in ('X1','X3','X5','X7')."""
    m = b - 1; M = m // 3
    w = min(u, v); W = u + v - w
    T1 = (w - 3) // 2; T2 = (W - 3) // 2; n2 = (T2 + 1) // 2
    X = {'X1': 3 * a * c * c - 2 * c ** 3, 'X7': 3 * a * a * c - 2 * a ** 3,
         'X5': a ** 3 + 3 * a * c * c - 6 * a * a * c, 'X3': c ** 3 - 6 * a * c * c + 3 * a * a * c}[seg]
    if X % M == 0: return 9.9
    d = gcd(X, m)
    res = 0.0
    for j in range(1, 6):
        num = (j * X) % (3 * m)
        res += 2 * Ftr(j * M / b) * DT(T1, num / (3.0 * m))
    return res + sqrt(m / d) / T1 * (b / n2 - 0.5) + 3 * pi * pi / (4 * b ** 3)

# ------------------------------------------------------------------------------------------------ Lemma E (special digits)
def isqrt(n):
    return math.isqrt(n)

def lemmaE_m2_high(m):
    """x = m - 2, m odd: (k, j, digit): cube position k (digit k+1 of (x/m)^3) and square digit j with the same value."""
    R = isqrt((m + 3) // 2)
    while 2 * R * R > m + 3: R -= 1
    r = R - 1
    a = 2 * m + 10 - 4 * r * r
    return r + 2, a // 4 + 2, a

def lemmaE_m2_low(m):
    """x = m - 2: (k, p, digit): cube position k <= -1 (digit -k-1 of the b-adic -x^3/m^3) and square position p."""
    r = isqrt((m - 3) // 2)
    while 2 * r * r > m - 3: r -= 1
    a = 2 * m + 10 - 4 * r * r
    return -(r - 2), a // 4 - 2, a

def lemmaE_m3_high(m):
    """x = m - 3, m = 3M, M = +-1 mod 3."""
    M = m // 3
    n = 1 if M % 3 == 1 else 2
    k = isqrt(2 * (n * m + 17) // 27) + 2
    while 27 * (k * (k - 1) // 2) > n * m + 17: k -= 1
    a = n * m - 27 * (k * (k - 1) // 2) + 27 * k - 9
    return k, (a + 15) // 9, a

def lemmaE_m3_low(m):
    M = m // 3
    n = 2 if M % 3 == 1 else 1
    # Psi(kap) = 27 kap (kap + 3)/2 + 9 <= n m - 33
    kap = isqrt(2 * n * m // 27) + 2
    while 27 * kap * (kap + 3) // 2 + 9 > n * m - 33: kap -= 1
    a = n * m - (27 * kap * (kap + 3) // 2 + 9)
    return -kap, (a - 15) // 9, a

# ------------------------------------------------------------------------------------------------ fixed parameters
ALPHA_NUM, ALPHA_DEN = 7, 100          # the bar: ends < ceil(7m/100)
ALPHA = ALPHA_NUM / ALPHA_DEN
BETA_NUM, BETA_DEN = 13, 100           # (S1) for the digits of S: ends < ceil(13m/100)
BETA = BETA_NUM / BETA_DEN
R0_V = 24
C_V = 1600
# profile of Theorem B (Lemma V): N_r = max(3, ceil(1600 sqrt(w_r))), w_r = max_j (cbar_j(r) + cbar_j(-r)); fixed integers
PROFILE_V = (2085, 1619, 1405, 994, 510, 290, 230, 174, 143, 121, 102, 91, 79, 72, 64, 59, 54, 50, 46, 43, 40, 38, 36, 34)
N_A1, R_A1 = 100, 60
def profile_V():
    return list(PROFILE_V)
def profile_A1():
    """profile of Theorem A1 (Lemma 6 on the sublattices): |nu_M(r)| >= 100 for r <= 60"""
    return [N_A1] * R_A1
def profile_all():
    """the profile P* = max of the two: every digit with |nu_M(r)| >= P*_r (r <= 60) satisfies both."""
    pv = profile_V()
    return [max(pv[r - 1] if r <= R0_V else 0, N_A1) for r in range(1, R_A1 + 1)]
TAU_SMALL = 22        # the classes (1; tau), |tau| <= 22, are treated one by one

def Mcert(tau, lo=5333334):
    """least M0 >= lo at which the uniform bound of (W) for a digit with centred cube residue tau is < 1/2."""
    prof = profile_V()
    def ok(M):
        r = certU3(M, ALPHA, R0_V, prof)
        return r is not None and r[0] + r[1] * DbarU(tau, M, ALPHA) + r[2] < 0.5
    return least(ok, lo)

def Mexact1(tau, lo=1000000):
    pA = profile_A1()
    return least(lambda M: thrA1_holds(tau, M, ALPHA, pA)[0], lo)

M3 = 44184955         # thresholds.out section 5 (asserted there by thresholds.py and in check.py)
M_T3 = 7875024
M_D = 2000000
M0_LIST = 3700000

# ------------------------------------------------------------------------------------------------ per-base Lemma V
class VBound3:
    """Lemma V for one base m = 3M and one end bound E: the exact discrete transforms c(r - j') for |r| <= R0, the
    tails beyond R0 summed to Rsum and bounded by 10/(Rsum-2)^2 beyond (c <= env, Lemma 8(c)), for the two Hann
    windows (a: on [theta, m), b: on [0, theta)), theta = (m+1)/2."""
    def __init__(self, M, E, R0, Rsum=1500):
        self.M = M; self.m = m = 3 * M; self.b = m + 1; self.R0 = R0
        self.E = E; self.T = (E - 5) // 2
        theta = (m + 1) // 2
        self.theta = theta
        self.ell = {'a': m - theta, 'b': theta}
        self.jp = [j * M / (m + 1) for j in range(6)]
        self.c = {}; self.tail = {}; self.c2 = {}; self.tail2 = {}
        for seq in ('a', 'b'):
            ell = self.ell[seq]
            for j in range(6):
                jp = self.jp[j]
                self.c[seq, j] = [(c_hann(r - jp, m, ell), c_hann(-r - jp, m, ell)) for r in range(0, R0 + 1)]
                t = 0.0
                for r in range(R0 + 1, Rsum + 1):
                    t += c_hann(r - jp, m, ell) + c_hann(-r - jp, m, ell)
                self.tail[seq, j] = t + 10.0 / (Rsum - 2.0) ** 2
            self.c2[seq] = [c_hann2(r, m, ell) for r in range(0, R0 + 1)]
            t = 0.0
            for r in range(R0 + 1, Rsum + 1): t += 2 * c_hann2(r, m, ell)
            self.tail2[seq] = t + 40.0 / (Rsum - 2.0) ** 2

    def err(self, seq, j, prof):
        """Lemma 9 / 9': j = 0 the mass; 3 !| j the whole sum; j = 3 the part beyond the main term c(-j')
        (all relative to T ell/(2m))."""
        m = self.m; T = self.T
        tot = self.tail[seq, j]
        cs = self.c[seq, j]
        if j % 3: tot += K0 * cs[0][0] / T
        for r in range(1, self.R0 + 1):
            nu = prof[r - 1]
            f = min(1.0, m / (2.0 * T * nu)) if nu > 0 else 1.0
            tot += (cs[r][0] + cs[r][1]) * f
        return tot

    def err2(self, seq, prof):
        m = self.m; T = self.T
        tot = self.tail2[seq]
        for r in range(1, self.R0 + 1):
            nu = prof[r - 1]
            f = min(1.0, m / (2.0 * T * nu)) if nu > 0 else 1.0
            tot += 2 * self.c2[seq][r] * f
        return tot

    def pieces(self, prof):
        """(res124, c3, nonres, e0a, e0b) of (W) for this base: as certU3, with the exact T and transforms."""
        m = self.m; b = self.b; T = self.T; M = self.M
        e0a = self.err('a', 0, prof); e0b = self.err('b', 0, prof)
        if e0a >= 1 or e0b >= 1: return None
        e2a = self.err2('a', prof); e2b = self.err2('b', prof)
        res = 0.0
        for j in (1, 2, 4, 5):
            Pj = min(1.0, self.err('a', j, prof) / (1 - e0a))
            Qj = min(1.0, self.err('b', j, prof) / (1 - e0b))
            res += 2 * Ftr(j * M / b) / sqrt(3) * (1 + 18.0 / T ** 2) * Pj * Qj
        P3 = min(1.0, (self.c['a', 3][0][0] + self.err('a', 3, prof)) / (1 - e0a))
        Q3 = min(1.0, (self.c['b', 3][0][0] + self.err('b', 3, prof)) / (1 - e0b))
        c3 = 2 * Ftr(3 * M / b) * P3 * Q3
        norm = b * (m / T) * 1.5 / sqrt(self.ell['a'] * self.ell['b']) * sqrt((1 + e2a) * (1 + e2b)) / ((1 - e0a) * (1 - e0b))
        nonres = sqrt(m) / T * (norm - 0.5) + 3 * pi * pi / (4 * b ** 3)
        return (res, c3, nonres, e0a, e0b)
