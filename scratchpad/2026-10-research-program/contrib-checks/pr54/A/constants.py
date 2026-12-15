# Referee A, PR 54: every inequality of the text that depends on m, exactly, at i = 56, 57, 58.
from fractions import Fraction as Fr
from math import isqrt, ceil, floor
for i in (55, 56, 57, 58):
    m = 9 * 2**i; b = m + 1
    E = -((-888 * m) // 10000); T = (E - 5) // 2
    print('--- i=%d m=%d E=%d T=%d' % (i, m, E, T))
    print(' T >= .04439m:', T >= Fr(4439, 100000) * m, ' 2b/T < 45.1:', Fr(2 * b, T) < Fr(451, 10))
    # section 3, even r: integer test 7.1 d|t| q D^2 <= m with q < 4 d 600000, |t| < 8.8e6
    for d, D in ((1, 9), (8, 9), (9, 2)):
        lhs = Fr(71, 10) * d * 8800000 * (4 * d * 600000) * D * D
        Mm = m // (d * D)
        lhs2 = Fr(Mm, 4) + 4 * (4 * d * 600000) * D
        print(' d=%d integer test: 7.1 d t q D^2 / m = %.4f (need <= 1); (M/4+4qD)/(E-6) = %.4f' % (d, lhs / m, lhs2 / (E - 6)))
    # r bound: (1 + r^2/(4T^2))/sqrt(r) >= .0013 forces r < 600000
    r = 600000
    print(' r=600000: (1+r^2/4T^2)^2/r < .0013^2:', (1 + Fr(r * r, 4 * T * T))**2 / r < Fr(13, 10000)**2)
    # section 3 odd q not dividing N: 143*700/m <= 1/(2*143)
    print(' 143*700/m <= 1/286:', Fr(143 * 700, m) <= Fr(1, 286))
    # half-integer test: M + 3qD <= E-6, remainder (D tau/m)(qD - beta) < 1/2 with tau = 8t
    Mh = m // 72
    print(' half: (M+3*143*9)/(E-6) = %.4f; 9*8*700*(143*9)/m = %.3g' % (Fr(Mh + 3 * 143 * 9, E - 6), 9 * 8 * 700 * 143 * 9 / m))
    # section 4: P per d; positivity (H0/P)(S/P) M sqrt(P) > 1 with M > .05, floors
    for d, P, lam in ((1, 2**i, 9), (8, 2**(i - 3), 9), (9, 2**i, 1)):
        H0 = P // 10000; S = 4 * P // 100; R = 6 * P // 100
        sq = isqrt(P)
        print(' sec4 d=%d: (H0/P)(S/P)(.05)sqrt(P) >= %.3f ; sep (32^2*9+71^2)200^3/P = %.3g ; E-7-2*32*lam*H0 >= .08m: %s' % (
            d, float(Fr(H0, P) * Fr(S, P) * Fr(5, 100) * sq), (32**2 * 9 + 71**2) * 200**3 / P, E - 7 - 2 * 32 * lam * H0 >= Fr(8, 100) * m))
        Mlow = Fr(R, P) - (Fr(P, 1) / (Fr(314, 100) * 200 * S))**2 - Fr(P * P, 1) / (Fr(314, 100)**2 * R * S * 200**2)
        if d == 8: print('   M lower bound (floors):', float(Mlow))
    # section 5: 32 R sqrt(m) < .001 m with R = 18432 ; R^2 J(J-1)/2 > m ; |eps| < .0001
    R = 18432; sm = isqrt(m) + 1
    J = (2 * isqrt(m)) // R
    print(' sec5: 32R sqrt(m)/(.001m) <= %.4f ; R^2J(J-1)/2/m = %.4f ; eps bound (8*3sqrt m+12)/m = %.2g' % (
        32 * R * sm / (m / 1000), R * R * J * (J - 1) / 2 / m, (24 * sm + 12) / m))
    print(' sec1: .0888m+m/9+4 < m/5:', Fr(888, 10000) * m + Fr(m, 9) + 4 < Fr(m, 5), '; m/16+4 < E:', Fr(m, 16) + 4 < E)
