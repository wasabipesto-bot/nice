# Audit 17 (round 12, phase 1): the constant chains of ND / the frozen statements, recomputed independently.
# Exact rationals where possible; square roots and powers as 50-digit decimals, compared with a stated margin.
# Assumes only: the definitions of R12Defs (E39, T39, H0c, Scn, Rcn, lamc, lstr, kcnt, NonCube) and the
# hypotheses/conclusions of the frozen statements named on each line. Evaluated at m0 = 9*2^58 (the least m);
# each line notes why it is monotone in m (all bounds are of the form c/m^a or c*m^a against a fixed constant).
from fractions import Fraction as Fr
from decimal import Decimal as D, getcontext
from math import gcd, isqrt
getcontext().prec = 50
def cdiv(a, b): return -((-a) // b)
def E39(m): return cdiv(111 * m, 1250)
def T39(m): return (E39(m) - 5) // 2
def sq(x): return D(x.numerator) / D(x.denominator) if isinstance(x, Fr) else D(x)
out = []
def line(name, val, bound, kind='<'):
    v, b = sq(val), sq(bound)
    ok = v < b if kind == '<' else (v <= b if kind == '<=' else v > b)
    marg = (b - v) if kind in '<=' else (v - b)
    rel = marg / abs(b) if b != 0 else D(0)
    out.append((name, ok, v, b, marg, rel))
m = 9 * 2 ** 58; b = m + 1; E = E39(m); T = T39(m)
PI_LO = D('3.14159265358979323846264338327950288')
# --- ND §3 -------------------------------------------------------------------------------------------------
line('T/m >= .04439 (T39)', Fr(T, m), Fr(4439, 100000), '>')
line('2b/T < 45.1 (C4b->C5,C6)', Fr(2 * b, T), Fr(451, 10))
line('(1+r^2/4T^2)/sqrt r at r=600000 < .0013 (C4)', (1 + D(600000) ** 2 / (4 * D(T) ** 2)) / D(600000).sqrt(), D('0.0013'))
line('designer form (1+1/400)/sqrt 600000 < .0013', (1 + D(1) / 400) / D(600000).sqrt(), D('0.0013'))
line('sqrt(m)/T (r>=T branch) < .0013', D(m).sqrt() / T, D('0.0013'))
mt = D(600000) ** (D(3) / 4) / (D('3.14') * D('0.04439') * D('0.0013').sqrt())
line('m*theta even r: 600000^(3/4)/(3.14*.04439*sqrt .0013) < 4.4e6', mt, D(4400000))
line('theta < .001 at even r (needed for sin >= 3.14x)', D(600000) ** (D(3) / 4) / (2 * T * D('0.0013').sqrt()), D('0.001'))
for d, Dd in ((1, 9), (8, 9), (9, 2)):
    q = 4 * d * 600000      # q = 2N < 4d*600000
    line('R1 size at even r, d=%d: 7.1 d |t| q D^2 <= m' % d, Fr(71, 10) * d * 8800000 * q * Dd ** 2, m, '<=')
    line('R1 room at even r, d=%d: m/(4dD)+4qD+6 <= E' % d, m // (4 * d * Dd) + 4 * q * Dd + 6, E, '<=')
odd_sum = 143 * Fr(3, 1000) + Fr(13, 10000) * Fr(2 * b, T) + Fr(8, b ** 3)
line('C5: 143*.003 + .0013*(2b/T) + 8/b^3 < 1/2', odd_sum, Fr(1, 2))
tp = D(9) ** (D(3) / 4) / (D('3.14') * D('0.04439') * D('0.003').sqrt())
line("C5: |t'| <= 9^(3/4)/(3.14*.04439*sqrt .003) < 700", tp, D(700))
err5 = Fr(13, 10000) * Fr(2 * b, T) + 143 * 27 * Fr(143, T) ** 2 + 143 * Fr(648, T ** 2) + Fr(8, b ** 3)
line('C6: whole error of (5) < .06', err5, Fr(6, 100))
line('C6: 1/(3.14*.04439) < 7.18', 1 / (D('3.14') * D('0.04439')), D('7.18'))
line('C6: 1/sqrt3 <= C(3)=.578', 1 / D(3).sqrt(), D('0.578'), '<=')
line('C6: theta >= 1/q - 143*700/m >= 1/(2q) at q=143', Fr(1, 143) - Fr(143 * 700, m), Fr(1, 286), '>')
line('C6: nearest distance N|t|/(rqm) < .001', Fr(143 * 700, m), Fr(1, 1000))
# C7 sizes (R1 at q = 2 mod 4, R2)
for d, Dd in ((1, 9), (8, 9), (9, 2)):
    line('C7->R1 size d=%d (q<=143,|t|<=700)' % d, Fr(71, 10) * d * 700 * 143 * Dd ** 2, m, '<=')
line('R2 room: m/72 + 3*143*9 <= E-6', m // 72 + 3 * 143 * 9, E - 6, '<=')
# --- ND §4 -------------------------------------------------------------------------------------------------
def H0c(P): return P // 10000
def Scn(P): return 4 * P // 100
def Rcn(P): return 6 * P // 100
for k in (20, 55, 58):
    P = 2 ** k; S = Scn(P); R = Rcn(P)
    sinlo = D('3.14') * 200 / P     # sin(pi*200/P) >= 3.14*200/P (200/P < .001)
    M = D(R) / P - (1 / (S * sinlo)) ** 2 - D(1) / (R * S * sinlo ** 2)
    line('K3 mass lower bound at P=2^%d > .05' % k, M, D('0.05'), '>')
for k in (55, 58):
    P = 2 ** k
    pos = D(H0c(P)) / P * D(Scn(P)) / P * D('0.05') * D(P).sqrt()
    line('K5 positivity (H0/P)(S/P)*.05*sqrt P > 1 at P=2^%d' % k, pos, D(1), '>')
line('K4: (32^2*9+71^2)*200^3 < 2^55', (32 ** 2 * 9 + 71 ** 2) * 200 ** 3, 2 ** 55)
line('K2: 1.25^2*1024*.0001 < 1 (i.e. 1600 H0 <= P)', Fr(5, 4) ** 2 * 1024 * Fr(1, 10000), 1)
# K5a: delta(0) per NonCube pair, the drift, the arc
NONC = {1: [(1, t) for t in (5,7,11,13,17,19,23,25,29,31,35,37,41,43,47,49,53,55,59,61,65,67,71)] + [(4,20),(4,28),(4,44)],
        8: [(4,52),(4,68),(8,40),(8,56),(20,4),(20,28),(20,44),(20,52),(28,4),(28,20),(28,44),(28,52)],
        9: [(5, 3), (5, 9)]}
G = {1: 1, 8: 4, 9: 9}; LAM = {1: 9, 8: 9, 9: 1}; LST = {1: 9, 8: 18, 9: 1}
worst = None
for d in (1, 8, 9):
    g = G[d]; kc = 58 - 3 if d == 8 else 58; P = 2 ** kc; H0 = H0c(P); S = Scn(P); R = Rcn(P)
    N0 = m // g; assert N0 == LST[d] * P
    for q, t in NONC[d]:
        s0 = Fr(g * gcd(q, d // g), q)
        dl = max(Fr(0), (s0 - Fr(8, 100) * d * t / q) / 2) + Fr(d * t, m)
        if worst is None or dl > worst[0]: worst = (dl, d, q, t)
        drift = Fr(d * t * LAM[d] * H0, m)
        assert drift <= Fr(71, 10000), (d, q, t, drift)
        assert E - 7 - 2 * q * LAM[d] * H0 >= Fr(8, 100) * m
    line('K5a |delta(0)| < .69, worst d=%d' % d, max(max(Fr(0), (Fr(G[d] * gcd(q, d // G[d]), q) - Fr(8, 100) * d * t / q) / 2) + Fr(d * t, m) for q, t in NONC[d]), Fr(69, 100))
    line('K5a drift d|t|lam H0/m <= .0071, d=%d' % d, max(Fr(d * t * LAM[d] * H0, m) for q, t in NONC[d]), Fr(71, 10000), '<=')
    arc = (1 - Fr(71, 100)) * N0 - 8
    line('K5a arc (7) length > 4lR, d=%d' % d, 4 * LST[d] * R, arc)
    line('K5a squares l(2S+2) <= E-3, d=%d' % d, LST[d] * (2 * S + 2), E - 3, '<=')
print('worst |delta(0)| pair:', worst[1:], float(worst[0]))
# --- ND §5 -------------------------------------------------------------------------------------------------
Rr = 18432; sm = D(m).sqrt()
line('arc: 32 R sqrt m < .001 m', 32 * Rr * sm, D(m) / 1000)
J = isqrt(4 * m) // Rr
line('arc: R^2 J(J-1)/2 > m', Fr(Rr * Rr * J * (J - 1), 2), m, '>')
line('arc: |eps(k)| <= 8*3sqrt m/m + 3*alpha*g/m + 8/m^2 < .0001', 24 / sm + D(3 * 4) / m + D(8) / D(m) ** 2, D('0.0001'))
line('arc: walk stays in the window: m/16 + 2R + R*J + R <= E - 5', Fr(m, 16) + 2 * Rr + Rr * J + Rr, E - 5, '<=')
# --- ND §1, §6 ---------------------------------------------------------------------------------------------
L = cdiv(b, 5)
line('F5: L - (m/9 + 4) >= E', E, L - (m // 9 + 4), '<=')
line('F6: 5L - m in [1,4]', 5 * L - m, 4, '<=')
# report
w = max(len(o[0]) for o in out)
for name, ok, v, bd, marg, rel in out:
    print('%-*s %s  value %.9g  bound %.9g  margin %.4g (rel %.3g)' % (w, name, 'PASS' if ok else 'FAIL', v, bd, marg, rel))
print('ALL PASS' if all(o[1] for o in out) else 'SOME FAIL')
