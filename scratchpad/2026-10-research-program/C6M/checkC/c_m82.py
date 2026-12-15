# Referee C: Lemma 8.2 by exact polynomial arithmetic in q; regimes at more q.
from fractions import Fraction as Fr
import sys
sys.path.insert(0, '.')
from c_formulas import regimes, omega_direct, poly_omega
def pmul(a, b):
    r = [Fr(0)]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): r[i+j] += x*y
    return r
def padd(*ps):
    n = max(len(p) for p in ps); r = [Fr(0)]*n
    for p in ps:
        for i, x in enumerate(p): r[i] += x
    return r
def sc(c, a): return [c*x for x in a]
def shift(a, s):  # a(q) -> a(s+x)
    r = [Fr(0)]
    pw = [Fr(1)]
    for c in a:
        r = padd(r, sc(c, pw)); pw = pmul(pw, [Fr(s), Fr(1)])
    return r
for case in 'AB':
    if case == 'A':
        p = [Fr(1), Fr(30)]; E = [Fr(-2), Fr(6)]; om = [Fr(5589), Fr(-5357), Fr(306), Fr(192)]
    else:
        p = [Fr(7), Fr(30)]; E = [Fr(-1), Fr(6)]; om = [Fr(4649), Fr(-10273, 2), Fr(657, 2), Fr(192)]
    R = padd(E, [Fr(-11)]); S0 = sc(2, padd(E, [Fr(-7)])); S0p = padd(S0, [Fr(2)])
    p2 = pmul(p, p); p3 = pmul(p2, p); p4 = pmul(p3, p)
    # 1125 p^3 * (|S0| + 3|R| - 3|R||S0'|/p - (p+1) Om / p^3 - 847p/1125 + 34)
    poly = padd(sc(1125, pmul(p3, padd(S0, sc(3, R), [Fr(34)]))),
                sc(-3375, pmul(p2, pmul(R, S0p))),
                sc(-1125, pmul(padd(p, [Fr(1)]), om)),
                sc(-847, p4))
    print(case, "coeffs in x (q=24+x):", [str(c) for c in shift(poly, 24)])
    print(case, "leading q^4 coeff (should be 0):", poly[4] if len(poly) > 4 else 0)
for case in 'AB':
    for q in list(range(32, 44)):
        bad = regimes(q, case)[0]
        if bad: print("REGIME FAIL", case, q)
    print("regimes ok", case, "q=32..43")
