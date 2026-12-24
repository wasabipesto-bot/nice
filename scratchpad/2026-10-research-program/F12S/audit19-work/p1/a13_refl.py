# Audit 19: R2 three_centres and R3 two_centres on exact instances at i = 21, 22 (my construction).
# Phase F(k) = X*C(k,2) + X*k/m + c0 (c0 random rational), label = floor((m+1)*fract(F/m)).
# R2: for every first centre z (the progression of (5)), one of the pairs (z + jP -/+ 9q), j = 0, 1, 2 collides.
# R3 (d = 9) with q = 6 and 3 does not divide H: the conclusion's t' cannot exist (2Z mod m is near +-m/3), so a
# pair (z -/+ q) or (z + 2P -/+ q) must collide. Controls: the same at z + 1 (not a centre).
import random
from fractions import Fraction as Fr
random.seed(1913)
def lab(m, X, c0, k):
    F = Fr(X * k * (k - 1), 2) + Fr(X * k, m) + c0
    u = F / m; fr = u - (u.numerator // u.denominator)
    v = (m + 1) * fr
    return v.numerator // v.denominator
def centre(t, H, M, start):
    # smallest z >= start with t(2z-1) + 2H = 0 mod M
    for z in range(start, start + M):
        if (t * (2 * z - 1) + 2 * H) % M == 0: return z
    return None
res = {'R2': [0, 0], 'R2ctl': [0, 0], 'R3': [0, 0], 'R3ctl': [0, 0], 'R3conc': [0, 0]}
for i in (21, 22):
    m = 9 * 2 ** i
    E = (111 * m + 1249) // 1250
    for trial in range(60):
        # R2
        d = random.choice((1, 8)); D = 9; M = m // (d * D); P = M // 4
        q = 2; H = random.randrange(1, 10 ** 6, 2)
        while True:
            t = random.choice((-1, 1)) * (4 * random.randrange(0, 1500) + 2)
            Z = (m * H + t) // q
            if Z % 3 != 0 and Z % 2 == 1: break
        X = d * Z; c0 = Fr(random.randrange(10 ** 9), 10 ** 9 + 7)
        assert 324 * (m + 1) * d * abs(t) < m * m
        lo = random.randrange(-10 ** 6, 10 ** 6)
        z = centre(t, H, M, lo + D * q)
        for name, zz in (('R2', z), ('R2ctl', z + 1)):
            hit = any(lab(m, X, c0, zz + j * P - D * q) == lab(m, X, c0, zz + j * P + D * q) for j in range(3))
            res[name][0 if hit else 1] += 1
        # R3, d = 9, D = 1, q = 6, t = 18 (mod 36), H odd and prime to 3
        M = m // 9; P = M // 4; q = 6
        H = random.randrange(1, 10 ** 6, 2)
        while H % 3 == 0: H = random.randrange(1, 10 ** 6, 2)
        t = random.choice((-1, 1)) * (36 * random.randrange(0, 400) + 18)
        assert (m * H + t) % q == 0
        Z = (m * H + t) // q; assert Z % 2 == 1 and Z % 3 == 0
        X = 9 * Z; c0 = Fr(random.randrange(10 ** 9), 10 ** 9 + 7)
        # can the conclusion of R3 hold?  t' = 2Z - m H', H' odd, m|t'| < 72(m+1)|t|
        r = (2 * Z) % m; conc = any((2 * Z - tp) % m == 0 and ((2 * Z - tp) // m) % 2 == 1 and m * abs(tp) < 72 * (m + 1) * abs(t)
                                    for tp in (r, r - m, r - 2 * m, r + m))
        res['R3conc'][0 if conc else 1] += 1
        lo = random.randrange(-10 ** 6, 10 ** 6)
        z = centre(t, H, M, lo + q)
        for name, zz in (('R3', z), ('R3ctl', z + 1)):
            hit = any(lab(m, X, c0, zz + j * 2 * P - q) == lab(m, X, c0, zz + j * 2 * P + q) for j in range(2))
            res[name][0 if hit else 1] += 1
print('[collision, none]:', res)
print('R2 must collide every time:', res['R2'][1] == 0, '; R3 without its conclusion must collide every time:',
      res['R3'][1] == 0 or res['R3conc'][0] > 0)
