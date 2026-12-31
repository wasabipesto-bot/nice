"""Referee B, pull request 294: high-precision helpers (standard library only).

e(x) = exp(2 pi i x) for an exact rational x, at PREC decimal digits.  The angle is reduced exactly
(Fraction arithmetic) to r in [0, 1); cos and sin of 2 pi r are summed by Taylor series until the
terms fall below 10^-(PREC+5).  Each value is correct to better than 10^-(PREC-5) in each component
(the series tail and the rounding of about 80 operations at PREC digits); powers e(x)^h are formed
by repeated complex multiplication, adding at most 4*10^-PREC per step.
"""
from decimal import Decimal as Dm, getcontext
from fractions import Fraction as Q

PREC = 70
getcontext().prec = PREC


def _pi():
    # Machin: pi = 16 atan(1/5) - 4 atan(1/239)
    getcontext().prec = PREC + 10

    def atan_inv(n):
        x = Dm(1) / n
        x2 = x * x
        s, term, k = Dm(0), x, 0
        while abs(term) > Dm(10) ** (-(PREC + 8)):
            s += term / (2 * k + 1) if k % 2 == 0 else -term / (2 * k + 1)
            term *= x2
            k += 1
        return s
    p = 16 * atan_inv(5) - 4 * atan_inv(239)
    getcontext().prec = PREC
    return +p


PI = _pi()
PI2 = PI * PI          # pi^2 to PREC digits
PI2_UP = PI2 + Dm(10) ** (-(PREC - 3))   # rigorous upper bound for pi^2
PI2_LO = PI2 - Dm(10) ** (-(PREC - 3))   # rigorous lower bound for pi^2


def dec(q):
    q = Q(q)
    return Dm(q.numerator) / Dm(q.denominator)


def e(x):
    """exp(2 pi i x) as a pair of Decimals."""
    r = Q(x) % 1
    a = 2 * PI * dec(r)
    if a > PI:
        a -= 2 * PI
    a2 = a * a
    c, s = Dm(0), Dm(0)
    tc, ts = Dm(1), a
    k = 0
    eps = Dm(10) ** (-(PREC + 5))
    while abs(tc) > eps or abs(ts) > eps:
        c += tc
        s += ts
        tc = -tc * a2 / ((2 * k + 1) * (2 * k + 2))
        ts = -ts * a2 / ((2 * k + 2) * (2 * k + 3))
        k += 1
    return (c, s)


def mul(u, v):
    return (u[0] * v[0] - u[1] * v[1], u[0] * v[1] + u[1] * v[0])


def absval(u):
    return (u[0] * u[0] + u[1] * u[1]).sqrt()
