"""Referee B, pull request 362. Own code (standard library only).

The depth-one cells of I = [1/2, 199/200): maximal half-open t-intervals on which floor(b t^2) and
floor(b t^3) are constant.  Breakpoints are ordered EXACTLY (t^6 as a rational: a^3/b^3 for a square
breakpoint sqrt(a/b), a^2/b^2 for a cube breakpoint (a/b)^(1/3)); lengths are evaluated with Decimal
at PREC digits (sqrt correctly rounded; cube root by Newton to full precision), so each length carries
an error below 10^-(PREC-3) and a sum over n cells below n*10^-(PREC-3).
"""
from decimal import Decimal, getcontext
from fractions import Fraction as Q
from math import isqrt

PREC = 60
getcontext().prec = PREC
LO, HI = Q(1, 2), Q(199, 200)


def dcbrt(x):
    x = Decimal(x)
    if x == 0:
        return x
    y = Decimal(float(x) ** (1.0 / 3.0))
    for _ in range(200):
        y2 = (2 * y + x / (y * y)) / 3
        if y2 == y:
            break
        y = y2
    return y


def dsqrt(x):
    return Decimal(x).sqrt()


def breakpoints(b):
    """List of (t^6 as Fraction, kind, letter a) for breakpoints strictly inside (1/2, 199/200)."""
    lo6, hi6 = LO ** 6, HI ** 6
    pts = []
    for a in range(0, b + 1):
        u = Q(a ** 3, b ** 3)          # sqrt(a/b)^6
        if lo6 < u < hi6:
            pts.append((u, 0, a))
        u = Q(a ** 2, b ** 2)          # ((a/b)^(1/3))^6
        if lo6 < u < hi6:
            pts.append((u, 1, a))
    pts.sort()
    return pts


def tval(kind, a, b):
    return dsqrt(Decimal(a) / Decimal(b)) if kind == 0 else dcbrt(Decimal(a) / Decimal(b))


def cells(b):
    """Cells as (left t Decimal, right t Decimal, x = floor(b t^2), y = floor(b t^3)).
    Digits at the left end t = 1/2: floor(b/4), floor(b/8) (exact)."""
    x, y = (b // 4), (b // 8)
    left = Decimal(1) / 2
    out = []
    for (u, kind, a) in breakpoints(b):
        t = tval(kind, a, b)
        out.append((left, t, x, y))
        if kind == 0:
            x = a
        else:
            y = a
        left = t
    out.append((left, Decimal(199) / 200, x, y))
    return out


def check_cells(b, cs):
    """Exact check of the digits of each cell at an interior rational point (midpoint rounded)."""
    bad = 0
    for (l, r, x, y) in cs:
        if r <= l:
            continue
        m = Q((l + r) / 2)
        if not (m * m * b >= x and m * m * b < x + 1 and m ** 3 * b >= y and m ** 3 * b < y + 1):
            bad += 1
    return bad
