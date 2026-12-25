"""Auditor's own test of W0, W1, W2 (round 15, TD 7.2) in exact rationals (Fraction), from the DEFINITIONS:
digit m u = floor((m+1) * fract u); phase m x k = x^3 C(k,2) + x^3 k/m + x^3/m^2 (k*(k-1)/2 over Q, exact);
cube label = digit m (phase / m); square m x eps a = digit m (x^2 (eps + m a)/m^2).
Windows (Lumen.Address.high / low at length E): high eps=1, addresses 1..E-4, cube k in 2..E-5;
low eps=-1, addresses 3..E-2, cube k in -E..-1.
"""
import sys
from fractions import Fraction as Fr
from math import isqrt, floor

def fract(u):
    return u - (u.numerator // u.denominator)

def digit(m, u):
    v = (m + 1) * fract(u)
    return v.numerator // v.denominator

def cube(m, x, k):
    ph = Fr(x ** 3) * Fr(k * (k - 1), 2) + Fr(x ** 3 * k, m) + Fr(x ** 3, m * m)
    return digit(m, ph / m)

def square(m, x, eps, a):
    return digit(m, Fr(x * x) * (eps + m * a) / (m * m))

def E41(m): return (84 * m + 999) // 1000
def E41p(m): return (116 * m + 999) // 1000

out = []
# ---------- W0: brute force over ALL odd y < 2^i (i small), and the cube-root uniqueness at large i
for i in range(1, 17):
    m = 3 * 2 ** i
    sol = sorted(3 * y for y in range(1, 2 ** i, 2) if (9 * y ** 3 - 9) % m == 0 or (9 * y ** 3 + 9) % m == 0)
    exp = sorted({3, m - 3}) if i >= 1 else None
    assert sol == exp, (i, sol)
out.append('W0: i = 1..16 brute force over all odd y < 2^i: solutions of 9y^3 = +-9 (mod 3*2^i) are exactly x = 3, m - 3')
# large i: y^3 = +-1 mod 2^i has exactly one odd root mod 2^i (y = +-1) -- check by Hensel uniqueness argument:
# (y^3 - 1) = (y - 1)(y^2 + y + 1) with odd second factor; verify the oddness symbolically for odd y mod 2
assert all(((y * y + y + 1) % 2 == 1) and ((y * y - y + 1) % 2 == 1) for y in (1, 3, 5, 7))
out.append('W0: y^2 +- y + 1 odd for odd y (so 2^i | y -+ 1); y in [1, 2^i) gives y = 1 or 2^i - 1')

# ---------- W1: m from 82 upward exhaustively to 20000, plus 3*2^i for i in list; all four labels
bad = [m for m in range(10, 20001) if not (cube(m, 3, 2) == 27 == square(m, 3, 1, 3) and
                                          cube(m, 3, -2) == 81 == square(m, 3, -1, 9))]
big = [58, 59, 60, 63, 64, 100, 200, 333]
for i in big:
    m = 3 * 2 ** i
    assert cube(m, 3, 2) == 27 == square(m, 3, 1, 3) and cube(m, 3, -2) == 81 == square(m, 3, -1, 9)
out.append('W1: labels fail only at m in %s (max %d); all hold for 82 <= m <= 20000 and m = 3*2^i, i in %s'
           % (bad[-5:], max(bad), big))
# window: E = 11 smallest: high a=3 in [1, E-4]=[1,7], k=2 in [2, E-5]=[2,6]; low a=9 in [3, E-2]=[3,9], k=-2 in [-11,-1]
E = 11
assert 1 <= 3 <= E - 4 and 2 <= 2 <= E - 5 and 3 <= 9 <= E - 2 and -E <= -2 <= -1
E = 10
out.append('W1: at E = 11 both positions inside (low address 9 = E - 2 exactly); at E = 10 low address 9 > E - 2 = 8: %s'
           % (9 > E - 2))

# ---------- W2: x = m - 3, both sides, construction from the text with my own search; labels from definitions
def P(k): return -9 + 27 * k - 27 * (k * (k - 1) // 2)
for i in [58, 59, 60, 61, 62, 63, 64, 65, 70, 100, 200, 333]:
    m = 3 * 2 ** i; x = m - 3; E = E41(m)
    res = []
    for side in (1, -1):
        h = 1 if (m % 9) == (3 if side == 1 else 6) else 2
        assert (h * m) % 9 == (3 if side == 1 else 6)
        W = lambda j: h * m + P(side * j)
        # first j >= 4 with 2W <= m (W decreasing in j for j >= 2): solve by bisection over [4, 2 sqrt m]
        lo, hi = 4, isqrt(4 * m)
        assert 2 * W(lo) > m and 2 * W(hi) <= m
        while hi - lo > 1:
            md = (lo + hi) // 2
            if 2 * W(md) > m: lo = md
            else: hi = md
        j = hi
        Wj = W(j)
        assert 4 * Wj >= m and 2 * Wj <= m, (i, side)
        # check monotone decreasing near j, and the step bound
        assert W(j - 1) > W(j) and abs(W(j - 1) - W(j)) < 60 * isqrt(m) + 60
        k = side * j
        if side == 1:
            assert (Wj + 6) % 9 == 0; a = (Wj + 6) // 9
            inwin = 2 <= k <= E - 5 and 1 <= a <= E - 4
        else:
            assert (Wj - 6) % 9 == 0; a = (Wj - 6) // 9
            inwin = -E <= k <= -1 and 3 <= a <= E - 2
        cl = cube(m, x, k); sq = square(m, x, side, a)
        assert cl == Wj == sq and inwin, (i, side, cl, Wj, sq, inwin)
        # also the neighbours j+1..j+3 that stay in [m/4, m/2]: every such j works (the statement only needs one)
        for jj in range(j + 1, j + 4):
            Wjj = W(jj)
            if 4 * Wjj >= m and 2 * Wjj <= m:
                aa = (Wjj + 6) // 9 if side == 1 else (Wjj - 6) // 9
                assert cube(m, x, side * jj) == Wjj == square(m, x, side, aa)
        res.append('side %+d: h=%d j=%d W/m=%.4f a=%d (E=%d, a/E=%.3f) label %s' % (
            side, h, j, Wj / m, a, E, a / E, 'EQUAL'))
    out.append('W2 i=%d: ' % i + ' | '.join(res))
print('\n'.join(out))
