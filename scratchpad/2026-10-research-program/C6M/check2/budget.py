# C6M check2: main term (Lemmas 8.1, 8.2), window structure (Lemma 7.2), and the final inequality (Thm 9.1),
# recomputed by the checker. Exact rationals for main terms; Decimal (60 digits) for the budget.
from fractions import Fraction as Fr
from decimal import Decimal as Dm, getcontext
import bisect, sys
getcontext().prec = 60


def cp(case, q):
    if case == 'A':
        p, h, d, E = 30 * q + 1, 7 * q + 5, 3 * q - 4, 6 * q - 2
    else:
        p, h, d, E = 30 * q + 7, 7 * q + 6, 3 * q - 4, 6 * q - 1
    return p, h, d, E, E - 3 * h + 3 * d


def check_params_against_definition():
    """the q-parametrisation agrees with the definitions of sec. 1 at the real k (and many fake p of the same form)."""
    ok = True
    for k in range(13, 200, 2):
        b = 1 << k; p = b - 1
        case = 'A' if k % 4 == 1 else 'B'
        q = (p - 1) // 30 if case == 'A' else (p - 7) // 30
        pp, h, d, E, M = cp(case, q)
        L = (b + 3) // 5
        ok &= (pp == p and h == -((-7 * p) // 30) + 4 and d == p // 10 - 4 and E == L - 3)
        ok &= (b == 5 * L - 3) if case == 'A' else (b == 5 * L - 2)
    return ok


def zetas(case, q):
    p, h, d, E, M = cp(case, q)
    nR = E - 11
    return {1: [3 * h + r for r in range(nR)], 2: [p + M - 2 * r for r in range(nR)],
            3: [p - E - 3 * d + r for r in range(nR)]}


def S0(case, q):
    p, h, d, E, M = cp(case, q)
    return (2 * h, 2 * h + E - 8), (2 * d + 8, 2 * d + E)


def omega_direct(case, q):
    p, h, d, E, M = cp(case, q)
    Z = zetas(case, q)
    allz = sorted(Z[1] + Z[2] + Z[3])
    (a1, b1), (a2, b2) = S0(case, q)
    s = 0
    for v in range(1, p):
        x = p - v
        if a1 <= x <= b1 or a2 <= x <= b2:
            continue
        A = len(allz) - bisect.bisect_right(allz, v)
        B = bisect.bisect_left(allz, v)
        s += A * B
    return s


def window_check(case, q):
    """Lemma 7.2: for every v in [1,p-1] minus S*, classify; compare interval formulas with brute force."""
    p, h, d, E, M = cp(case, q)
    nR = E - 11
    Z = zetas(case, q)
    (a1, b1), (a2, b2) = S0(case, q)
    if case == 'A':
        W1, W2 = (16 * q - 8, 18 * q + 10), (24 * q + 2, 27 * q)
    else:
        W1, W2 = (16 * q - 4, 18 * q + 15), (24 * q + 8, 27 * q + 4)
    c3 = p - E - 3 * d
    bad = 0
    pieces = set()
    for v in range(1, p):
        x = p - v
        if a1 <= x <= b1 or a2 <= x <= b2:
            continue
        above = {i: [r for r in range(nR) if Z[i][r] > v] for i in (1, 2, 3)}
        below = {i: [r for r in range(nR) if Z[i][r] < v] for i in (1, 2, 3)}
        inW1 = W1[0] <= v <= W1[1]; inW2 = W2[0] <= v <= W2[1]
        anyA = any(above[i] for i in (1, 2, 3)); anyB = any(below[i] for i in (1, 2, 3))
        if not (inW1 or inW2):
            if anyA and anyB:
                bad += 1
            continue
        # interval formulas of Lemma 7.2 (lo, hi) with hi >= lo - 1 and within [-1, nR-1]
        F = {}
        if inW1:
            F[('A', 1)] = (0, nR - 1); F[('B', 1)] = (0, -1)
            F[('A', 3)] = (v - c3 + 1, nR - 1); F[('B', 3)] = (0, v - c3 - 1)
            F[('A', 2)] = (0, -((-(p + M - v)) // 2) - 1); F[('B', 2)] = ((p + M - v) // 2 + 1, nR - 1)
        else:
            F[('A', 1)] = (v - 3 * h + 1, nR - 1); F[('B', 1)] = (0, v - 3 * h - 1)
            F[('A', 2)] = (0, -1); F[('A', 3)] = (0, -1)
            F[('B', 2)] = (0, nR - 1); F[('B', 3)] = (0, nR - 1)
        for (t, i), (lo, hi) in F.items():
            got = above[i] if t == 'A' else below[i]
            if list(range(lo, hi + 1)) != got or not (hi >= lo - 1 and -1 <= hi <= nR - 1 and 0 <= lo <= nR):
                bad += 1
        for i in (1, 2, 3):
            for j in (1, 2, 3):
                if above[i] and below[j]:
                    w = 'W1' if inW1 else 'W2'
                    par = (v % 2) if (w == 'W1' and 2 in (i, j)) else None
                    pieces.add((w, i, j, par))
    return bad, len(pieces), max(W1[1] - W1[0] + 1, W2[1] - W2[0] + 1) <= p / 10


def lagrange(pts):
    xs = [Fr(x) for x, _ in pts]; ys = [Fr(y) for _, y in pts]
    n = len(pts); co = [Fr(0)] * n
    for i in range(n):
        num = [Fr(1)]; den = Fr(1)
        for j in range(n):
            if j == i:
                continue
            num = [Fr(0)] + num
            for t in range(len(num) - 1):
                num[t] -= xs[j] * num[t + 1]
            den *= xs[i] - xs[j]
        for t in range(n):
            co[t] += ys[i] * num[t] / den
    return co


def polyev(c, x):
    return sum(ci * x ** i for i, ci in enumerate(c))


def polymul(a, b):
    out = [Fr(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def polyadd(a, b):
    n = max(len(a), len(b)); return [(a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0) for i in range(n)]


def shift(c, s):
    """coefficients of c(s + x) in x."""
    out = [Fr(0)]
    for ci in reversed(c):
        out = polyadd(polymul(out, [Fr(s), Fr(1)]), [ci])
    return out


PI = Dm('3.14159265358979323846264338327950288419716939937510582097494')


def lam_bar(p):
    m = (p - 1) // 2
    return (2 / PI) * (Dm(m).ln() + Dm('0.5773') + 1 / Dm(2 * m)) + PI / (4 * (6 - PI * PI / 4))


def T(l, i):
    return l * l * (l + i) + Dm(2) / 5 * l * (l + i) + (l + i) ** 2 / 25


def budget(k):
    p = Dm(2 ** k - 1)
    l = lam_bar(2 ** k - 1)
    sp = p.sqrt()
    errP = 6 * l * (l + Dm('0.2')) * sp
    errN = 52 * sp * T(l, Dm('0.1'))
    margin = Dm(13) / 4500 * p - Dm('34.75')
    return l, T(l, Dm('0.1')), errP, errN, margin, margin / (errP + errN)


if __name__ == '__main__':
    print('q-parametrisation = definitions for odd k in 13..199:', check_params_against_definition())
    polys = {}
    for case in ('A', 'B'):
        pts = [(q, omega_direct(case, q)) for q in (30, 31, 32, 33)]
        c = lagrange(pts)
        polys[case] = c
        ok = all(omega_direct(case, q) == polyev(c, q) for q in list(range(24, 30)) + list(range(34, 90)) + [151, 200])
        print(f'case {case}: Sigma|Omega| cubic from direct sums at q = 30..33: {[str(x) for x in c]}; '
              f'equals direct sum at q = 24..89 and 151, 200: {ok}')
        # window structure
        tot_bad = 0; npieces = set()
        for q in list(range(24, 33)) + [60]:
            bad, npc, small = window_check(case, q)
            tot_bad += bad + (not small); npieces.add(npc)
        print(f'  Lemma 7.2 windows/interval formulas/no clamping, q = 24..32, 60: failures {tot_bad}; '
              f'number of (window, i, j, parity) pieces: {sorted(npieces)}')
        # Lemma 8.2
        if case == 'A':
            pq = [Fr(1), Fr(30)]; E = [Fr(-2), Fr(6)]
        else:
            pq = [Fr(7), Fr(30)]; E = [Fr(-1), Fr(6)]
        # 1125 p^3 (M - 847p/1125 + 34), M = |S0| + 3|R| - 3|R||S0'|/p - (p+1) Om / p^3
        S0n = polyadd([Fr(2) * e for e in E], [Fr(-14)])
        Rn = polyadd(E, [Fr(-11)])
        S0p = polyadd(S0n, [Fr(2)])
        p2 = polymul(pq, pq); p3 = polymul(p2, pq)
        term = polyadd(S0n, [3 * x for x in Rn])
        expr = polymul(term, p3)
        expr = polyadd(expr, [-3 * x for x in polymul(polymul(Rn, S0p), p2)])
        expr = polyadd(expr, [-x for x in polymul(polyadd(pq, [Fr(1)]), c)])
        expr = polyadd(expr, [-Fr(847, 1125) * x for x in polymul(pq, p3)])
        expr = polyadd(expr, [34 * x for x in p3])
        expr = [1125 * x for x in expr]
        sh = shift(expr, 24)
        print(f'  1125 p^3 (M(q) - 847p/1125 + 34) in x = q - 24: {[str(x) for x in sh]}; all >= 0: {all(x >= 0 for x in sh)}')
        for q in (24, 273, 4369, 17476, 71582788):
            pp = polyev(pq, q)
            Mq = polyev(S0n, q) + 3 * polyev(Rn, q) - Fr(3) * polyev(Rn, q) * polyev(S0p, q) / pp - (pp + 1) * polyev(c, q) / pp ** 3
            print(f'    q = {q}: M(q) - 847p/1125 = {float(Mq - Fr(847, 1125) * pp):.4f}')
    print('budget (lambda_bar, T(0.1), Err_P, Err_N, margin, margin/Err):')
    for k in (55, 56, 57, 59, 61, 89, 107, 127):
        r = budget(k)
        print(f'  k = {k}: ' + ', '.join(f'{float(x):.6g}' for x in r))
    ratios = [(k, budget(k)[5]) for k in range(57, 1001)]
    inc = all(ratios[i + 1][1] > ratios[i][1] for i in range(len(ratios) - 1))
    print(f'  margin > Err for all k = 57..1000: {all(r > 1 for _, r in ratios)}; ratio strictly increasing: {inc}; '
          f'min ratio {float(min(r for _, r in ratios)):.6f}')
