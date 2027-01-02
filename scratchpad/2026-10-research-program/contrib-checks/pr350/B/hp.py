"""Referee B, pull request 350: high-precision helpers (standard library only).

e(t) = exp(2 pi i t) evaluated with Decimal at PREC digits. Arguments are Fractions (exact) or Decimals.
The error of each cos/sin value is below 10^-(PREC-5); the scripts state the resulting error of each sum.
"""
from decimal import Decimal, getcontext, localcontext
from fractions import Fraction

PREC = 60
getcontext().prec = PREC


def _pi():
    # Machin: pi = 16 atan(1/5) - 4 atan(1/239)
    with localcontext() as c:
        c.prec = PREC + 10
        def atan_inv(x):
            x = Decimal(x)
            t = 1 / x
            s = t
            x2 = x * x
            n = 1
            sign = -1
            eps = Decimal(10) ** (-(PREC + 8))
            while True:
                t = t / x2
                term = t / (2 * n + 1)
                if term < eps:
                    break
                s += sign * term
                sign = -sign
                n += 1
            return s
        p = 16 * atan_inv(5) - 4 * atan_inv(239)
    return +p


PI = _pi()
TWO_PI = 2 * PI


def _frac_dec(t):
    """t mod 1 as a Decimal in [0, 1)."""
    if isinstance(t, Fraction):
        r = t - (t.numerator // t.denominator)
        return Decimal(r.numerator) / Decimal(r.denominator)
    if isinstance(t, int):
        return Decimal(0)
    f = t - t.to_integral_value(rounding="ROUND_FLOOR")
    if f >= 1:
        f -= 1
    return f


def _sincos(x):
    """sin and cos of a Decimal x in [0, pi/4] by Taylor series."""
    with localcontext() as c:
        c.prec = PREC + 8
        x2 = x * x
        s = x
        t = x
        n = 1
        eps = Decimal(10) ** (-(PREC + 6))
        while True:
            t = -t * x2 / ((2 * n) * (2 * n + 1))
            if abs(t) < eps:
                break
            s += t
            n += 1
        co = Decimal(1)
        t = Decimal(1)
        n = 1
        while True:
            t = -t * x2 / ((2 * n - 1) * (2 * n))
            if abs(t) < eps:
                break
            co += t
            n += 1
    return +s, +co


_cache = {}


def e(t):
    """(cos 2 pi t, sin 2 pi t) as Decimals."""
    if isinstance(t, int):
        t = Fraction(t)
    key = (t - (t.numerator // t.denominator)) if isinstance(t, Fraction) else None
    if key is not None and key in _cache:
        return _cache[key]
    f = _frac_dec(t)              # in [0, 1)
    # reduce to an octant: f*8 = k + g, g in [0,1)
    f8 = f * 8
    k = int(f8)
    g = f8 - k
    # angle within octant k: theta = (k + g) * pi/4
    if k % 2 == 0:
        s, c = _sincos(g * PI / 4)
    else:
        s, c = _sincos((1 - g) * PI / 4)
    # angle phi in [0, pi/4]; map back
    # octant k: theta = k*pi/4 + (theta mod pi/4)
    if k == 0:
        res = (c, s)
    elif k == 1:
        res = (s, c)
    elif k == 2:
        res = (-s, c)
    elif k == 3:
        res = (-c, s)
    elif k == 4:
        res = (-c, -s)
    elif k == 5:
        res = (-s, -c)
    elif k == 6:
        res = (s, -c)
    else:
        res = (c, -s)
    if key is not None:
        _cache[key] = res
    return res


def dsqrt(x):
    return x.sqrt() if x > 0 else Decimal(0)


def absc(re, im):
    return dsqrt(re * re + im * im)


def sin_pi(t):
    """sin(pi t) for a Fraction t, exactly reduced."""
    c, s = e(Fraction(t) / 2)
    return s


if __name__ == "__main__":
    # self-test against known values
    for t, (cc, ss) in [(Fraction(0), (1, 0)), (Fraction(1, 4), (0, 1)), (Fraction(1, 2), (-1, 0)),
                        (Fraction(3, 4), (0, -1))]:
        c, s = e(t)
        assert abs(c - cc) < Decimal(10) ** -55 and abs(s - ss) < Decimal(10) ** -55, (t, c, s)
    c, s = e(Fraction(1, 8))
    assert abs(c - Decimal(2).sqrt() / 2) < Decimal(10) ** -55
    c, s = e(Fraction(1, 12))
    assert abs(s - Decimal(1) / 2) < Decimal(10) ** -55
    c, s = e(Fraction(5, 12))
    assert abs(s - Decimal(1) / 2) < Decimal(10) ** -55 and abs(c + Decimal(3).sqrt() / 2) < Decimal(10) ** -55
    for k in range(1, 50):
        t = Fraction(k, 97)
        c, s = e(t)
        assert abs(c * c + s * s - 1) < Decimal(10) ** -55
    print("hp self-test passed; PI =", str(PI)[:52])
