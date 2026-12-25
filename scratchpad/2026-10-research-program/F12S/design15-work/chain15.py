"""Round 15 design, test T0: every scalar constant of three-dyadic sections 5 and 6 recomputed with exact
rationals at m = 3*2^i, i = 58..70 and i = 200 (all are monotone in m; the worst case is i = 58), in the form
in which the frozen statements use them.  One line per check; the script stops at the first failure.
"""
from fractions import Fraction as F
from math import gcd, isqrt
def E41(m): return (84 * m + 999) // 1000
def E41p(m): return (116 * m + 999) // 1000
def T41(m): return (E41(m) - 5) // 2
NonCube = {1: [(1, t) for t in (5, 7, 11, 13, 17, 19, 23, 25, 29)], 8: [(4, 20), (4, 28)], 3: [(1, 3), (3, 3)]}
g_ = {1: 1, 8: 4, 3: 3}; rho0 = {1: 1, 8: 1, 3: 9}; w_ = {1: 1, 8: 1, 3: 3}; Dint = {1: 12, 8: 3, 3: 2}
lam = {1: 3, 8: 3, 3: 1}; lstr = {1: 3, 8: 6, 3: 1}
worst = {}
def chk(name, cond, margin=None):
    assert cond, name
    if margin is not None:
        worst[name] = min(worst.get(name, margin), margin)
