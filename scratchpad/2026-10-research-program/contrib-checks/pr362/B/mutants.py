"""Referee B, pull request 362. Changes that must fail, each decided by an exact instance where possible.

THR = (700 * (10000^2)^4)^2 = 4.9 * 10^69 (the contribution's `threshold`, an integer).
Usage: python3 mutants.py
"""
import os
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from decimal import Decimal, getcontext
from fractions import Fraction as Q
from math import isqrt

THR = (700 * (10000 ** 2) ** 4) ** 2
assert THR == 49 * 10 ** 68


def icbrt_floor(n):
    x = int(round(n ** (1.0 / 3.0))) if n < 10 ** 300 else 1 << ((n.bit_length() + 2) // 3)
    while x ** 3 > n:
        x -= 1
    while (x + 1) ** 3 <= n:
        x += 1
    return x


def ceil_div(a, b):
    return -((-a) // b)


def m1(b):
    """3b/10 weakened to 717b/1000: D = [floor(b/8), ceil(8b/27)) u [floor(4b/9), floor(b(199/200)^2)].
    For t in [1/2, 2/3): b t^3 in [b/8, 8b/27) so floor(b t^3) in D; for t in [2/3, 199/200):
    b t^2 in [4b/9, b(199/200)^2) so floor(b t^2) in D.  Hence E is empty, vol(E) = 0 < 3/800."""
    lo1, hi1 = b // 8, ceil_div(8 * b, 27)             # floor(bt^3) <= ceil(8b/27) - 1 for bt^3 < 8b/27
    lo2, hi2 = (4 * b) // 9, (b * 199 ** 2) // 200 ** 2
    D = set(range(lo1, hi1)) | set(range(lo2, hi2 + 1)) if b < 10 ** 7 else None
    size = (hi1 - lo1) + (hi2 - lo2 + 1) - max(0, hi1 - lo2)
    return size, D


def m1_check_cells(b):
    from cells import cells
    size, D = m1(b)
    cs = cells(b)
    alive = [c for c in cs if c[2] != c[3] and c[2] not in D and c[3] not in D and c[1] > c[0]]
    return size, len(alive)


def m3(b):
    """grid_fraction with N >= 3200b weakened to N >= 5: N = 5, xi = 0: window j in [ceil(5/2), ceil(199*5/200))
    = {3, 4}, t = 3/5, 4/5; omit their square letters."""
    N, xi = Q(5), Q(0)
    js = list(range(ceil_div(5, 2), ceil_div(199 * 5, 200)))
    ts = [Q(j) / N for j in js]
    D = {(b * t.numerator ** 2) // t.denominator ** 2 for t in ts}
    good = 0
    for t in ts:
        x = (b * t.numerator ** 2) // t.denominator ** 2
        y = (b * t.numerator ** 3) // t.denominator ** 3
        if x != y and x not in D and y not in D:
            good += 1
    return js, len(D), good


def m3b(b):
    """N >= 3200b weakened to N >= b/2: N = b/2, xi = 0; omit the square letter of every window point
    (distinct, since consecutive t differ by 2/b and t >= 1/2, so b t^2 grows by more than 2 per step)."""
    N = Q(b, 2)
    js = range(ceil_div(b, 4), ceil_div(199 * b, 400))
    D = set()
    for j in js:
        t = Q(j) / N
        D.add((b * t.numerator ** 2) // t.denominator ** 2)
    good = 0
    for j in js:
        t = Q(j) / N
        x = (b * t.numerator ** 2) // t.denominator ** 2
        y = (b * t.numerator ** 3) // t.denominator ** 3
        if x != y and x not in D and y not in D:
            good += 1
    return len(js), len(D), Q(3 * b, 10), good


def m4(b):
    """3/800 raised to 18/100: contiguous D = [a0, a0 + k), a0 = ceil(b/4), k = floor(3b/10).
    E misses [sqrt(a0/b), sqrt((a0+k)/b)) (square letters in D) and [(a0/b)^(1/3), ((a0+k)/b)^(1/3)) (cube
    letters in D); these overlap, so vol(E) <= 199/200 - 1/2 - (((a0+k)/b)^(1/3) - sqrt(a0/b))."""
    getcontext().prec = 150
    k = (3 * b) // 10
    a0 = ceil_div(b, 4)
    s0 = (Decimal(a0) / b).sqrt()
    s1 = (Decimal(a0 + k) / b).sqrt()
    c0 = (Decimal(a0) / b) ** (Decimal(1) / 3)
    c1 = (Decimal(a0 + k) / b) ** (Decimal(1) / 3)
    assert c0 < s1
    ub = Decimal(199) / 200 - Decimal(1) / 2 - (c1 - s0)
    return k, ub


def m6():
    """constant_digit with the closed interval: span [3599.25, 3600] satisfies Fits
    (3599.25 >= 0, 3599.25 + 1/2 < 3600, 3600 <= floor(3599.25) + 1); at B = 10000 its right root t = 3/5
    has B t^2 = 3600, floor 3600 != digit 3599."""
    B, lo, hi = 10000, Q(14397, 4), Q(3600)
    fits = lo >= 0 and lo + Q(1, 2) < hi and hi <= (lo.numerator // lo.denominator) + 1
    t = Q(3, 5)
    assert B * t * t == hi
    return fits, (B * t * t).numerator // (B * t * t).denominator, lo.numerator // lo.denominator


def m7():
    """length_bound with Fits.wide weakened to lo + 1/4 < hi: span [9800, 9800.26] at B = 10000.
    Claim length > 1/(4B) iff sqrt(hi/B) - sqrt(lo/B) > 1/(4B); decided exactly by squaring."""
    B, lo, hi = 10000, Q(9800), Q(980026, 100)
    c = Q(1, 4 * B)
    # sqrt(h) - sqrt(l) > c  <=>  sqrt(h) > sqrt(l) + c  <=>  h > l + c^2 + 2c sqrt(l)  <=> (h-l-c^2)^2 > 4c^2 l
    h, l = hi / B, lo / B
    lhs = h - l - c * c
    holds = lhs > 0 and lhs * lhs > 4 * c * c * l
    return lo + Q(1, 4) < hi, holds


if __name__ == "__main__":
    print(f"THR = {THR} (4.9e69: {THR == 49 * 10**68})")
    for b in (THR, 10 ** 4, 1000):
        size, _ = m1(b)
        print(f"M1 b={b}: #D = {size}, #D/b = {Q(size, b)} ~ {size / b:.6f}; 3/10 < #D/b <= 0.717: "
              f"{Q(3,10) < Q(size, b) <= Q(717,1000)}", flush=True)
    for b in (1000, 10 ** 4):
        size, alive = m1_check_cells(b)
        print(f"M1 cell check b={b}: #D={size}, cells of E surviving = {alive}", flush=True)
    for b in (THR, 10 ** 4):
        js, nd, good = m3(b)
        print(f"M3 b={b}: N=5, window j={js}, omitted {nd} letters (<= 3b/10), good points = {good} -> "
              f"good/wide = 0 < 1/200", flush=True)
    for b in (1000, 10 ** 4, 10 ** 5):
        n, nd, lim, good = m3b(b)
        print(f"M3b b={b}: N=b/2, window {n} points, omitted {nd} distinct letters (3b/10 = {float(lim)}), "
              f"good = {good}", flush=True)
    for b in (THR,):
        k, ub = m4(b)
        print(f"M4 b={b}: k={k}, vol(E) <= {ub:.20f} < 18/100: {ub < Decimal(18)/100}", flush=True)
    print(f"M6: Fits={m6()[0]}, floor(B t^2) at t=3/5 = {m6()[1]}, digit = {m6()[2]}")
    w, holds = m7()
    print(f"M7: weakened wide holds={w}, length > 1/(4B) holds={holds}")
