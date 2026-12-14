"""Referee A, PR16: exact exponent ledger and small algebraic identities. Own code, stdlib only.
Every comparison  sum_i c_i H^{a_i} < c H^{e}  (all a_i < e) is checked at the smallest admissible H
(log10 H >= 4*(z+1) >= 964); the left/right ratio decreases in H, so it then holds for all admissible H.
Inputs used: H >= 10^964, 100 L0^2 <= H (so L0 <= H^(1/2)/10), 20K^3 <= H, m >= H^10000, q,g >= H^10000 in B,
q >= H^10000 in A (q > H and the scale gap), g <= H in A."""
from fractions import Fraction as Fr
from math import gcd, log10
import random

LH = 964  # minimal log10 H
res = []
def cmp(name, lhs, rhs, strict=True):
    """lhs: list of (coef, exponent) with coef>0 meaning coef*H^exp; rhs: (coef, exp). Uses
    sum <= (sum coefs) H^max. Rational exponents allowed."""
    c = sum(Fr(x) for x, _ in lhs); a = max(Fr(e) for _, e in lhs)
    rc, re = rhs
    # need c*H^a < rc*H^re  <=>  log10(c/rc) < (re-a)*log10 H ; check at LH with margin
    margin = (re - a) * LH - (log10(c) - log10(rc))
    ok = (re >= a) and margin > (1e-9 if strict else -1e-9)
    res.append((ok, name, float(margin)))

h = Fr(1, 2)  # L0 <= H^(1/2)/10 -> represent 20 L0 as 2 H^(1/2)
for a in (4, 5, 142):
    # 20L0(V^-2 + 2V^4/m) < 1/(4V), m >= H^10000
    cmp(f'bin big d_j a={a}', [(2, h - 2*a), (4, h + 4*a - 10000)], (Fr(1, 4), -a))
    # V^8 (4/V^11 + 12 L0/q) < 1/(4V), q >= H^10000, 12 L0 <= 1.2 H^(1/2)
    cmp(f'bin tail a={a}', [(4, -3*a), (Fr(12, 10), 8*a + h - 10000)], (Fr(1, 4), -a))
    # 2V^11/q < V^-8
    cmp(f'bin uniq a={a}', [(2, 11*a - 10000)], (1, -8*a))
    # e0 != 0 for g<=H: 16 H^2 V^5 < m
    cmp(f'e0 nonzero a={a}', [(16, 2 + 5*a)], (1, 10000))
    # (9): 18 H^23 V^5 < m
    cmp(f'(9) size a={a}', [(18, 23 + 5*a)], (1, 10000))
