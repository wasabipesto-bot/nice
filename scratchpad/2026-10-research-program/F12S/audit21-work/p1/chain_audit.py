"""Auditor's own recomputation of the scalar chain of TD 5-6 (round 15), exact rationals, no floats in a test.
pi is used only through 3.14 <= pi (as the text does). Square roots are removed by squaring (all quantities
positive). Exponents: i = 58..64, 70, 100, 200 (m = 3*2^i); P = 2^k for the K3/K5/K4 lines, k = 24..70.
"""
from fractions import Fraction as F
from math import isqrt
res = []
def chk(name, cond, margin=None):
    res.append((name, bool(cond), margin))
    if not cond: print('FAIL', name, margin)

c3 = F(314, 100)
for i in [58, 59, 60, 61, 62, 63, 64, 70, 100, 200]:
    m = 3 * 2 ** i; b = m + 1
    E = (84 * m + 999) // 1000; Ep = (116 * m + 999) // 1000; L = (b + 4) // 5
    T = (E - 5) // 2
    # A
    chk('A T >= .04199m i=%d' % i, F(T) >= F(4199, 100000) * m, F(T) / (F(4199, 100000) * m))
    chk('A 2b/T < 47.7 i=%d' % i, F(2 * b, T) < F(477, 10), F(477, 10) - F(2 * b, T))
    # B: even r, |U| >= .0012 impossible for r >= 700000: endpoints 700000 and T of (1 + r^2/4T^2)/sqrt r,
    # and sqrt(m/d)/T for r >= T (d >= 1)
    g = F(12, 10000)
    for r in (700000, T):
        lhs = (1 + F(r * r, 4 * T * T)) ** 2
        chk('B (1+r^2/4T^2)/sqrt r < .0012 at r=%s i=%d' % ('7e5' if r == 700000 else 'T', i), lhs < g * g * r, g * g * r / lhs)
    chk('B sqrt(m)/T < .0012 i=%d' % i, F(m, T * T) < g * g, g * g * T * T / m)
    # f(r) = r^-1/2 + r^3/2/(4T^2) is convex on r > 0 (second derivative positive): max on [7e5, T] at endpoints.
    # mtheta < 5.5e6 at r < 7e5: r^(3/4)/(3.14*.04199*sqrt(.0012)) < 5.5e6  <=>  r^3 < (5.5e6*3.14*.04199)^4 * .0012^2
    r = 700000; K = F(5500000) * c3 * F(4199, 100000)
    chk('B mtheta < 5.5e6 i=%d' % i, F(r) ** 3 < K ** 4 * g * g, K ** 4 * g * g / F(r) ** 3)
    # theta below .001 (to use sin x >= 3.14 x): r^(3/4)/(2 T sqrt g) < .001  <=> r^3 < (.002 T)^4 g^2
    chk('B theta < .001 i=%d' % i, F(r) ** 3 < (F(2, 1000) * T) ** 4 * g * g, None)
    # integer test at the largest sizes: |t| < 1.1e7, q < 4 d 7e5; D = 12, 3, 2 (d = 1, 8, 3)
    for d, D in ((1, 12), (8, 3), (3, 2)):
        tq = 11000000; qq = 4 * d * 700000
        chk('B int test size d=%d i=%d' % (d, i), F(71, 10) * d * tq * qq * D * D <= m, F(m) / (F(71, 10) * d * tq * qq * D * D))
        M = m // (d * D)
        chk('B int test room d=%d i=%d' % (d, i), F(M, 4) + 4 * qq * D <= E - 6, None)
    # C: odd r
    chk('C 47*.009+47.7*.0012+8/b^3 < .5 i=%d' % i, 47 * F(9, 1000) + F(477, 10) * g + F(8, b ** 3) < F(1, 2),
        F(1, 2) - (47 * F(9, 1000) + F(477, 10) * g))
    gm = F(9, 1000)
    for r in (1, 3):   # mtheta <= r^(3/4)/(3.14*.04199*sqrt gm) < 200  <=>  r^3 < (200*3.14*.04199)^4 gm^2
        K = 200 * c3 * F(4199, 100000)
        chk('C inversion r=%d |t|<200 i=%d' % (r, i), F(r) ** 3 < K ** 4 * gm * gm, K ** 4 * gm * gm / F(r) ** 3)
        chk('C theta < .001 r=%d i=%d' % (r, i), F(r) ** 3 < (F(2, 1000) * T) ** 4 * gm * gm, None)
    # D
    chk('D 1/(3.14*.04199) < 7.59', 1 / (c3 * F(4199, 100000)) < F(759, 100), F(759, 100) - 1 / (c3 * F(4199, 100000)))
    err = F(477, 10) * g + F(8, b ** 3) + 47 * 27 * F(47, T) ** 2 + 47 * F(648, T * T)
    chk('D whole error < .06 i=%d' % i, err < F(6, 100), F(6, 100) - err)
    chk('D q not | N: 1/q - 47*200/m >= 1/(2q), q <= 47, i=%d' % i, F(1, 47) - F(47 * 200, m) >= F(1, 94), None)
    chk('D nearest distance N|t|/(rqm) < .001 (N<=47,|t|<=200) i=%d' % i, F(47 * 200, m) < F(1, 1000), None)
    # E: K5a per row and pair (TD 6.1)
    rows = {1: dict(g=1, lam=3, l=3, P=2 ** i, c=F(8, 100), E0=E, pairs=[(1, t) for t in (5, 7, 11, 13, 17, 19, 23, 25, 29)], cap=F(1, 2), v=F(3, 1000)),
            8: dict(g=4, lam=3, l=6, P=2 ** (i - 3), c=F(8, 100), E0=E, pairs=[(4, 20), (4, 28)], cap=F(1, 2), v=F(3, 1000)),
            3: dict(g=3, lam=1, l=1, P=2 ** i, c=F(115, 1000), E0=Ep, pairs=[(1, 3), (3, 3)], cap=F(983, 1000), v=F(31, 100000))}
    for d, rw in rows.items():
        P = rw['P']; H0 = P // 10000; S = 4 * P // 100; R = 4 * P // 1000; N0 = m // rw['g']
        assert N0 == rw['l'] * P
        for (q, t) in rw['pairs']:
            from math import gcd
            s0 = F(rw['g'] * gcd(q, d // rw['g']), q)
            chk('E cube interval c: E0-7-2q lam H0 >= c m d=%d q=%d i=%d' % (d, q, i),
                rw['E0'] - 7 - 2 * q * rw['lam'] * H0 >= rw['c'] * m, None)
            dz = max(F(0), (s0 - rw['c'] * d * t / q) / 2) + F(d * t, m)
            chk('E |delta(0)| < %s d=%d q=%d t=%d i=%d' % (rw['cap'], d, q, t, i), dz < rw['cap'], rw['cap'] - dz)
            v = F(d * t * rw['lam'] * H0, m)
            chk('E drift <= v d=%d q=%d t=%d i=%d' % (d, q, t, i), v <= rw['v'], rw['v'] - v)
            spread = dz + 2 * v           # delta+ - delta- <= |delta(0)| + 2v (worst case), and <= max(...)
            chk('E delta+ - delta- < .9837 d=%d q=%d t=%d i=%d' % (d, q, t, i), spread < F(9837, 10000), F(9837, 10000) - spread)
            chk('E |delta| < 1 d=%d q=%d t=%d i=%d' % (d, q, t, i), dz + v < 1, None)
            arc = N0 * (1 - F(9837, 10000)) - 8
            chk('E arc > 4lR d=%d i=%d' % (d, i), arc > 4 * rw['l'] * R, arc / (4 * rw['l'] * R))
            chk('E square room l(2S+2) <= E0-3 d=%d i=%d' % (d, i), rw['l'] * (2 * S + 2) <= rw['E0'] - 3, None)
            chk('E 4/N0 margin covers V/m (|V| < g+1) d=%d i=%d' % (d, i), F(rw['g'] + 1, m) < F(4, N0) or F(rw['g'] + 1, m) <= F(4, N0), None)
    # J: thresholds
    chk('J E <= E\' and E + E\' <= L + 1 i=%d' % i, E <= Ep and E + Ep <= L + 1, L + 1 - E - Ep)
# J for every residue of m modulo 5000 (the inequality is periodic in m up to the linear part): m = 5000a + r
for r in range(5000):
    for a in (10 ** 12, 10 ** 12 + 1):
        m = 5000 * a + r; E = (84 * m + 999) // 1000; Ep = (116 * m + 999) // 1000; L = (m + 1 + 4) // 5
        assert E + Ep <= L + 1 and E <= Ep
res.append(('J all residues m mod 5000 (two lifts)', True, None))
# G, H, I with P = 2^k
for k in range(24, 71):
    P = 2 ** k; H0 = P // 10000; S = 4 * P // 100; R = 4 * P // 1000
    Mlo = F(R, P) - (F(P) / (c3 * 3000 * S)) ** 2 - F(P * P) / (c3 * c3 * R * S * 3000 ** 2)
    chk('G M > .003 k=%d' % k, Mlo > F(3, 1000), Mlo)
    if k >= 55:
        # (H0/P)(S/P) M sqrt P > 1  <=>  (H0 S M)^2 > P^3 ; with M >= .003
        chk('H positivity k=%d' % k, (H0 * S * F(3, 1000)) ** 2 > F(P) ** 3, (H0 * S * F(3, 1000)) ** 2 / F(P) ** 3)
        chk('I (16^2*81+27*29^2)*3000^3 < P k=%d' % k, (16 ** 2 * 81 + 27 * 29 ** 2) * 3000 ** 3 < P, None)
        # the actual largest q^2 rho0^2 and w^3 t^2 over NonCube41: d=1 (1,29): 1, 29^2; d=8 (4,28): 16, 28^2; d=3 (3,3): 729, 27*9
        mx = max(1 * 1 + 29 ** 2, 16 + 28 ** 2, 729 + 27 * 9)
        chk('I actual |q^2 rho0^2 nu^3| + |w^3 t^2 v1^3| < P k=%d' % k, mx * 3000 ** 3 < P, None)
bad = [r for r in res if not r[1]]
print('checks', len(res), 'failed', len(bad))
def mn(prefix):
    ms = [r[2] for r in res if r[0].startswith(prefix) and r[2] is not None]
    return float(min(ms)) if ms else None
for pre in ['A T', 'A 2b', 'B (1+r', 'B sqrt', 'B mtheta', 'B int test size', 'C 47', 'C inversion', 'D 1/', 'D whole',
            'E |delta(0)|', 'E drift', 'E delta+', 'E arc', 'G M', 'H pos', 'J E']:
    print('least margin/ratio of %-18s %s' % (pre, mn(pre)))
