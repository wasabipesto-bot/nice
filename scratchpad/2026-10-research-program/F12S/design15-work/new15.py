"""Round 15 design, test T3: the NEW parts of round 15 against round 12, with exact integers and the Lean
definitions of `Lumen.Address` (digit m u = floor((m+1) frac u); cube label digit m (phase m x k / m);
square label square m x eps a = digit m (x^2 (eps + m a)/m^2)).

W0 (`cube3_digits41`): for i = 3..13, every x = 3y < m = 3*2^i, y odd, with 9 y^3 = +-9 (mod m) is 3 or m - 3.
W1 (`three_end41`): for x = 3 and every m in 100..4000 and m = 3*2^i (i = 6..70): the high cube label at k = 2
    equals the high square label at address 3 (both 27), the low cube label at k = -2 equals the low square
    label at address 9 (both 81); positions inside the windows of any E >= 11.
W2 (`mthree_end41`): for x = m - 3, m = 3*2^i, i = 12..70, both sides: with h in {1, 2}, h m = 3 (high) or 6 (low)
    modulo 9, W(j) = h m + P(+-j), P(k) = -9 + 27 k - 27 C(k, 2): some 4 <= j <= 2 sqrt m has m/4 <= W <= m/2, and
    for EVERY such j the cube label at k = +-j is W and equals the square label at a = (W + 6)/9 (high) or
    (W - 6)/9 (low), inside the window of E = E41 m (high: k in [2, E-5], a in [1, E-4]; low: k in [-E, -1],
    a in [3, E-2]).  Reported: the least i from which the construction works.
L (section 8, the reduction to `Lumen.ThreeDyadic.diagonal`): the residues modulo 128 as the text states them;
    the relations of Tab41 3 give the signed list: q = 1, t = +-3, +-9 and q = 3, t = +-3 (Z = +-1 mod 2^i).
TT (two thresholds): for every m = 3*2^i, i = 58..70: u + v = L or L - 1 (L = ceil(b/5)), u < E implies v >= E'.
"""
from math import isqrt
def cube_digit(m, x, k):
    num = (x ** 3 * (m * m * (k * (k - 1) // 2) + m * k + 1)) % (m ** 3)
    return ((m + 1) * num) // (m ** 3)
def square_digit(m, x, eps, a):
    num = (x * x * (eps + m * a)) % (m * m)
    return ((m + 1) * num) // (m * m)
def E41(m): return (84 * m + 999) // 1000
def E41p(m): return (116 * m + 999) // 1000
# W0
for i in range(3, 14):
    m = 3 * 2 ** i
    sol = [3 * y for y in range(1, 2 ** i, 2) if (9 * y ** 3 - 9) % m == 0 or (9 * y ** 3 + 9) % m == 0]
    assert sol == [3, m - 3], (i, sol)
print('W0 cube3_digits41: i = 3..13, the digits with 9y^3 = +-9 (mod m) are exactly 3 and m - 3')
# W1
ms = list(range(100, 4001)) + [3 * 2 ** i for i in range(6, 71)]
for m in ms:
    assert cube_digit(m, 3, 2) == 27 == square_digit(m, 3, 1, 3), m
    assert cube_digit(m, 3, -2) == 81 == square_digit(m, 3, -1, 9), m
small = [m for m in range(10, 100) if not (cube_digit(m, 3, 2) == 27 == square_digit(m, 3, 1, 3) and cube_digit(m, 3, -2) == 81 == square_digit(m, 3, -1, 9))]
print('W1 three_end41: labels 27 = 27 (k = 2, a = 3) and 81 = 81 (k = -2, a = 9) for m = 100..4000 and 3*2^i, i = 6..70;',
      'largest m < 100 where an identity fails:', max(small))
# W2
first_ok = None; fails = []
for i in range(8, 71):
    m = 3 * 2 ** i; x = m - 3; E = E41(m); ok = True; nj = 0
    for side in (1, -1):
        h = [hh for hh in (1, 2) if (hh * m) % 9 == (3 if side == 1 else 6)]
        if len(h) != 1: ok = False; continue
        h = h[0]; J = isqrt(4 * m)       # floor(2 sqrt m)
        good = []
        for j in (list(range(4, J + 1)) if i <= 22 else None) or []:
            k = side * j; W = h * m - 9 + 27 * k - 27 * (k * (k - 1) // 2)
            if 4 * W >= m and 2 * W <= m: good.append((j, W))
        if i > 22:      # locate the j with m/4 <= W <= m/2 by bisection on the decreasing W(j)
            def Wf(j):
                k = side * j; return h * m - 9 + 27 * k - 27 * (k * (k - 1) // 2)
            lo, hi = 4, J
            assert 2 * Wf(4) > m and 4 * Wf(J) < m
            while hi - lo > 1:
                mid = (lo + hi) // 2
                if 2 * Wf(mid) > m: lo = mid
                else: hi = mid
            good = [(j, Wf(j)) for j in range(hi, hi + 50) if 4 * Wf(j) >= m and 2 * Wf(j) <= m]
            jl = hi
            lo2, hi2 = jl, J
            while hi2 - lo2 > 1:
                mid = (lo2 + hi2) // 2
                if 4 * Wf(mid) >= m: lo2 = mid
                else: hi2 = mid
            good += [(j, Wf(j)) for j in range(max(jl, lo2 - 50), lo2 + 1)]
        if not good: ok = False
        for (j, W) in good:
            k = side * j
            a = (W + 6) // 9 if side == 1 else (W - 6) // 9
            inwin = (2 <= k <= E - 5 and 1 <= a <= E - 4) if side == 1 else (-E <= k <= -1 and 3 <= a <= E - 2)
            if not ((W + 6 * side) % 9 == 0 and cube_digit(m, x, k) == W == square_digit(m, x, side, a) and inwin):
                ok = False
            nj += 1
    if ok and first_ok is None: first_ok = i
    if not ok: fails.append(i); first_ok = None
print('W2 mthree_end41: exponents 8..70 where the construction fails:', fails, '| works for every i from', first_ok, 'to 70')
# L
short = lambda v, M: v % M in [t % M for t in (1, -1, 3, -3, 9, -9)]
mid = lambda a, c: 9 * a * a * (3 * c - 2 * a)
res = [a for a in range(1, 128, 2) if short(9 * a ** 3, 128)]
pairs = [(a, c) for a in res for c in res if short(mid(a, c), 128) and short(mid(c, a), 128)]
assert res == [1, 41, 51, 77, 87, 127] and pairs == [(a, a) for a in res]
assert len({(t % 128) for t in (1, -1, 3, -3, 9, -9)}) == 6
print('L  section 8 modulo 128: residues', res, '; of the 36 ordered pairs only the 6 diagonal ones pass both interior tests')
# TT
for i in range(58, 71):
    m = 3 * 2 ** i; b = m + 1; L = (b + 4) // 5
    assert E41(m) + E41p(m) <= L + 1 and E41(m) <= E41p(m)
print('TT two thresholds: E + E\' <= L + 1 and E <= E\' for i = 58..70 (so u + v >= L - 1 ... see the design; u < E forces v >= E\')')
