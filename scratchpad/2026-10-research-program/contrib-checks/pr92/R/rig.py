"""Rigorous primitives: exact rationals rounded outward to the grid 1/Q.

Every function named *_up returns a Fraction that is >= the true value,
every *_lo a Fraction that is <= the true value. No floating point is used
in any decision.
"""
from fractions import Fraction as Fr
from math import isqrt, gcd

Q = 10 ** 30
QF = Fr(1, Q)


def cdiv(a, b):
    return -((-a) // b)


def up(x):
    """round a Fraction up to the grid 1/Q"""
    x = Fr(x)
    return Fr(cdiv(x.numerator * Q, x.denominator), Q)


def lo(x):
    x = Fr(x)
    return Fr((x.numerator * Q) // x.denominator, Q)


# ---- pi by Machin: pi = 16 atan(1/5) - 4 atan(1/239), alternating series ----
def _atan_inv(n, terms):
    s = Fr(0)
    for k in range(terms):
        s += Fr((-1) ** k, (2 * k + 1) * n ** (2 * k + 1))
    return s  # partial sum with `terms` terms


def _pi_bounds():
    # partial sums of an alternating series with decreasing terms bracket the limit:
    # odd number of terms -> upper, even -> lower
    a_hi, a_lo = _atan_inv(5, 41), _atan_inv(5, 40)
    b_hi, b_lo = _atan_inv(239, 21), _atan_inv(239, 20)
    hi = 16 * a_hi - 4 * b_lo
    lo_ = 16 * a_lo - 4 * b_hi
    assert lo_ < hi
    return lo(lo_), up(hi)


PI_LO, PI_HI = _pi_bounds()
assert Fr(314159265358979, 10 ** 14) < PI_LO < PI_HI < Fr(314159265358980, 10 ** 14)


def sqrt_lo(x):
    x = Fr(x)
    # floor(sqrt(x)*Q) / Q
    return Fr(isqrt((x.numerator * Q * Q) // x.denominator), Q)


def sqrt_up(x):
    x = Fr(x)
    n = cdiv(x.numerator * Q * Q, x.denominator)
    s = isqrt(n)
    if s * s < n:
        s += 1
    return Fr(s, Q)


def invsqrt_up(x):
    return up(1 / sqrt_lo(x))


def invsqrt_lo(x):
    return lo(1 / sqrt_up(x))


def root_up(x, k):
    """upper bound of x^(1/k), x>0 Fraction, on grid 1/Q (bisection on integers)"""
    x = Fr(x)
    # want least Y with (Y/Q)^k >= x  <=>  Y^k * den >= num * Q^k
    num, den = x.numerator * Q ** k, x.denominator
    lo_, hi_ = 0, Q
    while hi_ ** k * den < num:
        hi_ *= 2
    while hi_ - lo_ > 1:
        mid = (lo_ + hi_) // 2
        if mid ** k * den >= num:
            hi_ = mid
        else:
            lo_ = mid
    return Fr(hi_, Q)


# ---- |sin(pi q)| upper bound for rational q ----
_NT = 17  # number of Taylor terms used (odd -> upper bound of sin)


def _taylor_sin_up(xn):
    """upper bound of sin(x) for x = xn/Q, 0 <= x <= 2 (alternating, decreasing terms);
    partial sum with an odd number of terms is an upper bound; rounding directed."""
    total = 0
    t_hi = xn  # magnitude of term k, rounded up (scale Q)
    t_lo = xn  # rounded down
    x2 = xn * xn
    for k in range(_NT):
        if k % 2 == 0:
            total += t_hi
        else:
            total -= t_lo
        den = (2 * k + 2) * (2 * k + 3)
        t_hi = cdiv(t_hi * x2, Q * Q * den)
        t_lo = (t_lo * x2) // (Q * Q * den)
    return total


_sin_cache = {}


def abssin_pi_up(q):
    """upper bound for |sin(pi q)|, q a Fraction"""
    q = Fr(q)
    q = q - (q.numerator // q.denominator)  # q mod 1 in [0,1)
    if q > Fr(1, 2):
        q = 1 - q
    if q == 0:
        return Fr(0)
    r = _sin_cache.get(q)
    if r is not None:
        return r
    th =cdiv(PI_HI.numerator * q.numerator * Q, PI_HI.denominator * q.denominator)
    if 2 * th >= PI_LO * Q:  # argument may reach pi/2: use 1
        res = Fr(1)
    else:
        res = Fr(min(Q, _taylor_sin_up(th)), Q)
    _sin_cache[q] = res
    return res


def _selftest():
    # sin(pi/6) = 1/2 ; sin(pi/4)^2 = 1/2
    s = abssin_pi_up(Fr(1, 6))
    assert Fr(1, 2) <= s < Fr(1, 2) + Fr(1, 10 ** 25), s
    s = abssin_pi_up(Fr(1, 4))
    assert Fr(1, 2) <= s * s < Fr(1, 2) + Fr(1, 10 ** 25)
    s = abssin_pi_up(Fr(7, 6))
    assert Fr(1, 2) <= s < Fr(1, 2) + Fr(1, 10 ** 25)
    assert abssin_pi_up(Fr(1, 2)) == 1
    assert sqrt_lo(2) ** 2 <= 2 <= sqrt_up(2) ** 2
    r = root_up(Fr(1, 7), 6)
    assert r ** 6 >= Fr(1, 7) and (r - QF) ** 6 < Fr(1, 7)


_selftest()
