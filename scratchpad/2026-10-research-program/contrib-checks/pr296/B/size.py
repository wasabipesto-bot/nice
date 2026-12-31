"""Referee B, PR 296: the size question of point (f), in Decimal at 900 significant digits.

Decimal's ln and exp are correctly rounded (Python documentation); pi is computed by Machin's formula
with guard digits. Every quantity below is far larger than the rounding error (about 1e-890 relative),
which is stated next to each result.

Admissible gamma: 0 < gamma, 100 gamma < min(c, 1-4c) for some c  <=>  0 < gamma < 1/500 (max at c = 1/5).
Bound(b, gamma, d) = 9 pi^2 (4 / b^(gamma/2))^d, with ceil(100/gamma) <= d <= floor(b/10).
"""
from decimal import Decimal as D, getcontext
getcontext().prec = 900


def pi():
    getcontext().prec += 20

    def arctan_inv(x):
        x = D(x)
        s, term, k, x2 = D(0), 1 / x, 0, x * x
        while True:
            t = term / (2 * k + 1)
            if t < D(10) ** (-(getcontext().prec + 5)):
                break
            s += t if k % 2 == 0 else -t
            term /= x2
            k += 1
        return s
    p = 4 * (4 * arctan_inv(5) - arctan_inv(239))
    getcontext().prec -= 20
    return +p


PI = pi()
L9 = (9 * PI * PI).ln()
L4 = D(4).ln()


def margin(b, gamma_num, gamma_den):
    """ln(1/Bound) at d = floor(b/10): floor(b/10) * (gamma/2 * ln b - ln 4) - ln(9 pi^2)."""
    g = D(gamma_num) / D(gamma_den)
    return D(b // 10) * (g / 2 * D(b).ln() - L4) - L9


def least_b(base_exp, gnum, gden, lo, hi):
    """least K in [lo, hi] with margin(2^base_exp + K) > 0 (margin increasing in K)."""
    B0 = 2 ** base_exp
    assert margin(B0 + lo, gnum, gden) <= 0 < margin(B0 + hi, gnum, gden)
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if margin(B0 + mid, gnum, gden) > 0:
            hi = mid
        else:
            lo = mid
    return hi, margin(B0 + hi - 1, gnum, gden), margin(B0 + hi, gnum, gden)


print("ln(9 pi^2) =", str(L9)[:22])
# (i) sup over admissible gamma: the limit gamma -> 1/500 (an open condition: if the limit bound is < 1, a gamma < 1/500 works)
K, mprev, mK = least_b(2000, 1, 500, 0, 10 ** 6)
b = 2 ** 2000 + K
print("least b, admissible gamma (limit 1/500), d = floor(b/10): b = 2^2000 + %d" % K)
print("   margins at K-1, K: %s, %s" % (str(mprev)[:14], str(mK)[:14]))
print("   log10 b = %s" % str(D(b).log10())[:12])
# at b <= 2^2000 no admissible gamma works: 4/b^(gamma/2) >= 4/2^(1000 gamma) > 1 for gamma < 1/500
print("   at b <= 2^2000: 4/b^(gamma/2) > 1 for every gamma < 1/500, so the bound exceeds 9 pi^2 > 1")
# (i') the same at the least depth d = 50001 (gamma -> 1/500): b^(1/1000) > 4 (9 pi^2)^(1/50001)
lb10 = 2000 * D(2).log10() + D(1000) / D(50001) * L9 / D(10).ln()
print("   at the least depth d = 50001 (gamma -> 1/500) the bound is < 1 iff b > 2^2000 (9pi^2)^(1000/50001): log10 = %s"
      % str(lb10)[:12])
# (ii) gamma = 1/501 exactly
K2, mp2, mK2 = least_b(2004, 1, 501, 0, 10 ** 6)
b2 = 2 ** 2004 + K2
print("least b at gamma = 1/501: b = 2^2004 + %d, log10 b = %s, margins %s, %s"
      % (K2, str(D(b2).log10())[:12], str(mp2)[:14], str(mK2)[:14]))
# smallest d with the bound < 1 at these b is near floor(b/10): show the bound at d = ceil(100/gamma)
g = D(1) / D(501)
x = 50100 * (g / 2 * D(b2).ln() - L4) - L9
print("   at b = that value and d = 50100 = ceil(100*501): ln(1/Bound) = %s (bound > 1)" % str(x)[:16])
# (iii) threshold at eta = 1, gamma = 1/501: ceil((4 + 36 pi^2)^1002)
T = (4 + 36 * PI * PI)
lt = 1002 * T.log10()
print("threshold(1/501, 1) = ceil((4+36pi^2)^1002), 4+36pi^2 = %s, log10 = %s" % (str(T)[:14], str(lt)[:14]))
# bound at the threshold, gamma = 1/501, d = 50100: log10 of 9pi^2 (4/b^(gamma/2))^d
lb = D(10) ** (lt - int(lt))  # mantissa, not needed
log10_bound = (9 * PI * PI).log10() + 50100 * (D(4).log10() - (D(1) / D(1002)) * lt)
print("   log10 of the bound at b = threshold, d = 50100: %s" % str(log10_bound)[:14])
# (iv) uniform threshold as gamma -> 1/500: (4+36pi^2)^1000
print("   (4+36pi^2)^(2/gamma) at gamma -> 1/500: log10 = %s" % str(1000 * T.log10())[:14])
# (v) the width inequality 4 R b^-s <= rho at the record's least sizes: b^(s - d - gamma d/2) >= 4 with s = 2d
# reduces to b^(d - gamma d/2) >= 4: at d = 50001, gamma < 1/500: exponent > 49988; trivially true for b >= 2.
print("width: s = 2d gives b^(d(1-gamma/2)) >= 4 with d(1-gamma/2) > 49988 at the least d; least s that works:"
      " s >= d(1+gamma/2) + log_b 4")
