"""Referee A, pull request 372: exact tests of Trim, Cover, reference and child portions.

Exact rational arithmetic throughout.  Heights G_B(x) = B (x/B)^q with q = m/n are compared through
integer powers: G_B(x) >= c  <=>  B^n (x/B)^m >= c^n  (c >= 0).  The slope a = q (x/B)^(q-1) is
irrational in general: it is bracketed by rationals [aL, aU] with aU - aL <= 10^-20 (integer roots), and
depth(a) = 3/10 (1 + 1/a) + 1/100 is decreasing in a, so depth in [depth(aU), depth(aL)].
Every decision is reported as true / false / undecided (undecided never occurred if the count is 0).
"""
from fractions import Fraction as Fr
from math import floor, ceil, isqrt
import sys

PREC = 10**20


def iroot(N, k):
    """floor(N^(1/k)) for integer N >= 0."""
    if N < 2:
        return N
    x = 1 << ((N.bit_length() + k - 1) // k)          # x >= root: integer Newton decreases to floor
    while True:
        y = ((k - 1) * x + N // x**(k - 1)) // k
        if y >= x:
            break
        x = y
    while x**k > N:
        x -= 1
    while (x + 1)**k <= N:
        x += 1
    return x


def root_bracket(r, k):
    """rational bracket [lo, hi] of r^(1/k), r > 0 rational, width <= 1/PREC."""
    num = r.numerator * r.denominator**(k - 1) * PREC**k
    den = r.denominator * PREC
    f = iroot(num, k)
    lo = Fr(f, den)
    hi = lo if f**k == num else Fr(f + 1, den)
    return lo, hi


EXP = {Fr(3, 2): (3, 2), Fr(2, 3): (2, 3)}


def slope_bracket(q, s):
    """bracket of q s^(q-1)."""
    if q == Fr(3, 2):
        lo, hi = root_bracket(s, 2)
        return Fr(3, 2) * lo, Fr(3, 2) * hi
    lo, hi = root_bracket(s, 3)          # s^(1/3)
    return Fr(2, 3) / hi, Fr(2, 3) / lo


def band_ok(q, s):
    """2/3 <= q s^(q-1) <= 1, exactly."""
    if q == Fr(3, 2):
        return Fr(16, 81) <= s <= Fr(4, 9)
    return Fr(8, 27) <= s <= 1


def depth(a):
    return Fr(3, 10) * (1 + 1 / a) + Fr(1, 100)


def hcmp(q, B, x, c):
    """sign of G_B(x) - c, c >= 0, x >= 0."""
    m, n = EXP[q]
    s = Fr(x) / B
    lhs = Fr(B)**n * s**m
    rhs = Fr(c)**n
    return (lhs > rhs) - (lhs < rhs)


def hfloor(q, B, x):
    lo, hi = 0, int(B) + 2
    while hi - lo > 1:
        h = (lo + hi) // 2
        if hcmp(q, B, x, h) >= 0:
            lo = h
        else:
            hi = h
    return lo


def is_portion(q, B, P, Q, lo, hi, dU):
    """Portion with the wide condition checked against the upper bound dU of depth (sufficient)."""
    return (P <= lo <= hi <= P + 1 and hcmp(q, B, lo, Q) >= 0 and hcmp(q, B, hi, Q + 1) <= 0
            and band_ok(q, lo / Fr(B)) and band_ok(q, hi / Fr(B)) and lo + dU <= hi)


def cover_fail(q, B, b, P, Q, u, v):
    """list of failures of ChildMatch.Cover (the Row fields are checked by the caller)."""
    bad = []
    m = b * B
    if v > b:
        bad.append("last")
    for r in range(u, v):
        k = b * P + r
        if not (band_ok(q, Fr(k, m)) and band_ok(q, Fr(k + 1, m))):
            bad.append(("slopes", r))
        if hcmp(q, m, k, b * Q) < 0:
            bad.append(("low", r))
        if hcmp(q, m, k + 1, b * Q + b) > 0:
            bad.append(("high", r))
    return bad


def tri(ok_true, ok_false):
    return "true" if ok_true else ("false" if ok_false else "undecided")
