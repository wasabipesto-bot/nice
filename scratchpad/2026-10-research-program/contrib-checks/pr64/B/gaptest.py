# Test of the two-cube collision (PR64 sec. 3) on exact digits, own code.
# High cube digit at position k >= 0: digit k+1 of (x/m)^3 = floor(b * frac(b^k x^3 / m^3)) (long division, via pow).
# Low cube digit at k <= -1: digit -k-1 of the b-adic -x^3/m^3, via floor(b*frac(F(k)/m)) (XII5 Lemma 1(c)).
import sys, math, random
from fractions import Fraction as Fr
def cube_hi(m, x, k):
    b = m + 1; m3 = m**3
    r = pow(b, k, m3) * x**3 % m3
    return (r * b) // m3
def cube_lo(m, x, k):
    b = m + 1; X = x**3
    F = Fr(X * k * (k - 1), 2) + Fr(X * k, m) + Fr(X, m * m)
    z = (F / m) - math.floor(F / m)
    return math.floor(b * z)
def frac_pos(m, x, k):
    b = m + 1; X = x**3
    F = Fr(X * k * (k - 1), 2) + Fr(X * k, m) + Fr(X, m * m)
    z = (F / m) - math.floor(F / m)
    v = b * z
    return v - math.floor(v)
random.seed(64)
tested = fails = 0; byR = {}
for m in [4 * M for M in range(25000, 25000 + 4000)]:
    M = m // 4
    for y in range(1, 2 * M):
        c = pow(y, 3, 2 * M)
        if c == (M + 1) % (2 * M): eps = 1
        elif c == (M - 1) % (2 * M): eps = -1
        else: continue
        if math.gcd(y, M) != 1: continue
        x = 2 * y; A = (x**3 - 8 * eps) // (2 * m)
        R = Fr(y - eps, M).denominator
        if R == 1 or R == 7: continue
        T = 9 if R == 3 else R
        if (m // 2) % T: print('T does not divide m/2', m, x, R); fails += 1; continue
        for lam in (1, -1):
            d = lam * m // (2 * T)
            # all k in window range of size up to m/16 - |d| with congruence, test those with frac pos in [.47,.53]
            cnt = 0
            span = (m // 16 - m // (2 * T)) // T - 2
            if span < 2: continue
            for jj in range(60):
                    kb = lam * (2 + T * random.randrange(1, span))
                    r = next(r for r in range(T) if (2 * eps * (2 * (kb + r) + d - 1) + A) % T == 0)
                    k = kb + r
                    if lam == 1 and k < 2: continue
                    if lam == -1 and k > -1: continue
                    fp = frac_pos(m, x, k)
                    if not (Fr(47, 100) <= fp <= Fr(53, 100)): continue
                    if lam == 1: a, b2 = cube_hi(m, x, k), cube_hi(m, x, k + d)
                    else: a, b2 = cube_lo(m, x, k), cube_lo(m, x, k + d)
                    tested += 1; byR[R] = byR.get(R, 0) + 1
                    if a != b2: fails += 1; print('FAIL', m, x, eps, R, lam, k, a, b2)
print('tested', tested, 'fails', fails, 'by R', dict(sorted(byR.items())))
