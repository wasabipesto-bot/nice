# Audit 19, round 13 phase 1: the constant chains, recomputed from the frozen statements and R13Defs, exact rationals.
# Square roots are removed by squaring (all compared quantities are positive). i runs over 21..57 and, where the
# statement has no upper bound on i (Tst only says 21 <= i), also up to 200.
from fractions import Fraction as Fr
from math import gcd, isqrt
def cdiv(a, b): return (a + b - 1) // b
def E39(m): return cdiv(111 * m, 1250)
def T39(m): return (E39(m) - 5) // 2
U = {9: Fr(442, 10000), 10: Fr(31251, 1000000), 11: Fr(221, 10000), 12: Fr(15626, 1000000), 13: Fr(11049, 1000000),
     14: Fr(7814, 1000000), 15: Fr(5527, 1000000), 16: Fr(3913, 1000000), 17: Fr(2780, 1000000), 18: Fr(2001, 1000000)}
def uk(k): return U.get(k, Fr(0))
kfst = {1: 9, 8: 9, 9: 11}; klst = {1: 14, 8: 17, 9: 17}; gd = {1: 1, 8: 4, 9: 9}; K = {1: 9, 8: 72, 9: 9}
def cg(g): return 3 if g == 1 else 1
fails = []; notes = []
def chk(name, ok, info=''):
    if not ok: fails.append((name, info))