for i in list(range(58, 71)) + [200]:
    m = 3 * 2 ** i; b = m + 1; E = E41(m); Ep = E41p(m); T = T41(m)
    chk('A  T >= .04199 m', 100000 * T >= 4199 * m, F(100000 * T, 4199 * m))
    chk('A  2T + 5 <= E', 2 * T + 5 <= E)
    chk('A  2b/T < 47.7', F(2 * b, T) < F(477, 10), F(477, 10) - F(2 * b, T))
    # even r
    r = 700000
    chk('B  (1 + r^2/4T^2)^2 < .0012^2 r at r = 700000', (1 + F(r * r, 4 * T * T)) ** 2 < F(12, 10000) ** 2 * r,
        float(F(12, 10000) ** 2 * r / (1 + F(r * r, 4 * T * T)) ** 2))
    chk('B  700000 < T (so the first bound of (4) decreases up to T)', r < T)
    chk('B  r >= T: m/T^2 < .0012^2', F(m, T * T) < F(12, 10000) ** 2)
    chk('B  m theta < 5 500 000: r^3 < (5.5e6*3.14*.04199)^4 * .0012^2',
        r ** 3 < (5500000 * F(314, 100) * F(4199, 100000)) ** 4 * F(12, 10000) ** 2,
        float((5500000 * F(314, 100) * F(4199, 100000)) ** 4 * F(12, 10000) ** 2 / r ** 3))
    chk('B  theta < .001 (theta <= m theta/m)', F(5500000, m) < F(1, 1000))
    for d in (1, 8, 3):
        D = Dint[d]; tmax = 11000000; qmax = 4 * d * 700000
        chk('B  integer test size 71 d|t|q D^2 <= 10 m', 71 * d * tmax * qmax * D * D <= 10 * m,
            float(F(10 * m, 71 * d * tmax * qmax * D * D)))
        chk('B  integer test room m/(4dD) + 4qD + 6 <= E', m // (4 * d * D) + 4 * qmax * D + 6 <= E)
    # odd r
    chk('C  47*.009 + 47.7*.0012 + 8/b^3 < .5', 47 * F(9, 1000) + F(477, 10) * F(12, 10000) + F(8, b ** 3) < F(1, 2),
        float(F(1, 2) - (47 * F(9, 1000) + F(477, 10) * F(12, 10000) + F(8, b ** 3))))
    chk('C  inversion at r = 3, gamma = .009: 27 < (200*3.14*.04199)^4 * .009^2',
        27 < (200 * F(314, 100) * F(4199, 100000)) ** 4 * F(9, 1000) ** 2,
        float(((200 * F(314, 100) * F(4199, 100000)) ** 4 * F(9, 1000) ** 2 / 27)))
    chk('C  theta < .001', F(200, m) < F(1, 1000))
    # (7)
    chk('D  47*200/m <= 1/(2*47)', F(47 * 200, m) <= F(1, 94))
    err = F(477, 10) * F(12, 10000) + F(8, b ** 3) + 47 * 27 * F(47, T) ** 2 + 47 * F(648, T * T)
    chk('D  whole error < .06', err < F(6, 100), float(F(6, 100) - err))
    chk('D  1/(3.14*.04199) < 7.59', 1 / (F(314, 100) * F(4199, 100000)) < F(759, 100),
        float(F(759, 100) - 1 / (F(314, 100) * F(4199, 100000))))
    chk('D  C(3) = .578 >= 1/sqrt 3', F(578, 1000) ** 2 * 3 >= 1)
    chk('D  N|t|/(rqm) < .001', F(47 * 200, m) < F(1, 1000))
    # section 6
    for d in (1, 8, 3):
        g = g_[d]; l = lstr[d]; la = lam[d]; N0 = m // g; P = N0 // l
        chk('E  N0 = l P, P = 2^kcnt', N0 == l * P and m == g * N0 and P == 2 ** (i - 3 if d == 8 else i))
        H0 = P // 10000; S = 4 * P // 100; R = 4 * P // 1000; E0 = Ep if d == 3 else E
        cc = F(115, 1000) if d == 3 else F(8, 100); A = F(983, 1000) if d == 3 else F(1, 2)
        v = F(31, 100000) if d == 3 else F(3, 1000)
        for (q, t) in NonCube[d]:
            chk('E  gcd(q, d/g) = d/g', gcd(q, d // g) == d // g and l == (d // g) * la)
            s0 = F(g * gcd(q, d // g), q)
            sa = max(F(0), (s0 - cc * d * t / q) / 2) + F(d * t, m)
            chk('E  sa: |delta(0)| < %s (d = %d)' % (A, d), sa < A, float(A - sa))
            chk('E  sb: drift d|t| lam H0/m <= %s (d = %d)' % (v, d), F(d * t * la * H0, m) <= v, float(v - F(d * t * la * H0, m)))
            chk('E  delta+ - delta- <= .9837', max(sa + v, 2 * v) <= F(9837, 10000), float(F(9837, 10000) - max(sa + v, 2 * v)))
            chk('E  sc: N0 (1 - .9837) - 8 > 4 l R', N0 * F(163, 10000) - 8 > 4 * l * R, float((N0 * F(163, 10000) - 8) / (4 * l * R)))
            chk('E  sd: E0 - 7 - 2 q lam H0 >= c m', E0 - 7 - 2 * q * la * H0 >= cc * m, float((E0 - 7 - 2 * q * la * H0) / (cc * m)))
            chk('E  se: l (2S + 2) <= E0 - 3', l * (2 * S + 2) <= E0 - 3)
            chk('E  se with E: l (2S + 2) <= E - 3', l * (2 * S + 2) <= E - 3)
            chk('I  separation size (q^2 rho0^2 + w^3 t^2) 3000^3 < P', (q * q * rho0[d] ** 2 + w_[d] ** 3 * t * t) * 3000 ** 3 < P,
                float(F(P, (q * q * rho0[d] ** 2 + w_[d] ** 3 * t * t) * 3000 ** 3)))
            chk('F  U = Z q^2 lam: odd q, or q = 4 (2-part 2^4)', q % 2 == 1 or q == 4)
        chk('F  1600 H0 <= P', 1600 * H0 <= P)
        chk('F  1 <= H0, S <= P, 1 <= R <= P', 1 <= H0 and S <= P and 1 <= R <= P)
        Mm = F(R * R * S * S, P) - F(P * P * (R + S), 36024004)
        chk('G  mass: R^2 S^2/P - P^2 (R+S)/(2*3001)^2 >= .003 S^2 R', Mm >= F(3, 1000) * S * S * R, float(Mm / (S * S * R)))
        chk('H  positivity: (3 H0 S)^2 > 10^6 P^3', (3 * H0 * S) ** 2 > 10 ** 6 * P ** 3, float(F((3 * H0 * S) ** 2, 10 ** 6 * P ** 3)) ** .5)
    chk('I  text: (16^2*81 + 27*29^2) 3000^3 < 2^55', (16 * 16 * 81 + 27 * 29 * 29) * 3000 ** 3 < 2 ** 55)
    chk('F  (10): 1.25^2 * 256 * .0001 < 1', F(5, 4) ** 2 * 256 * F(1, 10000) < 1)
    chk('J  E <= E\' and E + E\' <= ceil(b/5) + 1', E <= Ep and E + Ep <= (b + 4) // 5 + 1, (b + 4) // 5 + 1 - E - Ep)
    chk('R2 half test: 2 D tau (qDm - m - 1) <= m^2 at q = 47, |t| = 200', 2 * 9 * 1600 * (47 * 9 * m - m - 1) <= m * m)
    chk('R2 half test: room m/24 + 3 q D + 6 <= E', m // 24 + 3 * 47 * 9 + 6 <= E)
    chk('W2 60 sqrt(m) < m/4', 60 * (isqrt(m) + 1) < m // 4)
for k in range(20, 71):
    P = 2 ** k; S = 4 * P // 100; R = 4 * P // 1000
    Mm = F(R * R * S * S, P) - F(P * P * (R + S), 36024004)
    chk('G  mass scalar for every k = 20..70', Mm >= F(3, 1000) * S * S * R, float(Mm / (S * S * R)))
for name in sorted(worst): print('%-78s least margin %s' % (name, worst[name] if not isinstance(worst[name], float) else '%.6g' % worst[name]))
print('ALL CHECKS PASSED')
