# Independent end computations for the XII-5 check (written from the C12 / XII2 section 0 definitions).
# J(x): largest v <= L-1 such that the low v b-adic digits of x^2/m^2 and of -x^3/m^3 are 2v distinct values.
# K(x): largest u <= L-1 such that the forced digits (square digits z2+1..u-3, cube digits z3+1..u-4 after the
#       point of (x/m)^2, (x/m)^3; z2, z3 = leading zeros) are distinct; K >= 7 by convention.
import math


def badic_digits(N, Q, b, n):
    """first n b-adic digits of the rational N/Q (gcd(Q,b)=1), exact."""
    Qi = pow(Q, -1, b)
    out = []
    for _ in range(n):
        dgt = (N * Qi) % b
        out.append(dgt)
        N = (N - dgt * Q) // b
    return out


def frac_digits(N, Q, b, n):
    """first n digits after the point of N/Q (0 <= N < Q), long division."""
    out = []
    r = N
    for _ in range(n):
        r *= b
        out.append(r // Q)
        r %= Q
    return out


def J_exact(x, m, cap):
    b = m + 1
    # incremental: iterate digits
    Q2, Q3 = m * m, m ** 3
    i2, i3 = pow(Q2, -1, b), pow(Q3, -1, b)
    N2, N3 = x * x, -x ** 3
    seen = set()
    v = 0
    while v < cap:
        d2 = (N2 * i2) % b; N2 = (N2 - d2 * Q2) // b
        d3 = (N3 * i3) % b; N3 = (N3 - d3 * Q3) // b
        if d2 in seen or d3 in seen or d2 == d3:
            break
        seen.add(d2); seen.add(d3)
        v += 1
    return v


def K_exact(x, m, cap):
    b = m + 1
    Q2, Q3 = m * m, m ** 3
    # leading zeros
    r2, r3 = x * x, x ** 3
    sq = []  # sq[j-1] = digit j
    cu = []
    # generate lazily
    def gen(r, Q):
        while True:
            r *= b
            yield r // Q
            r %= Q
    g2, g3 = gen(r2, Q2), gen(r3, Q3)
    # find z2, z3
    z2 = 0
    first2 = []
    while True:
        dgt = next(g2); first2.append(dgt)
        if dgt != 0:
            break
        z2 += 1
    z3 = 0
    first3 = []
    while True:
        dgt = next(g3); first3.append(dgt)
        if dgt != 0:
            break
        z3 += 1
    sq = first2[:]  # digits 1..z2+1
    cu = first3[:]
    def sqd(j):
        while len(sq) < j:
            sq.append(next(g2))
        return sq[j - 1]
    def cud(j):
        while len(cu) < j:
            cu.append(next(g3))
        return cu[j - 1]
    seen = set()
    u = 0
    good = 0
    # u increments; at u the new square position u-3 (if > z2) and cube position u-4 (if > z3) join
    while u < cap:
        u += 1
        ok = True
        news = []
        if u - 3 >= z2 + 1:
            news.append(sqd(u - 3))
        if u - 4 >= z3 + 1:
            news.append(cud(u - 4))
        for dgt in news:
            if dgt in seen:
                ok = False
                break
            seen.add(dgt)
        if not ok:
            break
        good = u
    return max(7, good) if cap >= 7 else good, z2, z3


class Base:
    def __init__(self, m):
        self.m = m
        b = self.b = m + 1
        self.L = -(-b // 5)
        self.m2 = m * m
        self.m3 = m ** 3
        self.binv3 = pow(b, -1, self.m3)

    # ---- low end fast forms (validated against badic_digits in selftest) ----
    def low_square_setup(self, x):
        m, b = self.m, self.b
        R = self.m2 - x * x  # x^2/m^2 = 1 + (-R/m^2)
        R0, R1 = R % m, R // m
        # digits of -R/m^2 at position k: floor(b * rem_k / m^2), rem_k = R0 + m*((R1-(k+1)R0) mod m)
        # carry zone: digits of -R/m^2 equal to m at the bottom get zeroed, first non-m gets +1
        cz = 0
        while True:
            rem = R0 + m * ((R1 - (cz + 1) * R0) % m)
            if (b * rem) // self.m2 != m:
                break
            cz += 1
        return R0, R1, cz

    def low_square_digit(self, x, k, setup):
        R0, R1, cz = setup
        m, b = self.m, self.b
        rem = R0 + m * ((R1 - (k + 1) * R0) % m)
        dgt = (b * rem) // self.m2
        if k < cz:
            return 0
        if k == cz:
            return dgt + 1
        return dgt

    def low_cube_digit(self, x, j):
        rem = (x ** 3 * pow(self.binv3, j + 1, self.m3)) % self.m3
        # digit j of -X/m^3 = floor(b * {b^{-j-1} X / m^3})
        return (self.b * rem) // self.m3

    def high_square_digit(self, x, j):
        rem = (x * x * pow(self.b, j - 1, self.m2)) % self.m2
        return (self.b * rem) // self.m2

    def high_cube_digit(self, x, j):
        rem = (x ** 3 * pow(self.b, j - 1, self.m3)) % self.m3
        return (self.b * rem) // self.m3

    # ---- probes: True if the end could be >= E0 (no square-cube collision found in the window) ----
    def probe_low(self, x, E0):
        m, b, m2, m3 = self.m, self.b, self.m2, self.m3
        R0, R1, cz = self.low_square_setup(x)
        g = math.gcd(R0, m)
        per = m // g
        # square-square repeat within positions cz+1..E0-1
        if E0 - 1 - (cz + 1) + 1 > per:
            return False
        inv = pow(R0 // g, -1, per) if per > 1 else 0
        lo_k, hi_k = cz + 1, E0 - 1
        rem = (x ** 3 * self.binv3) % m3  # j = 0
        for j in range(E0):
            y = (b * rem) // m3
            rem = (rem * self.binv3) % m3
            # square positions k in [lo_k, hi_k] with digit y: rem_k in [ceil(y m2/b), ceil((y+1) m2/b))
            a = -(-y * m2 // b)
            c = -(-(y + 1) * m2 // b)
            r = a + ((R0 - a) % m)
            while r < c:
                i = (r - R0) // m
                rhs = (R1 - i) % m
                if rhs % g == 0:
                    if per == 1:
                        return False if hi_k >= lo_k else True
                    k1 = ((rhs // g) * inv) % per  # k+1 mod per
                    k = (k1 - 1) % per
                    # smallest k' >= lo_k with k' = k mod per
                    kk = lo_k + ((k - lo_k) % per)
                    if kk <= hi_k:
                        return False
                r += m
        return True

    def probe_high(self, x, E0, z2, z3):
        m, b, m2, m3 = self.m, self.b, self.m2, self.m3
        x2 = x * x
        S0, S1 = x2 % m, x2 // m
        g = math.gcd(S0, m)
        per = m // g
        lo_j, hi_j = z2 + 1, E0 - 3
        if hi_j - lo_j + 1 > per:
            return False
        inv = pow(S0 // g, -1, per) if per > 1 else 0
        c_lo, c_hi = z3 + 1, E0 - 4
        rem = (x ** 3 * pow(b, c_lo - 1, m3)) % m3
        for j in range(c_lo, c_hi + 1):
            y = (b * rem) // m3
            rem = (rem * b) % m3
            a = -(-y * m2 // b)
            c = -(-(y + 1) * m2 // b)
            r = a + ((S0 - a) % m)
            while r < c:
                i = (r - S0) // m
                rhs = (i - S1) % m  # (jj-1) S0 = i - S1
                if rhs % g == 0:
                    if per == 1:
                        return False
                    t1 = ((rhs // g) * inv) % per  # jj-1 mod per
                    jj = (t1 + 1) % per
                    kk = lo_j + ((jj - lo_j) % per)
                    if kk <= hi_j:
                        return False
                r += m
        return True


def z23(x, m):
    b = m + 1
    z2 = 0
    r = x * x
    while True:
        r *= b
        if r // (m * m):
            break
        z2 += 1
        r %= m * m
    z3 = 0
    r = x ** 3
    while True:
        r *= b
        if r // m ** 3:
            break
        z3 += 1
        r %= m ** 3
    return z2, z3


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


def divisors(n):
    out = []
    i = 1
    while i * i <= n:
        if n % i == 0:
            out.append(i)
            if i * i != n:
                out.append(n // i)
        i += 1
    return sorted(out)


def r1_class(x, m):
    """min over e0 | d, 1 <= q < 2 e0, gcd(q,e0)=1 of |tau''| with q (x^3/e0) = tau'' (mod m), tau'' != 0 mod m.
    Returns (min|tau''|, e0, q) -- the r = 1 form of Theorem C (Corollary P)."""
    X = x ** 3
    d = math.gcd(X, m)
    best = None
    for e0 in divisors(d):
        Y = X // e0
        for q in range(1, 2 * e0):
            if math.gcd(q, e0) != 1:
                continue
            t = (q * Y) % m
            if t > m // 2:
                t -= m
            if t == 0:
                continue
            if best is None or abs(t) < best[0]:
                best = (abs(t), e0, q, t)
    return best
