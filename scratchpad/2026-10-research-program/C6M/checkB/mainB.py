# Referee B: (1) Lemma 7.2 interval descriptions against the sets computed from the zeta lists, q = 24..160, both cases;
# (2) own direct sum of sum|Omega| and own cubic fit; (3) Lemma 8.2 exactly; (4) Theorem 9.1 at k = 57, 61, 89 etc.
# in 60-digit decimal arithmetic. Standard library only.
from fractions import Fraction as Fr
from decimal import Decimal as D, getcontext
import math

getcontext().prec = 60


def cp(case, q):
    if case == 'A':
        p, h, d, E = 30 * q + 1, 7 * q + 5, 3 * q - 4, 6 * q - 2
    else:
        p, h, d, E = 30 * q + 7, 7 * q + 6, 3 * q - 4, 6 * q - 1
    return p, h, d, E


def zetas(case, q):
    p, h, d, E = cp(case, q)
    M = E - 3 * h + 3 * d; nR = E - 11
    return {1: [3 * h + r for r in range(nR)], 2: [p + M - 2 * r for r in range(nR)], 3: [p - E - 3 * d + r for r in range(nR)]}


def sstar(case, q):
    p, h, d, E = cp(case, q)
    S0 = set(range(2 * h, 2 * h + E - 7)) | set(range(2 * d + 8, 2 * d + E + 1))
    return {p - x for x in S0}


def omega_sum(case, q):
    p, h, d, E = cp(case, q)
    Z = zetas(case, q); St = sstar(case, q)
    allz = Z[1] + Z[2] + Z[3]
    s = 0
    for v in range(1, p):
        if v in St:
            continue
        A = sum(1 for z in allz if z > v); B = sum(1 for z in allz if z < v)
        s += A * B
    return s


