"""Rigorous interval arithmetic on Fractions (outward rounding to P significant bits).
Written for referee B of pull request 264; standard library only."""
from fractions import Fraction as F

P = 200


def _rd(f, up):
    if f == 0:
        return F(0)
    e = abs(f.numerator).bit_length() - f.denominator.bit_length()
    sh = P - e
    if sh >= 0:
        num = f.numerator * (1 << sh)
        den = f.denominator
    else:
        num = f.numerator
        den = f.denominator * (1 << (-sh))
    q = num // den if not up else -((-num) // den)
    return F(q, 1 << sh) if sh >= 0 else F(q * (1 << (-sh)))


class I:
    __slots__ = ("lo", "hi")

    def __init__(self, lo, hi=None):
        lo = F(lo)
        hi = lo if hi is None else F(hi)
        assert lo <= hi
        self.lo, self.hi = _rd(lo, False), _rd(hi, True)

    @staticmethod
    def c(x):
        return x if isinstance(x, I) else I(x)

    def __add__(s, o):
        o = I.c(o)
        return I(s.lo + o.lo, s.hi + o.hi)
    __radd__ = __add__

    def __neg__(s):
        return I(-s.hi, -s.lo)

    def __sub__(s, o):
        return s + (-I.c(o))

    def __rsub__(s, o):
        return I.c(o) - s

    def __mul__(s, o):
        o = I.c(o)
        v = [s.lo * o.lo, s.lo * o.hi, s.hi * o.lo, s.hi * o.hi]
        return I(min(v), max(v))
    __rmul__ = __mul__

    def __truediv__(s, o):
        o = I.c(o)
        assert o.lo > 0 or o.hi < 0
        return s * I(1 / o.hi, 1 / o.lo) if o.lo > 0 else s * I(1 / o.hi, 1 / o.lo)

    def __repr__(s):
        return "[%.6g, %.6g]" % (float(s.lo), float(s.hi))


_EC = {}


def _exp_point(x, up):
    x = F(x)
    if (x, up) in _EC:
        return _EC[(x, up)]
    r = _exp_point0(x, up)
    _EC[(x, up)] = r
    return r


def _exp_point0(x, up):
    k = 0
    while abs(x) / (1 << k) > F(1, 2):
        k += 1
    y = x / (1 << k)
    s, term, i = F(0), F(1), 0
    while True:
        s += term
        i += 1
        term = term * y / i
        if abs(term) < F(1, 1 << (P + 20)):
            break
    rem = 2 * abs(term)
    v = I(s - rem, s + rem)
    for _ in range(k):
        v = I(v.lo * v.lo, v.hi * v.hi) if v.lo >= 0 else None
    return v.hi if up else v.lo


def exp(x):
    x = I.c(x)
    return I(_exp_point(x.lo, False), _exp_point(x.hi, True))


def _atanh_sum(z):
    s, zz, pw, i = F(0), z * z, z, 0
    while True:
        term = pw / (2 * i + 1)
        s += term
        i += 1
        pw *= zz
        if pw < F(1, 1 << (P + 20)):
            break
    rem = pw / (2 * i + 1) / (1 - zz)
    return s, rem


def _log_point(y):
    y = F(y)
    assert y > 0
    k = 0
    while y >= 2:
        y /= 2
        k += 1
    while y < 1:
        y *= 2
        k -= 1
    s, r = _atanh_sum((y - 1) / (y + 1))
    s2, r2 = _atanh_sum(F(1, 3))
    lo = 2 * s + k * 2 * s2 - (2 * k * r2 if k > 0 else -2 * k * r2 * 0)
    hi = 2 * (s + r) + k * 2 * (s2 + (r2 if k > 0 else 0))
    if k < 0:
        lo = 2 * s + k * 2 * (s2 + r2)
        hi = 2 * (s + r) + k * 2 * s2
    return lo, hi


def log(y):
    y = I.c(y)
    return I(_log_point(y.lo)[0], _log_point(y.hi)[1])


LOG2 = log(2)
