# Referee B, PR 44: recompute the explicit inequalities at P = 2,000,003 and find where each closes.
# Exact rationals where the quantity is rational; sqrt bounded by integer isqrt; sin via math (reported to 1e-12,
# margins below are far larger than float error except where flagged).
from fractions import Fraction as Fr
from math import isqrt, sin, pi, comb

def sqrt_lo(P):  # rational lower bound for sqrt(P)
    return Fr(isqrt(P))
def sqrt_hi(P):
    r = isqrt(P); return Fr(r + 1)

def checks(P, verbose=False):
    b = 8 * P + 1; m = 8 * P; L = -(-b // 5); N = 2 * P
    out = {}
    # forced lengths: l > .6P - 1029 >= .5994P
    out['l_lower'] = Fr(6, 10) * P - 1029 - Fr(5994, 10000) * P   # need >0
    E = -(-5994 * P // 10000); T = (E - 5) // 2
    out['T>.29968P'] = Fr(T) - Fr(29968, 100000) * P
    # T1 from w = l >= ceil(.6P-1029)+? use worst w = floor(.6P-1029)+1
    w = (6 * P - 10290) // 10 + 1
    T1 = (w - 3) // 2
    out['T1>.29968P'] = Fr(T1) - Fr(29968, 100000) * P
    W = (8 * P) // 10 + 1
    T2 = (W - 3) // 2
    out['T2>.3999P'] = Fr(T2) - Fr(3999, 10000) * P
    # middle error sqrt(P)/T1 * 2b/T2 + 3pi^2/(4b^3) < .095  (as stated, with T1,T2 bounds)
    mid = sqrt_hi(P) / (Fr(29968, 100000) * P) * 2 * b / (Fr(3999, 10000) * P)
    out['.095-mid'] = Fr(95, 1000) - mid - Fr(8, b ** 3)
    # exact Theorem-2 error with n2 = ceil(T2/2): sqrt(m/d)/T1 *(b/n2 - 1/2), d = 8
    n2 = -(-T2 // 2)
    out['.095-mid_exact'] = Fr(95, 1000) - sqrt_hi(P) / T1 * (Fr(b, n2) - Fr(1, 2)) - Fr(8, b ** 3)
    endE = 2 * b * sqrt_hi(P) / (Fr(29968, 100000) * P) ** 2 + Fr(8, b ** 3)
    out['.127-end'] = Fr(127, 1000) - endE
    # section 2.3 size budget
    out['2.3 first'] = P - (345 ** 2 + 9 * 21 ** 2 * 49)
    out['2.3 second'] = P - (345 ** 2 * 7 + 3 * 21 * 345 * 49)
    # section 5 separations
    out['5: 10*55^3 < P'] = P - 10 * 55 ** 3
    out['5: 3*700^2 < P'] = P - 3 * 700 ** 2
    # section 3 majorant constant
    out['1.698 - mean'] = Fr(1698, 1000) - (Fr(3, 2) + Fr(comb(16, 8), 4 ** 8))
    # rows of section 5
    S_lo = lambda d: Fr(((7998 * 10000 - 5000 * d) * P) // 10 ** 8, P)  # S/P, d in 1e-4 units... simplified below
    res = {}
    for d in [Fr(5994, 10000), Fr(6, 10), Fr(7, 10), Fr(8, 10)]:
        S = (int((Fr(7998, 10000) - d / 2) * P))
        for name, Hmax, Rfun, pert, J in [('3,1', Fr(7, 100), lambda d: Fr(28, 100), False, 55),
                                          ('2,6', Fr(4, 100), lambda d: Fr(41, 100), False, 55),
                                          ('2,2', Fr(375, 10000), lambda d: d / 2 - Fr(1501, 10000), True, 700)]:
            H = int(Hmax * P) // 4 * 4
            R = int(Rfun(d) * P)
            pi_lo = Fr(314, 100)
            M = Fr(R, N) - (Fr(N) / (pi_lo * S * J)) ** 2 - Fr(N * N) / (pi_lo ** 2 * R * S * J * J)
            lhs = Fr(H, P) * Fr(S, P) * M * sqrt_lo(P) / 2
            need = Fr(849, 875) if pert else Fr(1)
            res[(name, float(d))] = (float(M), float(lhs), float(need), float(lhs / need))
    out['rows'] = res
    # the tight row with the stated constants
    out['tight stated'] = Fr(3749, 100000) * (Fr(747, 20000) - Fr(1, 10000)) * sqrt_lo(P) / 2
    return out

if __name__ == '__main__':
    P = 2000003
    o = checks(P)
    for k, v in o.items():
        if k == 'rows':
            for kk, vv in v.items():
                print('row', kk, 'M=%.5f lhs=%.6f need=%.6f ratio=%.5f' % vv)
        else:
            print(k, float(v))
    print('849/875 =', 849 / 875, ' tight stated value =', float(o['tight stated']), ' 394930907/4e8 =', 394930907 / 4e8)
    # least P (any integer, ignoring primality) at which the tight row closes, scanning down
    # min over d of (S/P)(R/P) at the endpoints:
    for d in [0.5994, 0.8]:
        print('d', d, (0.79979 - d / 2) * (d / 2 - 0.15011))
    lo, hi = 1_000_000, 2_000_003
    def ok(P):
        o = checks(P)
        return all(v[1] > v[2] for v in o['rows'].values()) and o['.095-mid_exact'] > 0 and o['.127-end'] > 0 \
            and o['2.3 second'] > 0 and o['l_lower'] > 0
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if ok(mid): hi = mid
        else: lo = mid
    print('least P (bisection, assumes monotone) where all checked items hold:', hi)
    o = checks(hi); print({k: float(v) for k, v in o.items() if k != 'rows'})
    for kk, vv in o['rows'].items(): print('  row', kk, vv)
