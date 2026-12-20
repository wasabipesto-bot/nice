"""Rigorous interval arithmetic on Fractions with outward rounding to a 2^-PREC grid.

Written for the third recomputation of the PR 98 ledger. No floating point anywhere.
"""
from fractions import Fraction as F
from math import isqrt, gcd

PREC = 128
SC = 1 << PREC


def dn(x):
    """round a Fraction down to the grid"""
    return F((x.numerator * SC) // x.denominator, SC)


def upq(x):
    return F(-((-x.numerator * SC) // x.denominator), SC)


class I:
    __slots__ = ("lo", "hi")

    def __init__(self, lo, hi=None):
        if hi is None:
            hi = lo
        lo = F(lo); hi = F(hi)
        assert lo <= hi, (lo, hi)
        self.lo = lo; self.hi = hi

    @staticmethod
    def r(lo, hi):  # round outward
        return I(dn(F(lo)), upq(F(hi)))

    def __add__(s, o):
        o = o if isinstance(o, I) else I(o)
        return I(s.lo + o.lo, s.hi + o.hi)
    __radd__ = __add__

    def __neg__(s):
        return I(-s.hi, -s.lo)

    def __sub__(s, o):
        o = o if isinstance(o, I) else I(o)
        return I(s.lo - o.hi, s.hi - o.lo)

    def __rsub__(s, o):
        return I(o) - s

    def __mul__(s, o):
        o = o if isinstance(o, I) else I(o)
        p = (s.lo * o.lo, s.lo * o.hi, s.hi * o.lo, s.hi * o.hi)
        return I.r(min(p), max(p))
    __rmul__ = __mul__

    def inv(s):
        assert s.lo > 0 or s.hi < 0, "division by interval containing 0"
        return I.r(1 / s.hi, 1 / s.lo)

    def __truediv__(s, o):
        o = o if isinstance(o, I) else I(o)
        return s * o.inv()

    def __rtruediv__(s, o):
        return I(o) * s.inv()

    def sq(s):
        if s.lo >= 0:
            return s * s
        if s.hi <= 0:
            return (-s) * (-s)
        m = max(-s.lo, s.hi)
        return I(0, upq(m * m))

    def pos(s):  # [x]_+
        return I(max(s.lo, 0), max(s.hi, 0))

    def __repr__(s):
        return "[%.12g, %.12g]" % (float(s.lo), float(s.hi))


def imin(*xs):
    return I(min(x.lo for x in xs), min(x.hi for x in xs))


def imax(*xs):
    return I(max(x.lo for x in xs), max(x.hi for x in xs))


# ---- roots -------------------------------------------------------------
def iroot_floor(n, k):
    """floor(n^(1/k)) for integer n>=0"""
    if n < 2:
        return n
    x = 1 << ((n.bit_length() + k - 1) // k)
    while True:
        y = ((k - 1) * x + n // x ** (k - 1)) // k
        if y >= x:
            break
        x = y
    while x ** k > n:
        x -= 1
    while (x + 1) ** k <= n:
        x += 1
    return x


def root_lo(q, k):
    q = F(q); assert q >= 0
    n = (q.numerator * SC ** k) // q.denominator
    return F(iroot_floor(n, k), SC)


def root_hi(q, k):
    q = F(q); assert q >= 0
    n = -((-q.numerator * SC ** k) // q.denominator)
    r = iroot_floor(n, k)
    if r ** k < n:
        r += 1
    return F(r, SC)


def iroot(x, k):
    x = x if isinstance(x, I) else I(x)
    assert x.lo >= 0
    return I(root_lo(x.lo, k), root_hi(x.hi, k))


def isqrt_i(x):
    return iroot(x, 2)


# ---- pi by Machin with alternating bounds ------------------------------
def _atan_inv(n, terms):
    """bracket arctan(1/n) using alternating series; returns (lo, hi) Fractions"""
    s = F(0)
    lo = hi = None
    for k in range(terms):
        t = F((-1) ** k, (2 * k + 1) * n ** (2 * k + 1))
        s += t
        if k % 2 == 0:
            hi = s  # ends on + term: upper
        else:
            lo = s
    return lo, hi


def _pi():
    a_lo, a_hi = _atan_inv(5, 60)
    b_lo, b_hi = _atan_inv(239, 30)
    lo = 16 * a_lo - 4 * b_hi
    hi = 16 * a_hi - 4 * b_lo
    return I.r(lo, hi)


PI = _pi()
# cross-check against published digits
_digits = F("3.14159265358979323846264338327950288419716939937510")
assert PI.lo <= _digits + F(1, 10 ** 49) and _digits - F(1, 10 ** 49) <= PI.hi
assert PI.hi - PI.lo < F(1, 10 ** 35)


# ---- |sin(pi x)| for rational x -----------------------------------------
def _sin_taylor(theta, upper):
    """theta Fraction in [0, 2]; alternating series bracket of sin(theta)."""
    # exact partial sums; terms decrease since theta^2/((2k+2)(2k+3)) <= 4/6.
    # a partial sum ending on an added term (k even) is an upper bound, on a
    # subtracted term (k odd) a lower bound.
    assert 0 <= theta <= 2
    s = F(0)
    t = theta
    k = 0
    while True:
        s = s + t if k % 2 == 0 else s - t
        if k >= 12 and ((k % 2 == 0) == upper):
            return upq(s) if upper else dn(s)
        k += 1
        t = t * theta * theta / ((2 * k) * (2 * k + 1))


def abs_sin_pi(x):
    """interval for |sin(pi x)|, x rational"""
    x = F(x)
    y = x - (x.numerator // x.denominator)  # in [0,1)
    if y > F(1, 2):
        y = 1 - y
    if y == 0:
        return I(0)
    th_lo = dn(PI.lo * y)
    th_hi = upq(PI.hi * y)
    lo = _sin_taylor(th_lo, False)
    hi = _sin_taylor(th_hi, True)
    hi = min(hi, F(1))
    lo = max(lo, F(0))
    return I(lo, hi)


if __name__ == "__main__":
    print("pi", PI, float(PI.hi - PI.lo))
    for x in (F(1, 6), F(1, 2), F(1, 4), F(1, 3), F(76, 1000) * 3):
        print(x, abs_sin_pi(x))
    print(iroot(I(2), 2), iroot(I(F(1, 16)), 4))
