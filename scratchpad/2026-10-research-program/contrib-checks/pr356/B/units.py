"""Referee B, PR 356: exact test of the unit comparison on the actual power units.

For a unit [x, x+1] (x rational), Y(t) = b((x+t)/b)^q, F(t) = q((x+t)/b)^(q-1), a = F(0), u = frac(Y(0)).
hit  = 1 iff some left end r (r = 0, or a crossing Y(r) = floor(Y0)+1) has r + d(F(r)) <= 1 and floor(Y)
       constant on [r, r + d(F(r))) -- evaluated from my own reduction (strictly increasing Y, Y(1) <= Y0 + 1).
acc(z) = [u <= 1 - a d(a) + z  or  u >= 1 - a(1 - d(a)) - z],  d(a) = 31/100 + 3/(10a).
Every decision is exact: all irrational quantities are square or cube roots of rationals and each test is
reduced to a sign test of rationals (see the comments). Only the rate sum (informational) is in floats.
Usage: python3 units.py b q A_num A_den n   (q as 3/2 or 2/3)
"""
import sys
from fractions import Fraction as Fr
from math import isqrt, sqrt

C = Fr


def icbrt(N):
    """largest m >= 0 with m^3 <= N (N integer >= 0)"""
    m = int(round(N ** (1.0 / 3))) if N < 2 ** 1000 else 0
    while m ** 3 > N:
        m -= 1
    while (m + 1) ** 3 <= N:
        m += 1
    return m


def sign_lin_sqrt(alpha, beta, sigma):
    """sign of alpha + beta*sqrt(sigma), sigma >= 0 rational"""
    if sigma == 0 or beta == 0:
        return (alpha > 0) - (alpha < 0)
    bs = (beta > 0) - (beta < 0)
    if alpha == 0:
        return bs
    as_ = (alpha > 0) - (alpha < 0)
    if as_ == bs:
        return as_
    # opposite signs: compare alpha^2 with beta^2 sigma
    lhs, rhs = alpha * alpha, beta * beta * sigma
    if lhs == rhs:
        return 0
    return as_ if lhs > rhs else bs


def unit32(b, x, zs):
    """q = 3/2.  s = sqrt(x/b), a = 3s/2, Y0 = x s."""
    m = isqrt((x ** 3 / b).__floor__())
    res = {}
    for z in zs:
        # u <= 7/10 - (31/100) a + z   <=>  (x + 93/200) s <= m + 7/10 + z
        R = m + C(7, 10) + z
        A1 = R >= 0 and (x + C(93, 200)) ** 2 * x / b <= R * R
        # u >= 13/10 - (69/100) a - z  <=>  (x + 207/200) s >= m + 13/10 - z
        R2 = m + C(13, 10) - z
        A2 = R2 <= 0 or (x + C(207, 200)) ** 2 * x / b >= R2 * R2
        res[z] = A1 or A2
    # case r = 0: d0 = 31/100 + (1/5) tau, tau = sqrt(b/x); Y(d0) <= m+1 <=> (x+d0)^3 <= (m+1)^2 b
    c = x + C(31, 100)
    t2 = C(b) / x
    alpha = c ** 3 + C(12, 100) * c * t2 - (m + 1) ** 2 * b
    beta = C(6, 10) * c * c + C(8, 1000) * t2
    case0 = sign_lin_sqrt(alpha, beta, t2) <= 0
    # case crossing: c = ((m+1)/b)^(1/3); r + d(F r) <= 1 <=> (m+1)/b >= ((m+6/5)/(x+69/100))^3
    case1 = C(m + 1, b) >= ((m + C(6, 5)) / (x + C(69, 100))) ** 3
    # independent check that the crossing then lies in [0,1]: Y(1) >= m+1 <=> (x+1)^3 >= (m+1)^2 b
    if case1:
        assert (x + 1) ** 3 >= (m + 1) ** 2 * b
    rate = 0.4 + 0.38 * 1.5 * sqrt(float(x) / b)
    return case0, case1, res, rate


def unit23(b, x, zs):
    """q = 2/3.  w = (x/b)^(1/3), a = (2/3)/w, Y0 = x/w."""
    m = icbrt((b * x * x).__floor__())
    res = {}
    for z in zs:
        R = m + C(7, 10) + z
        A1 = R >= 0 and (x + C(31, 150)) ** 3 * b / x <= R ** 3
        R2 = m + C(13, 10) - z
        A2 = R2 <= 0 or (x + C(46, 100)) ** 3 * b / x >= R2 ** 3
        res[z] = A1 or A2
    # case r = 0: d0 = 31/100 + (9/20) w; Y(d0) <= m+1 <=> x + 31/100 + (9/20) w <= S, S^2 = (m+1)^3/b
    c0 = x + C(31, 100)
    Sig = C((m + 1) ** 3, b)
    if Sig < c0 * c0:
        case0 = False
    else:
        beta = Sig + 3 * c0 * c0
        gam = 3 * Sig * c0 + c0 ** 3
        kap = C(9, 20) ** 3 * x / b
        # need S*beta - gam >= kap
        case0 = sign_lin_sqrt(-(gam + kap), beta, Sig) >= 0
    # crossing: s = sqrt((m+1)/b), d = 31/100 + (9/20) s; r + d <= 1 <=> (m+1)/b <= ((x+69/100)/(m+29/20))^2
    case1 = C(m + 1, b) <= ((x + C(69, 100)) / (m + C(29, 20))) ** 2
    if case1:
        assert b * (x + 1) ** 2 >= (m + 1) ** 3
    rate = 0.4 + 0.38 * (2.0 / 3) * (float(x) / b) ** (-1.0 / 3)
    return case0, case1, res, rate


def main():
    b = int(sys.argv[1]); q = sys.argv[2]
    A = C(int(sys.argv[3]), int(sys.argv[4])); n = int(sys.argv[5])
    f = unit32 if q == "3/2" else unit23
    # Piece hypotheses, exactly: b/8 <= A, A + n <= b, slope in [2/3,1] on [A, A+n] (slope monotone: ends)
    assert C(b, 8) <= A and A + n <= b
    if q == "3/2":
        assert C(16, 81) <= A / b and (A + n) / b <= C(4, 9)
    else:
        assert C(8, 27) <= A / b and (A + n) / b <= 1
    zs = [C(-32, b), C(32, b), C(0), C(-1, b), C(1, b), C(-64, 9 * b), C(64, 9 * b)]
    viol = {z: 0 for z in zs}
    both = hits = diff0 = 0
    sh = sr = 0.0
    for i in range(n):
        c0, c1, res, rate = f(b, A + i, zs)
        h = c0 or c1
        both += c0 and c1
        hits += h
        sh += h; sr += rate
        diff0 += h != res[C(0)]
        for z in zs:
            if z < 0 and res[z] and not h:
                viol[z] += 1
            if z > 0 and h and not res[z]:
                viol[z] += 1
    print(f"b={b} q={q} A={A} n={n} hits={hits} both_cases={both} hit!=accept(0): {diff0}")
    for z in zs:
        if z != 0:
            side = "lower accept(z)<=hit" if z < 0 else "upper hit<=accept(z)"
            print(f"  z={z}*1 ({float(z*b):+.4f}/b) {side}: violations {viol[z]}")
    print(f"  sum hit - sum rate = {sh - sr:.6f} (floats, error < 1e-6); 50b/K+64 at K=1: {50*b+64}")


if __name__ == "__main__":
    main()
