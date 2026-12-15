"""Referee B, PR 56: exact checks of the explicit inequalities (own derivation)."""
from fractions import Fraction as F
from math import isqrt
def ceil(a): return -((-a.numerator) // a.denominator) if isinstance(a, F) else a
print('== pair exclusion with m-3: (E-1) + (m/9+4) < L = ceil((m+1)/5), every i = 21..57')
worst = None
for i in range(1, 58):
    m = 9 << i; E = ceil(F(111 * m, 1250)); L = ceil(F(m + 1, 5))
    ok = (E - 1) + (m // 9 + 4) < L
    if i >= 21: worst = min(worst or 10**30, L - (E - 1) - (m // 9 + 4))
    if i in (8, 9, 10, 11, 12, 15, 20, 21, 57) or not ok and i >= 21: print(' i', i, 'E', E, 'L', L, 'slack', L - (E - 1) - (m // 9 + 4), ok)
print(' minimum slack over 21..57:', worst)
print('== T = floor((E-5)/2) >= .04439 m for i = 21..57')
print(' ', all(F((ceil(F(111 * (9 << i), 1250)) - 5) // 2) >= F(4439, 100000) * (9 << i) for i in range(21, 58)))
# caps |U| < u_k for r >= 2^k, at m0 (worst: T smallest relative), using f(r) = (1 + r^2/4T^2)/sqrt r decreasing to T,
# then sqrt(m/d)/T.  Exact via squares.
u = dict(zip(range(9, 19), map(F, ['.0442', '.031251', '.0221', '.015626', '.011049', '.007814', '.005527', '.003913', '.002780', '.002001'])))
s = F(4439, 100000)
for i in (21, 22, 30, 57):
    m = 9 << i; T = s * m; beta = F(m + 1, m)
    for d, g, cg, K, k0, last in ((1, 1, 3, 9, 9, 14), (8, 4, 1, 72, 9, 17), (9, 9, 1, 9, 11, 17)):
        capok = True
        for k in range(k0, last + 2):
            r = 2 ** k
            capok &= (1 + F(r * r) / (4 * T * T)) ** 2 < r * u[k] ** 2 and F(m, d) < (T * u[k]) ** 2
        cost = F(8, (m + 1) ** 3)
        for k in range(k0, last + 1):
            Mk = 2 * cg * (g + F(K * 2 ** k) / T) * beta - F(1, 2)
            cost += (u[k] - u[k + 1]) * Mk
        cost += u[last + 1] * F('44.6')
        print(' i', i, 'd', d, 'caps ok', capok, 'cost', float(cost))
    print('  2b/T - .5 =', float(2 * (m + 1) / T - F(1, 2)))
print('== inversion: m*theta bounds (r^(3/4)/(3.14*.04439*sqrt(gamma))), using r^3 < (bound*3.14*s)^4 * gamma^2')
for name, r, g, bd in (('(3) d=1,8', 9, u[9], 178), ('(3) d=9', 1, u[11], 49), ('(4) d=1,8 |t|/2', 384, u[9], 3000), ('(4) d=9 |t|/2', 1024, u[11], 8750)):
    val = (r ** 0.75) / (3.14 * 0.04439 * float(g) ** 0.5)
    exact = F(r) ** 3 < (bd * F(314, 100) * s) ** 4 * g ** 2
    print(' ', name, 'bound', round(val, 3), '<=', bd, exact)
print('== §3 window fits: 3P + 2qD <= E - 6 at i = 21')
m = 9 << 21; E = ceil(F(111 * m, 1250))
for d, D, rmax in ((1, 9, 384), (8, 9, 384), (9, 1, 1024)):
    P = m // (4 * d * D); qmax = 4 * d * rmax - 1
    print('  d', d, '3P+2qD', 3 * P + 2 * qmax * D, 'E-6', E - 6, 3 * P + 2 * qmax * D <= E - 6)
print('  second reflection (i>=27): m/72 + 16 <= E-6 at 27:', (9 << 27) // 72 + 16 <= ceil(F(111 * (9 << 27), 1250)) - 6)
print('== 2 eps < 1/9: eps = 2 beta d D |t|/m')
for i in (21,):
    m = 9 << i; beta = F(m + 1, m)
    for d, D, t in ((1, 9, 5999), (8, 9, 5999), (9, 1, 17499)):
        eps = 2 * beta * d * D * t / m; print('  d', d, '2eps', float(2 * eps), 2 * eps < F(1, 9))
print('  |t\'| < 4 m eps <= 8 beta 9 17500 =', float(8 * F((9 << 21) + 1, 9 << 21) * 9 * 17500), '< 1261000')
for i in (26, 27):
    print('  7.1*9*1261000*2*4 =', 7.1 * 9 * 1261000 * 8, '<= m =', 9 << i, 7.1 * 9 * 1261000 * 8 <= (9 << i))
print('== exact denominator of X P^2 / m (second difference) = Z * 2^(i-4)/9 (d=1), Z*2^(i-7)/9 (d=8):')
for i in (21, 40):
    m = 9 << i
    for d, Z in ((1, 7 ** 3), (8, 5 ** 3)):
        D = 9; P = F(m, 4 * d * D); X = d * Z
        print('  i', i, 'd', d, 'X P^2/m mod 1 =', (X * P * P / m) % 1, ' X P^2 integer?', (X * P * P).denominator == 1)
