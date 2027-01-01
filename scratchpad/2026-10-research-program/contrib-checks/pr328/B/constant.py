#!/usr/bin/env python3
# pr328 referee B: the constants in exact rationals with rigorous rational bounds on pi.
# pi from Machin's formula pi = 16 atan(1/5) - 4 atan(1/239); atan(1/x) = sum (-1)^k /((2k+1) x^(2k+1)),
# an alternating series with decreasing terms, so consecutive partial sums bracket it.
from fractions import Fraction as Q
from math import ceil
import decimal

def atan_bounds(x, K):
    s = Q(0); parts = []
    for k in range(K):
        s += Q((-1) ** k, (2 * k + 1) * x ** (2 * k + 1)); parts.append(s)
    return min(parts[-1], parts[-2]), max(parts[-1], parts[-2])

a_lo, a_hi = atan_bounds(5, 40)
b_lo, b_hi = atan_bounds(239, 20)
PI_LO = 16 * a_lo - 4 * b_hi
PI_HI = 16 * a_hi - 4 * b_lo
assert PI_LO < PI_HI and PI_HI - PI_LO < Q(1, 10 ** 50)

def show(name, lo, hi):
    print('%s in [%.12f, %.12f]' % (name, float(lo), float(hi)))

print('pi bracket width < 1e-50:', float(PI_HI - PI_LO))
show('512 pi + 1', 512 * PI_LO + 1, 512 * PI_HI + 1)
show('1024 pi + 4 (C4.90)', 1024 * PI_LO + 4, 1024 * PI_HI + 4)
show('1024 pi + 1 (left endpoints, my bookkeeping)', 1024 * PI_LO + 1, 1024 * PI_HI + 1)
show('ratio (512pi+1)/(1024pi+4)', (512 * PI_LO + 1) / (1024 * PI_HI + 4), (512 * PI_HI + 1) / (1024 * PI_LO + 4))

# 5 Y^-5 <= Y^-3 iff Y^2 >= 5; Y >= 16 gives 256
print('Y=16: 4Y^-5 + Y^-5 =', Q(5, 16 ** 5), '<= Y^-3 =', Q(1, 16 ** 3), Q(5, 16 ** 5) <= Q(1, 16 ** 3))
print('smallest real Y with 5Y^-5 <= Y^-3: sqrt(5) = 2.236...; the mutant "Y just below sqrt 5" fails:',
      Q(5) / Q(2236, 1000) ** 5 > 1 / Q(2236, 1000) ** 3)

# The finite Scale: X >= 1, G >= 16, R >= X^3 G^36, D = ceil(XG), M = ceil(XG^3/4), w = 1/(4M), N >= R.
def scale_case(X, G, lam=Q(1), Nfac=Q(1)):
    R = X ** 3 * G ** 36
    N = R * Nfac
    D = ceil(X * G)
    M = ceil(X * G ** 3 / 4)
    w = Q(1, 4 * M)
    Hb = lam / G   # H|beta|
    cost_lo = 256 * PI_LO * D * Hb * w
    cost_hi = 256 * PI_HI * D * Hb * w
    counts = Q(16) / (N * w)
    absorb_ok = counts <= 1 / G ** 5
    total_hi = cost_hi + 4 / G ** 5 + counts
    total_lo = cost_lo + 4 / G ** 5 + counts
    rhs_lo = (512 * PI_LO + 1) / G ** 3
    rhs_hi = (512 * PI_HI + 1) / G ** 3
    return dict(D=D, M=M, absorb=absorb_ok, counts_over_G5=float(counts * G ** 5),
                combined_holds=total_hi <= rhs_lo, combined_fails=total_lo > rhs_hi,
                ratio=float(total_hi / rhs_lo), cost_over_512piG3=float(cost_hi / (512 * PI_LO / G ** 3)))

fails = 0; n = 0; worst = 0.0
for X in (Q(1), Q(2), Q(3), Q(10), Q(7, 2), Q(1000)):
    for G in (Q(16), Q(17), Q(33, 2), Q(20), Q(64), Q(1000)):
        r = scale_case(X, G); n += 1
        if not (r['absorb'] and r['combined_holds']): fails += 1
        worst = max(worst, r['ratio'])
print('combined/absorb at %d exact Scale points (N = R, H|beta| = 1/G): failures %d, largest ratio lhs/rhs %.6f'
      % (n, fails, worst))
print('X=1,G=16:', scale_case(Q(1), Q(16)))
# mutant H|beta| just above 1/G, then the factor at which combined first fails at X=1, G=16 and X=1, G=1000
for X, G in ((Q(1), Q(16)), (Q(1), Q(1000)), (Q(3), Q(16))):
    print('X=%s G=%s lam=1+1e-9:' % (X, G), scale_case(X, G, Q(1) + Q(1, 10 ** 9))['combined_holds'])
    lo, hi = Q(1), Q(4)
    for _ in range(60):
        mid = (lo + hi) / 2
        if scale_case(X, G, mid)['combined_holds']: lo = mid
        else: hi = mid
    print('   combined first fails near H|beta| = %.6f / G' % float(hi))
# mutant: N = R/2 (R <= N dropped) and N far below R: does absorb fail?
for label, Nfac in (('1/2', Q(1, 2)), ('16^-20', Q(1, 16 ** 20)), ('16^-28', Q(1, 16 ** 28)), ('16^-29', Q(1, 16 ** 29))):
    r = scale_case(Q(1), Q(16), Q(1), Nfac)
    print('X=1,G=16, N = R*%s: absorb %s (counts*G^5 = %.3g)' % (label, r['absorb'], r['counts_over_G5']))

# size at the smallest admissible record point: b = 500010, gamma*i >= 100 (so Y >= b^100; bound at b^-300)
decimal.getcontext().prec = 40
D_ = decimal.Decimal
l = (D_(float(512 * PI_HI + 1))).log10() - 300 * D_(500010).log10()
print('(512pi+1) b^-300 at b = 500010: 10^%s' % l.quantize(D_('0.001')))
l2 = (D_(float(1024 * PI_HI + 4))).log10() - 300 * D_(500010).log10()
print('(1024pi+4) b^-300 at b = 500010: 10^%s' % l2.quantize(D_('0.001')))
