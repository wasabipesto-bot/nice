# Reading B (Theorem M): independent helpers. Exact integer arithmetic only.
from fractions import Fraction as Fr


def family(m):
    """Family digits with t = +-1 and +-2: list of (x, r, t, p)."""
    assert m % 4 == 0
    M = m // 4
    out = []
    for r in range(1, 2 * M):
        c = pow(r, 3, 2 * M)
        for t in (1, -1, 2, -2):
            if c == t % (2 * M):
                p = (r ** 3 - t) // (2 * M)
                assert r ** 3 - t == p * 2 * M
                out.append((2 * r, r, t, p))
    return out


def Dk(x, m, k):
    """Cube digit at position k by the closed form D(k) = floor(b*{F(k)/m}), via integers.
    m^2 F(k) = X (m^2 k(k-1)/2 + m k + 1)."""
    b = m + 1
    X = x ** 3
    N = X * (m * m * (k * (k - 1) // 2) + m * k + 1)
    m3 = m ** 3
    return (b * (N % m3)) // m3


def high_digits(num, den, b, n):
    """First n digits after the point of num/den (0 <= num < den) by long division."""
    out = []
    r = num
    for _ in range(n):
        r *= b
        out.append(r // den)
        r %= den
    return out


def low_digits_neg(num, den, b, n):
    """Low n digits of the b-adic number -num/den (gcd(den, b) = 1)."""
    mod = b ** n
    val = (-num * pow(den, -1, mod)) % mod
    out = []
    for _ in range(n):
        out.append(val % b)
        val //= b
    return out


def low_digits_pos(num, den, b, n):
    mod = b ** n
    val = (num * pow(den, -1, mod)) % mod
    out = []
    for _ in range(n):
        out.append(val % b)
        val //= b
    return out


def psi_formula(M, t, p, k):
    return (Fr(t * k * k + (t + p) * k + p, M) + Fr(2 * t * k + 2 * t + p, 4 * M * M) + Fr(t, 8 * M ** 3)) % 1


def psi_def(x, m, k):
    b = m + 1
    X = x ** 3
    F = Fr(X * k * (k - 1), 2) + Fr(X * k, m) + Fr(X, m * m)
    return (b * F / m) % 1


def longest_distinct_window(seq):
    """Length of the longest window of consecutive entries that are pairwise distinct."""
    last = {}
    best = 0
    start = 0
    for i, v in enumerate(seq):
        if v in last and last[v] >= start:
            start = last[v] + 1
        last[v] = i
        best = max(best, i - start + 1)
    return best


def factor(n):
    f = {}
    d = 2
    while d * d <= n:
        while n % d == 0:
            f[d] = f.get(d, 0) + 1
            n //= d
        d += 1
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f