# relation for A at a=4: t=2|p| <= 16 H V^5? check 2|p| = 2 r |z| <= 2 * gV^4 * 8V = 16 H^21 <= H^22
cmp('t <= H^22', [(16, 21)], (1, 22), strict=False)
cmp('|tau| = e0 <= 2Vr <= 2H^21 <= H^22', [(2, 21)], (1, 22), strict=False)
# (10): 4 H^2000 V^15 < H^10000 (V = H^142)
cmp('(10) isolate size', [(4, 2000 + 15*142)], (1, 10000))
cmp('(10) 2H^2000/g < H^-142', [(2, 2000 - 10000)], (1, -142))
cmp('(10) |l| <= 2H^2000 (H^2000 b/2 + H^2000)/b', [(Fr(1, 2), 2000), (1, 2000 - 10000)], (2, 2000))
# (11)
cmp('r_h <= g V^4 <= H^569', [(1, 1 + 4*142)], (1, 569), strict=False)
cmp('|z| <= 8V <= H^143', [(8, 142)], (1, 143), strict=False)
cmp('|z|^2|A^| <= H*4H^22', [(4, 23)], (4, 23), strict=False)
# lift additivity: 4 * H^(3*569) * (r_h |z_h| <= H^(569+143)) < b
cmp('triple relation 4H^(4*569+143) < b', [(4, 4*569 + 143)], (1, 10000))
cmp('h0 lift denominator gV^4 <= H^21 (a=5)', [(1, 1 + 20)], (1, 21), strict=False)
cmp('3S numerator 3H^1850 <= H^2000', [(3, 3*569 + 143)], (1, 2000))
# section 5
cmp('H^-141 + H^-9998 < eta/2', [(1, -141), (1, -9998)], (Fr(1, 2), -140))
cmp('W(C) <= 1 + (H+H^2)H <= H^4', [(1, 0), (1, 2), (1, 3)], (1, 4))
cmp('W(P) <= 2 W(C) <= H^5', [(2, 4)], (1, 5))
cmp('(6) 1/(4H^3) >= H^-4', [(1, -4)], (Fr(1, 4), -3), strict=False)
cmp('Q^ <= 2 eta W(P) + eta W(C) + eta', [(2, -135), (1, -136), (1, -140)], (1, -134))
cmp('W(Q) <= H^10 + H^5 <= H^11', [(1, 10), (1, 5)], (1, 11))
# section 6
cmp('||U||inf <= W(P)/c <= H^5 H^2', [(1, 7)], (1, 7), strict=False)
cmp('||U-U^2|| <= H^-61.5 H^4 <= H^-57', [(1, Fr(-123, 2) + 4)], (1, -57))
cmp('||D||^2 <= 4H^23 H^5 H^4 <= H^34', [(4, 32)], (1, 34))
cmp('CS: 6 H^17 H^-57 = 6H^-40 (RHS)', [(6, -40)], (6, -40), strict=False)
cmp('|L(U-G(U))| <= (1+2H^7)H^-57 <= H^-49', [(1, -57), (2, -50)], (1, -49))
cmp('H^-4 - H^-49 >= H^-4/2 : H^-49 <= H^-4/2', [(1, -49)], (Fr(1, 2), -4))
cmp('final: 6H^-40 < (1/2)H^-25', [(6, -40)], (Fr(1, 2), -25))
# E mass: deletions (12K^3+2 <= H) / b and non-long (2K^3+4 <= H) * m/H^10000 / b  <= H^-9998
cmp('E mass', [(1, 1 - 10000), (1, 1 - 10000)], (1, -9998))
# anchor: m/(4H) >= 2t + 10 with t <= K m / H^10000 <= H m/H^10000, m >= H^10000
cmp('anchor piece: 2H^(1-10000) + 10 H^-10000 <= 1/(4H)  (divided by m)', [(2, 1 - 10000), (10, -10000)], (Fr(1, 4), -1))
cmp('some run long: k m/H^10000 < b/5', [(5, 1 - 10000)], (1, 0))

bad = [r for r in res if not r[0]]
for ok, name, mg in res:
    print(('OK  ' if ok else 'FAIL'), name, f'margin(log10)={mg:.1f}')
print('comparisons', len(res), 'failures', len(bad))

# scale budget: for K = 2..400, z = 30K^3: 4(z+1)*10^(20K^3+4) <= 10^z  and the list count
fails = 0
for K in range(2, 401):
    z = 30 * K**3
    if not (log10(4*(z+1)) + 20*K**3 + 4 <= z): fails += 1
    if not (K - 1 + K*K + 2 + 3*(K**3 + 2) <= 5*K**3): fails += 1
    if not (log10(20*K**3) <= 4*(z+1)): fails += 1  # 20K^3 <= H_0 <= H
# exact integer form at K=2,3,4
for K in (2, 3, 4):
    z = 30 * K**3
    assert 4*(z+1) * 10**(20*K**3 + 4) <= 10**z
    # minimal z for which the scale budget closes (other conditions are trivially met)
    zmin = next(zz for zz in range(1, z+1) if 4*(zz+1)*10**(20*K**3+4) <= 10**zz)
    print(f'K={K} (k={K-1}): z=30K^3={z}; list size bound 5K^3={5*K**3}; minimal z closing the budget = {zmin}')
print('scale-budget failures K=2..400:', fails)
# L0 <= 5*10^(z+1) given log10 m < 10^(z+1): log2 b <= 10^(z+1)*log2(10) + 1
print('L0 bound: 10 + 3.3220*10^(z+1) + 1 <= 5*10^(z+1):', 10 + 3.3220*10 + 1 <= 5*10)

# algebra: isolate / lift / d_j formula on random small data
random.seed(5); f = 0; tested = 0
for _ in range(20000):
    m = random.randint(2, 3000); b = m + 1
    g = random.choice([d for d in range(1, m+1) if m % d == 0]); q = m // g
    X = g * random.randint(-50, 50)
    if gcd(X // g if X else 0, q) != 1 and X != 0: continue
    if X == 0: continue
    h = random.randint(-(b//2) + 1, b//2); j = random.randint(-30, 30)
    if h % b == 0: continue
    nu = h + j*b
    dj = m // gcd(nu * X, m)
    if dj != q // gcd(h + j, q): f += 1
    fr = Fr(nu, m); p, r = fr.numerator, fr.denominator
    if (r*h + p) % b: f += 1
    if (g * dj) % r: f += 1
    tested += 1
print('lift/d_j identities tested', tested, 'failures', f)
