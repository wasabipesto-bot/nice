"""Referee A, PR 90: directed arithmetic (own code, standard library only).

All bounds are exact rationals or integers at a fixed binary scale with explicit rounding direction.
"""
from fractions import Fraction as Fr
from math import isqrt, gcd
from functools import lru_cache

P = 100                 # fixed-point bits for transcendental evaluation
ONE = 1 << P
SC = 1 << 64            # scale of coefficient arrays (upper bounds)
DQ = 1 << 96            # rounding denominator for Fractions


def cdiv(a, b):
    return -((-a) // b)


def up(x):
    x = Fr(x)
    return Fr(cdiv(x.numerator * DQ, x.denominator), DQ)


def dn(x):
    x = Fr(x)
    return Fr((x.numerator * DQ) // x.denominator, DQ)


def _atan_inv(n, terms):
    return sum(Fr((-1) ** i, (2 * i + 1) * n ** (2 * i + 1)) for i in range(terms))

# alternating series: partial sum ending with a + term is an upper bound, with a - term a lower bound
_a5_hi, _a5_lo = _atan_inv(5, 25), _atan_inv(5, 26)
_a239_hi, _a239_lo = _atan_inv(239, 11), _atan_inv(239, 12)
assert _a5_hi > _a5_lo and _a239_hi > _a239_lo
PI_HI = up(16 * _a5_hi - 4 * _a239_lo)
PI_LO = dn(16 * _a5_lo - 4 * _a239_hi)
assert Fr(314159265358979, 10 ** 14) < PI_LO < PI_HI < Fr(314159265358980, 10 ** 14)
assert PI_HI - PI_LO < Fr(1, 10 ** 25)


def sqrt_hi(x):
    x = Fr(x)
    return Fr(isqrt(cdiv(x.numerator * DQ * DQ, x.denominator)) + 1, DQ)


def sqrt_lo(x):
    x = Fr(x)
    return Fr(isqrt((x.numerator * DQ * DQ) // x.denominator), DQ)


def iroot(n, k):
    """floor of the k-th root of a nonnegative integer n"""
    if n < 2:
        return n
    lo, hi = 0, 1 << ((n.bit_length() + k - 1) // k + 1)
    while lo + 1 < hi:
        mid = (lo + hi) // 2
        if mid ** k <= n:
            lo = mid
        else:
            hi = mid
    return lo


def root_hi(x, k):
    x = Fr(x)
    return Fr(iroot(cdiv(x.numerator * DQ ** k, x.denominator), k) + 1, DQ)


def root_lo(x, k):
    x = Fr(x)
    return Fr(iroot((x.numerator * DQ ** k) // x.denominator, k), DQ)


# sqrt of integers at scale SC (upper)
NMAX = 4096
SQ_HI = [0] + [isqrt(j * SC * SC) + (0 if isqrt(j * SC * SC) ** 2 == j * SC * SC else 1) for j in range(1, 2 * NMAX + 1)]
SQ_LO = [0] + [isqrt(j * SC * SC) for j in range(1, 2 * NMAX + 1)]

_PIHI_NUM = PI_HI


def _sin_fixed_hi(yint):
    """upper bound (scale 2^P) of sin(y), y = yint/2^P, 0 <= y <= 1.6 (Taylor, alternating, decreasing terms)"""
    y2u = cdiv(yint * yint, ONE)
    y2d = (yint * yint) // ONE
    tu = td = yint
    total = yint
    for k in range(1, 15):
        den = ONE * (2 * k) * (2 * k + 1)
        tu = cdiv(tu * y2u, den)
        td = (td * y2d) // den
        if k % 2:
            total -= td
        else:
            total += tu
    # k = 14 last: even -> + term -> upper bound
    return total


@lru_cache(maxsize=None)
def sinpi_hi(num, den):
    """upper bound of |sin(pi*num/den)| as int at scale 2^P"""
    r = num % den
    r = min(r, den - r)
    if r == 0:
        return 0
    # y = pi*r/den <= pi/2
    if 2 * r * PI_HI + Fr(den, 1 << 80) >= den * PI_LO:      # possibly at or beyond pi/2: bound by 1
        return ONE
    yint = cdiv(PI_HI.numerator * r * ONE, PI_HI.denominator * den)
    return min(ONE, _sin_fixed_hi(yint))


@lru_cache(maxsize=None)
def trap(w, h):
    """X[j] >= |U^(j)| = |sin(pi w j) sin(pi h j)|/(pi^2 h j^2) for 1<=j<=NMAX, ints at scale SC; X[0] = ceil(w*SC)"""
    w, h = Fr(w), Fr(h)
    assert 0 < h <= w and w + h < 1
    X = [cdiv(w.numerator * SC, w.denominator)]
    den0 = PI_LO * PI_LO * h       # lower bound of pi^2 h
    a, b = den0.numerator, den0.denominator
    for j in range(1, NMAX + 1):
        s1 = sinpi_hi(w.numerator * j, w.denominator)
        s2 = sinpi_hi(h.numerator * j, h.denominator)
        # s1 s2 / (ONE^2) * b / (a j^2) * SC
        X.append(cdiv(s1 * s2 * b * SC, ONE * ONE * a * j * j))
    return tuple(X)


@lru_cache(maxsize=None)
def sums(w, h, R=0):
    """(u, H) upper bounds for sum over |j|>R, j != 0 of x_j and sqrt|j| x_j (both signs), with tails beyond NMAX"""
    w, h = Fr(w), Fr(h)
    X = trap(w, h)
    s0 = sum(X[R + 1:NMAX + 1])
    s1 = sum(X[j] * SQ_HI[j] for j in range(R + 1, NMAX + 1))
    tail0 = 2 / (PI_LO ** 2 * h * NMAX)           # sum_{j>N} 1/j^2 <= 1/N
    tail1 = 4 / (PI_LO ** 2 * h * 64)             # sum_{j>N} j^{-3/2} <= 2/sqrt N, sqrt 4096 = 64
    return up(Fr(2 * s0, SC) + tail0), up(Fr(2 * s1, SC * SC) + tail1)
