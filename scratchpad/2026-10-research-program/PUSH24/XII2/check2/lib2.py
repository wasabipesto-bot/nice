"""Independent checker library (check2). Everything from the definitions; nothing imported from the author's code."""
import math


def family(b):
    """F(m): x = 2r, 0<r<2M, r^3 = t mod 2M, t in {+-1,+-2}. Returns list of (x, r, t, p)."""
    m = b - 1
    if m % 4:
        return []
    M = m // 4
    N = 2 * M
    out = []
    for r in range(1, N):
        c = r * r % N * r % N
        for t in (1, -1, 2, -2):
            if c == t % N:
                p = (r ** 3 - t) // N
                assert (r ** 3 - t) % N == 0
                out.append((2 * r, r, t, p))
                break
    return out


def family_tau(b):
    """Dialogue's family by its own description: 1<=x<m, x^3 = P m + tau, tau in {+-8,+-16}, 4 | P, gcd(x^2, m) = 4."""
    m = b - 1
    out = []
    for x in range(1, m):
        X = x ** 3
        for tau in (8, -8, 16, -16):
            if (X - tau) % m == 0 and ((X - tau) // m) % 4 == 0 and math.gcd(x * x, m) == 4:
                out.append(x)
                break
    return out


def high_digits(R, Q, b, n):
    """First n digits after the point of R/Q (0 <= R < Q), long division."""
    d = []
    r = R % Q
    for _ in range(n):
        r *= b
        q, r = divmod(r, Q)
        d.append(q)
    return d


def badic_digits(R, Q, b, n):
    """Low n digits of the b-adic expansion of R/Q (gcd(Q,b)=1), R any integer, iterative."""
    inv = pow(Q, -1, b)
    d = []
    for _ in range(n):
        dg = (R * inv) % b
        d.append(dg)
        R = (R - dg * Q) // b
    return d


def J_of(c, b, L):
    """Largest v <= L-1 such that low v digits of c^2/m^2 and -c^3/m^3 are 2v distinct values."""
    m = b - 1
    inv2 = pow(m * m, -1, b)
    inv3 = pow(m ** 3, -1, b)
    R2, Q2 = c * c, m * m
    R3, Q3 = -c ** 3, m ** 3
    seen = set()
    v = 0
    while v < L - 1:
        d2 = (R2 * inv2) % b
        R2 = (R2 - d2 * Q2) // b
        d3 = (R3 * inv3) % b
        R3 = (R3 - d3 * Q3) // b
        if d2 in seen or d3 in seen or d2 == d3:
            break
        seen.add(d2); seen.add(d3)
        v += 1
    return v


def K_of(a, b, L, nmax=None):
    """Largest u <= L-1 with forced digits distinct: square digits z2+1..u-3 of (a/m)^2, cube digits z3+1..u-4
    of (a/m)^3; K >= 7 by convention."""
    m = b - 1
    n = L  # enough digits
    sq = high_digits(a * a, m * m, b, n)
    cu = high_digits(a ** 3, m ** 3, b, n)
    z2 = 0
    while sq[z2] == 0:
        z2 += 1
    z3 = 0
    while cu[z3] == 0:
        z3 += 1
    # digits indexed 1-based: sq[j-1] is digit j
    seen = set()
    # u grows: at u, square digits up to u-3, cube up to u-4. Add incrementally.
    best = None
    s_top = z2  # last square digit index (1-based) included
    c_top = z3
    for u in range(1, L):
        ok = True
        while s_top < u - 3:
            s_top += 1
            dg = sq[s_top - 1]
            if dg in seen:
                ok = False
                break
            seen.add(dg)
        if ok:
            while c_top < u - 4:
                c_top += 1
                dg = cu[c_top - 1]
                if dg in seen:
                    ok = False
                    break
                seen.add(dg)
        if not ok:
            break
        best = u
    if best is None:
        best = 0
    return max(best, 7) if L - 1 >= 7 else best, z2, z3


def cube_digit_seq(x, b, k_lo, k_hi):
    """D(k) = floor(b * {b^k x^3/m^3}) for k in [k_lo, k_hi] (k may be negative), and psi(k) numerators
    ((b^(k+1) x^3) mod m^3). Returns (digits, psinum, m3)."""
    m = b - 1
    m3 = m ** 3
    X = x ** 3
    cur = pow(b, k_lo, m3) * X % m3  # b^k X mod m^3
    D = []
    P = []
    for k in range(k_lo, k_hi + 1):
        nb = cur * b
        D.append(nb // m3)
        P.append(nb % m3)
        cur = nb % m3
    return D, P, m3


def max_distinct_window(seq):
    """Length of the longest window of consecutive entries that are pairwise distinct."""
    last = {}
    start = 0
    best = 0
    for i, v in enumerate(seq):
        j = last.get(v)
        if j is not None and j >= start:
            start = j + 1
        last[v] = i
        if i - start + 1 > best:
            best = i - start + 1
    return best


def factor(n):
    f = {}
    d = 2
    while d * d <= n:
        while n % d == 0:
            f[d] = f.get(d, 0) + 1
            n //= d
        d += 1 if d == 2 else 2
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f


def v2(n):
    e = 0
    while n % 2 == 0:
        n //= 2; e += 1
    return e


def in_E(M, threshold=True):
    """Membership in script-E (PROOF.md section 5), optionally without the M >= 25000 threshold."""
    if threshold and M < 25000:
        return False
    e = v2(M)
    Q = M >> e
    if e % 2 == 0:
        return False
    rt = math.sqrt(M) / 8
    f = factor(Q)
    if not all(s > rt and k == 1 for s, k in f.items()):
        return False
    if not any(s % 3 == 1 for s in f):
        return False
    if e >= 3 and not (2 ** e > rt):
        return False
    return True


def digits_of(n, b):
    """Base-b digits of n >= 0, least significant first."""
    out = []
    while n:
        n, r = divmod(n, b)
        out.append(r)
    return out or [0]


def is_nice(n, b):
    d = digits_of(n * n, b) + digits_of(n ** 3, b)
    return len(d) == b and len(set(d)) == b