def check_72(case, q):
    p, h, d, E = cp(case, q)
    M = E - 3 * h + 3 * d; nR = E - 11; c3 = p - E - 3 * d
    Z = zetas(case, q); St = sstar(case, q)
    W1 = (16 * q - 8, 18 * q + 10) if case == 'A' else (16 * q - 4, 18 * q + 15)
    W2 = (24 * q + 2, 27 * q) if case == 'A' else (24 * q + 8, 27 * q + 4)
    bad = 0
    def iv(lo, hi):
        assert hi >= lo - 1 and -1 <= hi <= nR - 1 and 0 <= lo <= nR, (lo, hi)
        return set(range(lo, hi + 1))
    for v in range(1, p):
        ab = {i: {r for r in range(nR) if Z[i][r] > v} for i in (1, 2, 3)}
        be = {i: {r for r in range(nR) if Z[i][r] < v} for i in (1, 2, 3)}
        anyab = any(ab[i] for i in ab); anybe = any(be[i] for i in be)
        inW1 = W1[0] <= v <= W1[1]; inW2 = W2[0] <= v <= W2[1]
        if v in St:
            bad += inW1 or inW2
            continue
        if not (inW1 or inW2):
            bad += anyab and anybe
            continue
        if inW1:
            exp_ab = {1: set(range(nR)), 3: iv(v - c3 + 1, nR - 1), 2: iv(0, -(-(p + M - v) // 2) - 1)}
            exp_be = {1: set(), 3: iv(0, v - c3 - 1), 2: iv((p + M - v) // 2 + 1, nR - 1)}
        else:
            exp_ab = {1: iv(v - 3 * h + 1, nR - 1), 2: set(), 3: set()}
            exp_be = {1: iv(0, v - 3 * h - 1), 2: set(range(nR)), 3: set(range(nR))}
        for i in (1, 2, 3):
            bad += ab[i] != exp_ab[i]; bad += be[i] != exp_be[i]
        # both windows lie outside S* entirely and are maximal
    for w in (W1, W2):
        bad += any(v in St for v in range(w[0], w[1] + 1))
        bad += 10 * (w[1] - w[0] + 1) > p
    return bad


def lagr(pts):
    xs = [Fr(x) for x, _ in pts]; ys = [Fr(y) for _, y in pts]; n = len(pts)
    co = [Fr(0)] * n
    for i in range(n):
        num = [Fr(1)]; den = Fr(1)
        for j in range(n):
            if j == i:
                continue
            new = [Fr(0)] * (len(num) + 1)
            for t, c in enumerate(num):
                new[t + 1] += c; new[t] -= xs[j] * c
            num = new; den *= xs[i] - xs[j]
        for t in range(n):
            co[t] += ys[i] * num[t] / den
    return co


def ev(c, x):
    return sum(ci * x ** i for i, ci in enumerate(c))


claimed = {'A': [Fr(5589), Fr(-5357), Fr(306), Fr(192)], 'B': [Fr(4649), Fr(-10273, 2), Fr(657, 2), Fr(192)]}
for case in ('A', 'B'):
    bad = sum(check_72(case, q) for q in list(range(24, 61)) + [97, 160])
    print(f'case {case}: Lemma 7.2 interval descriptions vs zeta lists, q = 24..60, 97, 160: discrepancies {bad}')
    pts = [(q, omega_sum(case, q)) for q in (24, 25, 26, 27, 28)]
    c = lagr(pts)
    print(f'case {case}: own quartic-degree fit through q=24..28: {[str(x) for x in c]}  (claimed {[str(x) for x in claimed[case]]})')
    extra = all(omega_sum(case, q) == ev(claimed[case], q) for q in (31, 44, 77, 120))
    print(f'case {case}: claimed cubic = own direct sum at q = 31, 44, 77, 120: {extra}')
    # Lemma 8.2: exact M(q) - 847p/1125 + 34 as a rational function; check its numerator polynomial after q = 24 + x
    # build numerically via interpolation of f(q) = 1125 p^3 (M - 847 p /1125 + 34) (degree <= 4) at 6 points
    def f(q):
        p, h, d, E = cp(case, q)
        nR = E - 11; nS0 = 2 * (E - 7)
        Mq = nS0 + 3 * nR - Fr(3 * nR * (nS0 + 2), p) - Fr((p + 1) * ev(claimed[case], q), p ** 3)
        return 1125 * p ** 3 * (Mq - Fr(847, 1125) * p + 34)
    fc = lagr([(24 + x, f(24 + x)) for x in range(6)])   # in q
    # shift to x
    g = [Fr(0)] * len(fc)
    for i, co in enumerate(fc):
        for j in range(i + 1):
            g[j] += co * math.comb(i, j) * 24 ** (i - j)
    print(f'case {case}: 1125 p^3 (M - 847p/1125 + 34) in x = q - 24: {[str(x) for x in g]}')
    print(f'case {case}: check at q = 999: {ev(fc, 999) == f(999)}; limit M - 847p/1125 = '
          f'{float(f(10**9) / (1125 * cp(case, 10**9)[0] ** 3) - 34):.4f}')

# Theorem 9.1 in 60-digit decimals
PI = D('3.14159265358979323846264338327950288419716939937510582097494')
G = D('0.5773')
def lam_bar(p):
    m = D((p - 1) // 2)
    return (2 / PI) * (m.ln() + G + 1 / (2 * m)) + PI / (4 * (6 - PI * PI / 4))
def T(l, io=D('0.1')):
    return l * l * (l + io) + D(2) / 5 * l * (l + io) + (l + io) ** 2 / 25
print('Theorem 9.1 (60-digit decimal): margin = 13p/4500 - 34.75, Err = 6 lb(lb+0.2) sqrt p + 52 sqrt p T(0.1)')
for k in (55, 56, 57, 61, 89, 107, 127):
    p = 2 ** k - 1; l = lam_bar(p); sp = D(p).sqrt()
    errP = 6 * l * (l + D('0.2')) * sp; errN = 52 * sp * T(l)
    mar = D(13) * p / 4500 - D('34.75')
    print(f'  k={k}: lam_bar={l:.4f} T={T(l):.5e} ErrP={errP:.3e} ErrN={errN:.3e} margin={mar:.3e} ratio={mar / (errP + errN):.5f}')
# smallest ratio over k in 57..1000, computed in decimals
rmin = min(((D(13) * (2 ** k - 1) / 4500 - D('34.75')) / (6 * lam_bar(2 ** k - 1) * (lam_bar(2 ** k - 1) + D('0.2')) * D(2 ** k - 1).sqrt()
            + 52 * D(2 ** k - 1).sqrt() * T(lam_bar(2 ** k - 1))), k) for k in range(57, 1001))
print('  min ratio over 57..1000:', f'{rmin[0]:.5f} at k = {rmin[1]}')
