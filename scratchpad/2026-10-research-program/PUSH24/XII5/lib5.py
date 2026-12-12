"""Shared exact routines for XII-5 (digit formulas, ends, the probe sieve, class membership, constants).

Everything is integer or Fraction arithmetic except the Fourier quantities (floats, double precision).
Standard library only.
"""
from math import gcd, isqrt, sin, pi, sqrt, asin, ceil, floor

# ---------------------------------------------------------------- exact ends (C12 definitions, own implementation)

def J_exact(b, c, L):
    """Low end: largest v <= L-1 with the low v digits of c^2/m^2 and -c^3/m^3 (b-adic) 2v distinct values."""
    c2 = c * c; c3 = c2 * c; k2 = k3 = 0; seen = set(); v = 0
    for j in range(L - 1):
        t = c2 * (j + 1) + k2; s = t % b; k2 = t // b              # 1/m^2 = sum (j+1) b^j  (b-adic)
        t = c3 * ((j + 1) * (j + 2) // 2) + k3; q = t % b; k3 = t // b   # -1/m^3 = sum C(j+2,2) b^j
        if s == q or s in seen or q in seen:
            break
        seen.add(s); seen.add(q); v = j + 1
    return v


def high_digits(b, a, n2, n3):
    """First n2 digits after the point of (a/m)^2 and first n3 of (a/m)^3 (long division)."""
    m = b - 1; m2 = m * m; m3 = m2 * m
    r = a * a; S = []
    for _ in range(n2):
        r *= b; S.append(r // m2); r %= m2
    r = a ** 3; C = []
    for _ in range(n3):
        r *= b; C.append(r // m3); r %= m3
    return S, C


def K_exact(b, a, L):
    """High end K(a) (C12): forced digits z2+1..u-3 of (a/m)^2 and z3+1..u-4 of (a/m)^3 distinct; K>=7 by convention."""
    m = b - 1
    if a == m:
        return min(2, L - 1)
    if L - 1 < 8:
        return L - 1
    S, C = high_digits(b, a, L + 2, L + 2)
    z2 = 0
    while S[z2] == 0: z2 += 1
    z3 = 0
    while C[z3] == 0: z3 += 1
    # digits are 1-indexed: S[j-1] is digit j.  For u: square digits j = z2+1..u-3, cube j = z3+1..u-4.
    u = 7
    vals = S[z2:4] + C[z3:3]          # u = 7: square j<=4, cube j<=3
    if len(vals) != len(set(vals)):
        return 7
    seen = set(vals)
    u = 7
    while u + 1 <= L - 1:
        u1 = u + 1
        d1 = S[u1 - 3 - 1]; d2 = C[u1 - 4 - 1]
        if d1 in seen or d2 in seen or d1 == d2:
            break
        seen.add(d1); seen.add(d2); u = u1
    return u


# ---------------------------------------------------------------- closed forms used by the proof

def cube_phase_num(m, X, k):
    """Numerator R in [0, m^3) of {F(k)/m}, F(k) = X C(k,2) + Xk/m + X/m^2 (Lemma N of XII2/PROOF.md)."""
    m3 = m ** 3
    return (X * ((k * (k - 1) // 2) * m * m + k * m + 1)) % m3


def cube_digit(b, X, k):
    m = b - 1
    return (b * cube_phase_num(m, X, k)) // (m ** 3)


def low_square(b, x):
    """(A, l1, s): for k >= 1 the low square digit is y_k = (A + l_k) mod b with l_k = (l1 + (k-1)s) mod m in [0,m)."""
    m = b - 1; c2 = x * x; q2, s = divmod(c2, m)
    # y = B + [B >= s], B = (s(k+1) - q2 - 1) mod m ; l = (B - s) mod m = (sk - q2 - 1) mod m ; A = s + 1
    return (s + 1) % b, (s - q2 - 1) % m, s


def high_square(b, x):
    """(A, l1, s): digit j >= 1 of (x/m)^2 is (A + l_j) mod b with l_j = (l1 + (j-1)s) mod m, A = -s."""
    m = b - 1; q, s = divmod(x * x, m)
    # y = N + [N >= m-s], N = (q + (j-1)s) mod m ; l = (N + s) mod m ; y = l - s (mod b)
    return (-s) % b, (q + s) % m, s


# ---------------------------------------------------------------- probe sieve: is end >= E0 ?

def sieve_low(b, x, E0):
    """False if a collision among low positions 0..E0-1 is exhibited (so J(x) < E0); True = undecided (run J_exact)."""
    m = b - 1; m3 = m ** 3
    A, l1, s = low_square(b, x)
    g = gcd(s, m); M = m // g
    if M < E0 - 1:
        return False                    # square AP l_1..l_{E0-1} repeats
    sg = s // g
    inv = pow(sg, -1, M) if M > 1 else 0
    y0 = (x * x) % b                    # low square digit 0 (m^2 = 1 mod b)
    X = x ** 3
    # cube digit at low position j is floor(b {F(-j-1)/m}); walk k = -1, -2, ...
    k = -1
    R = cube_phase_num(m, X, k)
    for j in range(E0):
        c = (b * R) // m3
        if c == y0:
            return False
        l = (c - A) % b
        if l != m:
            dl = l - l1
            if dl % g == 0:
                kk = 1 + ((dl // g) * inv) % M
                if 2 <= kk < E0:            # position 1 may carry (+1) when b | x^2: never used
                    return False
        # step k -> k-1 : N(k-1) - N(k) = -X((k-1) m^2 + m)
        R = (R - X * ((k - 1) * m * m + m)) % m3
        k -= 1
    return True


def sieve_high(b, x, E0):
    """False if a collision among the forced high digits for u = E0 is exhibited (so K(x) < E0); True = undecided."""
    m = b - 1; m3 = m ** 3
    if x == m:
        return False
    A, l1, s = high_square(b, x)
    if s == 0:
        return False
    g = gcd(s, m); M = m // g
    # square digit positions j = z2+1..E0-3 (at least E0-4 of them), z2 <= 1
    sq_n = E0 - 4
    if M < sq_n:
        return False
    # leading zeros
    S, C = high_digits(b, x, 3, 4)
    z2 = 0
    while S[z2] == 0: z2 += 1
    z3 = 0
    while C[z3] == 0: z3 += 1
    jlo2, jhi2 = z2 + 1, E0 - 3
    jlo3, jhi3 = z3 + 1, E0 - 4
    inv = pow(s // g, -1, M) if M > 1 else 0
    X = x ** 3
    k = jlo3 - 1                        # cube digit j = floor(b {F(j-1)/m})
    R = cube_phase_num(m, X, k)
    for j in range(jlo3, jhi3 + 1):
        c = (b * R) // m3
        l = (c - A) % b
        if l != m:
            dl = l - l1
            if dl % g == 0:
                jj = 1 + ((dl // g) * inv) % M          # the unique j' in [1, M] with square digit c
                if jlo2 <= jj <= jhi2:
                    return False
        R = (R + X * (k * m * m + m)) % m3              # N(k+1) - N(k) = X(k m^2 + m)
        k += 1
    return True


# ---------------------------------------------------------------- the minorant

def Fhat(t):
    t = abs(t)
    if t >= 2:
        return 0.0
    return (2 - t + sin(pi * t) / pi) / 4


def f_minorant(z):
    if abs(z) < 1e-12:
        return 1.0
    if abs(abs(z) - 0.5) < 1e-12:
        return 0.0
    s = sin(2 * pi * z) / (2 * pi * z)
    return s * s / (1 - 4 * z * z)


# ---------------------------------------------------------------- constants of the lemma

def tlow(alpha, m):
    return (alpha * m - 6) / 2


def Phi_ok(alpha, m):
    """Sufficient threshold condition sqrt(m) (4b - t) < t^2 (1 - 16/b^3), t = (alpha m - 6)/2 <= T."""
    b = m + 1; t = tlow(alpha, m)
    if t <= 0:
        return False
    return sqrt(m) * (4 * b - t) < t * t * (1 - 16 / b ** 3)


def B1(alpha):
    lo, hi = 10, 10
    while not Phi_ok(alpha, hi):
        hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if Phi_ok(alpha, mid):
            hi = mid
        else:
            lo = mid
    return hi


def delta_t(alpha, m):
    b = m + 1; t = tlow(alpha, m)
    return (0.5 - 8 / b ** 3) / (2 * b / t - 0.5)


def Bfun(T, r):
    return (1 + r * r / (4 * T * T)) / sqrt(r)


def constants(alpha, m=None):
    """(B1, R, H, u_max): R = least integer with B_t(R) < delta_t at m = B1; H = Y/(pi sqrt(delta) sqrt(1-u^2))."""
    if m is None:
        m = B1(alpha)
    t = tlow(alpha, m); dl = delta_t(alpha, m)
    R = 1
    lo, hi = 1, int(t)
    # B_t decreasing on [1, t); find least R with B_t(R) < delta
    if Bfun(t, hi - 1) >= dl:
        raise ValueError("no R")
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if Bfun(t, mid) < dl:
            hi = mid
        else:
            lo = mid
    R = hi
    Y = m / t
    u = R ** 0.75 / (t * sqrt(dl))
    H = Y / (pi * sqrt(dl) * sqrt(1 - u * u))
    return m, R, H, u, dl


# ---------------------------------------------------------------- class membership

def divisors(n):
    ds = []
    i = 1
    while i * i <= n:
        if n % i == 0:
            ds.append(i)
            if i * i != n:
                ds.append(n // i)
        i += 1
    return sorted(ds)


def centered(v, mod):
    v %= mod
    return v - mod if 2 * v > mod else v


def class_witness(m, x, R, H, rmax=None):
    """Least r (then e0, p) with r | m/d, r < R, e0 | d, gcd(e0 r, X) = e0, 1 <= p < 2 e0 r, gcd(p, e0 r) = 1,
    |centered(p X + eta e0 m, e0 m)| <= H e0 r^(3/4) (eta = 0 for odd r, 1/2 for even r).  Returns
    (r, e0, p, q, tau) with q X = tau (mod m), or None."""
    X = x ** 3; d = gcd(X, m)
    if d == m:
        return None
    for r in divisors(m // d):
        if r >= R or (rmax is not None and r > rmax):
            break
        for e0 in divisors(d):
            l = e0 * r
            if gcd(l, X) != e0:
                continue
            mod = e0 * m
            bound = H * e0 * r ** 0.75
            half = (e0 * m) // 2 if r % 2 == 0 else 0
            for p in range(1, 2 * l):
                if gcd(p, l) != 1:
                    continue
                tp = centered(p * X + half, mod)
                if abs(tp) <= bound:
                    if r % 2 == 0:
                        return (r, e0, p, 2 * p, centered(2 * tp, m))
                    return (r, e0, p, p, centered(tp, m))
    return None
