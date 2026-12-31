"""High-precision helpers (standard library only), written from the statement of PR 298.

Positions and distances are exact Fractions. sin(pi*r) for rational r is evaluated with Decimal at
PREC digits: pi by Machin's formula, Taylor series on [0, pi/2] after exact reduction of r. Each value
has absolute error below 10^-(PREC-5); every printed sum below involves at most 10^4 such values, so the
stated error bound of every sum is 10^-(PREC-12) (PREC = 70, so 10^-58), well beyond 50 digits.
"""
from decimal import Decimal, getcontext
from fractions import Fraction as Q

PREC = 70
getcontext().prec = PREC
ERR = Decimal(10) ** (-(PREC - 12))


def _atan_inv(n):
    # arctan(1/n) by its alternating series
    x = Decimal(1) / n
    x2 = x * x
    term, total, k = x, x, 1
    eps = Decimal(10) ** (-(PREC + 5))
    while abs(term) > eps:
        term *= -x2
        k += 2
        total += term / k
    return total


PI = 16 * _atan_inv(5) - 4 * _atan_inv(239)
_cache = {}


def sinpi(r):
    """sin(pi*r) for a Fraction r."""
    r = Q(r)
    if r in _cache:
        return _cache[r]
    s = r - 2 * (r.numerator // (2 * r.denominator))  # r mod 2, exact, in [0, 2)
    sign = 1
    if s >= 1:
        s -= 1
        sign = -1
    if s > Q(1, 2):
        s = 1 - s
    if s == 0:
        v = Decimal(0)
    else:
        x = PI * Decimal(s.numerator) / Decimal(s.denominator)
        x2 = x * x
        term, total, k = x, x, 1
        eps = Decimal(10) ** (-(PREC + 5))
        while abs(term) > eps:
            term *= -x2 / ((k + 1) * (k + 2))
            k += 2
            total += term
        v = total
    v = v if sign == 1 else -v
    if len(_cache) > 2_000_000:
        _cache.clear()
    _cache[r] = v
    return v


def cospi(r):
    return sinpi(Q(r) + Q(1, 2))


def dist(t):
    """circle distance of a Fraction t to the integers, exact."""
    f = t - (t.numerator // t.denominator)
    return min(f, 1 - f)


def weight(D, q, x, j):
    """w_j(x) = |B_D(x - j/q)|^2/(D q) by the closed form sin^2(pi D t)/(D q sin^2(pi t))."""
    t = Q(x) - Q(j, q)
    if t.denominator == 1:
        return Decimal(D) / Decimal(q)
    s1 = sinpi(D * t)
    s0 = sinpi(t)
    return s1 * s1 / (Decimal(D) * Decimal(q) * s0 * s0)


def weight_direct(D, q, x, j):
    """the same from the definition: |sum_{a<D} e(a t)|^2/(D q), cos and sin summed separately."""
    t = Q(x) - Q(j, q)
    re = sum((cospi(2 * a * t) for a in range(D)), Decimal(0))
    im = sum((sinpi(2 * a * t) for a in range(D)), Decimal(0))
    return (re * re + im * im) / (Decimal(D) * Decimal(q))


def weight_tent(D, q, x, j):
    """the same from the triangular expansion sum_{|k|<D} (1 - |k|/D) e(k t) / q (real part)."""
    t = Q(x) - Q(j, q)
    s = Decimal(1)
    for k in range(1, D):
        s += 2 * (Decimal(D - k) / Decimal(D)) * cospi(2 * k * t)
    return s / Decimal(q)


def block_abs(H, t):
    """|B_H(t)| = |sum_{a<H} e(a t)| from the definition."""
    re = sum((cospi(2 * a * t) for a in range(H)), Decimal(0))
    im = sum((sinpi(2 * a * t) for a in range(H)), Decimal(0))
    return (re * re + im * im).sqrt()
