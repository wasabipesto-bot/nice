# Theorem A exponent arithmetic, exact integers, d <= 7
from fractions import Fraction as F
import math

def clog2(d):
    k = 0
    while (1 << k) < d:
        k += 1
    return k

def ceil_frac(x):
    return -((-x.numerator) // x.denominator)

rows = {1: (0, 0, 0, 1)}
for d in range(2, 8):
    a, e, c, f = rows[d - 1]
    ed = 4 * e + 2
    ad = 2 * a + 6 * e + 5 + clog2(d)
    f1 = 2 * f + 4 * e + 4
    f2 = d * (4 * e + 4) - ed
    f3 = ceil_frac(F(d * (2 * f + 2 * e + 2), d - 1)) - ed
    fd = max(f1, f2, f3)
    c1 = 2 * a + 6 * e + 3 * f + c + 11
    c2 = d * (2 * a + 6 * e + 11) - ad
    c3 = ceil_frac(F(d * (a + 3 * e + c + 3 * f + 6), d - 1)) - ad
    cd = max(c1, c2, c3)
    rows[d] = (ad, ed, cd, fd)
    # closed forms
    assert 3 * ed == 2 * (4 ** (d - 1) - 1)
    assert fd == (d - 1) * ed + 2 * d, (d, fd)
    if d >= 3:
        assert f2 > f1 and f2 >= f3
    else:
        assert f1 == f2 == f3 == 6
    g = 2 * ed + fd
    assert g >= 10 and fd >= ed and fd >= d and ed + fd >= 8 and fd >= ed + 2 * d
    # f_{d-1} >= d-1 used in induction step
    assert f >= d - 1
    # check induction-step identities exactly
    # Q bound: d*2^{a+3e}*2^{a+3e+5} <= 2^{a_d}
    assert d * 2 ** (2 * a + 6 * e + 5) <= 2 ** ad
    # eps <= eta/16 <=> M^{d-1} >= X2^{d-1}: exponent bookkeeping
    # eps = 2^{c+3f} delta^{-2f} M^{-(d-1)}, eta = 2^{-(a+3e+2)} delta^{2e+2}
    # 64 eps/(eta^2 H) with 1/H<=2/M
    exp2 = 6 + (c + 3 * f) + 2 * (a + 3 * e + 2) + 1
    expd = 2 * f + 2 * (2 * e + 2)
    assert exp2 == 2 * a + 6 * e + 3 * f + c + 11 and expd == 2 * f + 4 * e + 4
    assert 64 * 2 ** (2 * (a + 3 * e + 2)) == 2 ** (2 * a + 6 * e + 10)
    which_c = [x == cd for x in (c1, c2, c3)]
    print(d, rows[d], 'g=', g, '2a+c+4=', 2 * ad + cd + 4, 'f entries', (f1, f2, f3), 'c entries', (c1, c2, c3))

table = {1: (0, 0, 0, 1, 1, 4), 2: (6, 2, 16, 6, 10, 32), 3: (31, 10, 74, 26, 46, 140),
         4: (129, 42, 403, 134, 218, 665), 5: (518, 170, 2087, 690, 1030, 3127),
         6: (2064, 682, 10338, 3422, 4786, 14470)}
for d, t in table.items():
    a, e, c, f = rows[d]
    assert (a, e, c, f, 2 * e + f, 2 * a + c + 4) == t, (d, rows[d], t)
print('table OK')

# Small-M case: verify M^d bound via exponents for real d: with delta=1, M<X1 -> M^d<2^{d(2a+6e+11)} <= 2^{a_d+c_d}
for d in range(2, 8):
    a, e, c, f = rows[d - 1]
    ad, ed, cd, fd = rows[d]
    assert ad + cd >= d * (2 * a + 6 * e + 11) and ed + fd >= d * (4 * e + 4)
    assert F(ad + cd) >= F(d * (a + 3 * e + c + 3 * f + 6), d - 1)
    assert F(ed + fd) >= F(d * (2 * f + 2 * e + 2), d - 1)
print('small-M OK')

# Lemma 1.2 numerics: Q1 + 1 > 8/eta etc trivially; check Lemma 7.4(a) x0>151 at g=10
print('phi10(151)=', 151 - 30 * math.log(155))
for g in (10, 46, 218):
    lo, hi = 3 * g - 4, 10 ** 7
    for _ in range(200):
        mid = (lo + hi) / 2
        if mid - 3 * g * math.log(mid + 4) < 0:
            lo = mid
        else:
            hi = mid
    print('x0', g, hi)