I_ALL = list(range(21, 201))
# (0) the checker's E equals E39, T/m, 2T+5 <= E, E >= 8
for i in I_ALL:
    m = 9 * 2 ** i
    chk('E', (111 * m + 1249) // 1250 == E39(m), i)
    chk('T/m', Fr(T39(m), m) >= Fr(4439, 100000), i)
    chk('2T+5<=E', 2 * T39(m) + 5 <= E39(m), i)
# (1) A1 ubound_r: for r in [2^k, T]: (1 + r^2/(4T^2))/sqrt r, decreasing there (r < 1.1547 T), max at r = 2^k;
#     for r in [T, m/d]: sqrt(r)/T <= sqrt(m/d)/T. (r <= m/d because gcd(m, X) = d in the rows.)
worst = None
for d in (1, 8, 9):
    for k in range(kfst[d], klst[d] + 2):
        u = uk(k)
        for i in I_ALL:
            m = 9 * 2 ** i; T = T39(m); r = 2 ** k
            chk('A1 2^k<T', r < T, (d, k, i))
            lhs = (1 + Fr(r * r, 4 * T * T)) ** 2; rhs = u * u * r          # first bound squared
            chk('A1 first', lhs < rhs, (d, k, i))
            rel = 1 - (lhs / rhs) ** Fr(1, 2) if False else None
            marg = (rhs - lhs) / rhs                                        # relative margin of the squares
            if worst is None or marg < worst[0]: worst = (marg, d, k, i)
            chk('A1 second', Fr(m, d) < u * u * T * T, (d, k, i))
notes.append('A1: least relative margin of the squared first bound %.3e at (d,k,i)=%s (on |U| itself about half)'
             % (float(worst[0]), worst[1:]))
# least margin of the second bound
w2 = min((u2, d, k) for d in (1, 8, 9) for k in range(kfst[d], klst[d] + 2)
         for u2 in [1 - Fr(9 * 2 ** 21, d) / (uk(k) ** 2 * T39(9 * 2 ** 21) ** 2)])
notes.append('A1 second bound at i=21: least relative margin (squares) %.4f at (d,k)=%s' % (float(w2[0]), w2[1:]))
for d in (1, 8, 9):
    chk('u decreasing', all(uk(k + 1) < uk(k) for k in range(kfst[d], klst[d] + 1)) and uk(klst[d] + 1) > 0, d)
# (2) A2 cost13 at m = 9*2^21, T = .04439 m (worst case: every term decreases in T and in m), and at T39 for all i
def cost(d, m, T):
    g = gd[d]; s = Fr(0)
    for k in range(kfst[d], klst[d] + 1):
        s += (uk(k) - uk(k + 1)) * (2 * cg(g) * (g + Fr(K[d] * 2 ** k) / T) * Fr(m + 1, m))
    return s + uk(klst[d] + 1) * (2 * Fr(m + 1) / T) + Fr(8, (m + 1) ** 3)
for d in (1, 8, 9):
    m = Fr(9 * 2 ** 21); T = Fr(4439, 100000) * m
    c = cost(d, m, T); notes.append('A2 cost13 d=%d at the worst case: %.6f (margin %.6f)' % (d, float(c), float(Fr(1, 2) - c)))
    chk('A2', c < Fr(1, 2), d)
    for i in I_ALL:
        mm = 9 * 2 ** i; chk('A2 T39', cost(d, Fr(mm), Fr(T39(mm))) < Fr(1, 2), (d, i))
    # the text's form with the two -1/2 terms, for comparison
# (3) the subgroups: K*2^k divides m and is a multiple of g, for kfst <= k <= klst, i >= 21
for d in (1, 8, 9):
    for k in range(kfst[d], klst[d] + 1):
        chk('subgroup', (9 * 2 ** 21) % (K[d] * 2 ** k) == 0 and (K[d] * 2 ** k) % gd[d] == 0, (d, k))
# (4) inversion: c = 3.14*.04439
c = Fr(314, 100) * Fr(4439, 100000)
def le_root(bound, r, gam):   # r^(3/4)/(c sqrt(gam)) <= bound  <=>  r^3 <= (bound*c)^4 * gam^2
    return Fr(r) ** 3 <= (bound * c) ** 4 * gam ** 2
chk('inv odd 178', all(le_root(178, r, uk(9)) for r in (1, 3, 9)))
chk('inv odd 49', le_root(49, 1, uk(11)))
chk('inv even 6000', all(not le_root(3000, r, uk(9)) is False for r in (384,)) and Fr(384) ** 3 < (3000 * c) ** 4 * uk(9) ** 2)
chk('inv even 17500', Fr(1024) ** 3 < (8750 * c) ** 4 * uk(11) ** 2)
# the largest even r below 2^kfst dividing 9*2^i (d = 1, 8) and dividing 2^i (d = 9)
r18 = max(r for r in range(2, 512, 2) if (9 * 2 ** 21) % r == 0); r9 = max(r for r in range(2, 2048, 2) if (2 ** 21) % r == 0)
chk('Rev', r18 == 384 and r9 == 1024, (r18, r9))
notes.append('inversion: m*theta <= %.3f (178), %.3f (49); 2m*theta <= %.3f (6000), %.3f (17500)' % (
    float(9 ** 0.75 / (float(c) * float(uk(9)) ** 0.5)), float(1 / (float(c) * float(uk(11)) ** 0.5)),
    float(2 * 384 ** 0.75 / (float(c) * float(uk(9)) ** 0.5)), float(2 * 1024 ** 0.75 / (float(c) * float(uk(11)) ** 0.5))))
# theta <= .001 from sin >= 2 theta: theta^2 <= R^1.5/(4 gam T^2) with T >= .04439 M, M >= 9*2^21, R <= 1024, gam >= .0221
Tm = Fr(4439, 100000) * 9 * 2 ** 21
chk('theta13 .001', Fr(1024) ** 3 <= (Fr(1, 1000) ** 2 * 4 * Fr(221, 10000) * Tm ** 2) ** 2)
# (5) N2 with R1, R2, R3 for every i in 21..200
for i in I_ALL:
    m = 9 * 2 ** i; E = E39(m)
    for d in (1, 8):
        tmax = 5999; qmax = 4 * d * 384 - 2
        chk('R2 size', 324 * (m + 1) * d * tmax < m * m, (d, i))
        chk('R2 room', 3 * (m // (36 * d)) + 18 * qmax + 6 <= E, (d, i))
    qmax = 4 * 9 * 1024 - 2
    chk('R3 room', 3 * (m // 36) + 2 * qmax + 6 <= E, i)
    tp = (72 * (m + 1) * 17499 - 1) // m          # largest |t'| with m|t'| < 72(m+1)|t|, |t| <= 17499
    chk('t\' < 1261000', tp < 1261000, i)
    if i >= 27:
        chk('R1 size i>=27', 71 * 9 * tp * 2 * 2 ** 2 <= 10 * m, i)
        chk('R1 room', m // (4 * 9 * 2) + 4 * 2 * 2 + 6 <= E, i)
notes.append("N2: R1's size fails at i = 26: %s" % (not (71 * 9 * ((72 * (9 * 2 ** 26 + 1) * 17499 - 1) // (9 * 2 ** 26)) * 2 * 4 <= 10 * 9 * 2 ** 26)))
# (6) F2 for i in 21..57
least = None
for i in range(21, 58):
    m = 9 * 2 ** i; E = E39(m); L = cdiv(m + 1, 5)
    s1 = L - ((E - 1) + (m // 9 + 4)); s2 = L - 2 * (E - 1)
    chk('F2', s1 > 0 and s2 > 0, i)
    least = min(least or s1, s1, s2)
notes.append('F2: least slack %d' % least)
for n in notes: print(n)
print('FAILS:', fails if fails else 'none')
