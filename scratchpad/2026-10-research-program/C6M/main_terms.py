# C6M: exact main terms as functions of q (PROOF.md section 8). Exact rationals only.
# Case A: k = 1 mod 4, p = 30q+1, h = 7q+5, d = 3q-4, E = 6q-2.
# Case B: k = 3 mod 4, p = 30q+7, h = 7q+6, d = 3q-4, E = 6q-1.
from fractions import Fraction as Fr
import sys


def case_params(case, q):
    if case == 'A':
        return 30 * q + 1, 7 * q + 5, 3 * q - 4, 6 * q - 2
    return 30 * q + 7, 7 * q + 6, 3 * q - 4, 6 * q - 1


def omega_direct(case, q):
    """sum_{v=1}^{p-1} [p - v not in S0] * #{zeta > v} * #{zeta < v}, from the definitions."""
    p, h, d, E = case_params(case, q)
    M = E - 3 * h + 3 * d
    nR = E - 11
    zetas = [3 * h + r for r in range(nR)] + [p + M - 2 * r for r in range(nR)] + [p - E - 3 * d + r for r in range(nR)]
    cnt = [0] * (p + 1)
    for z in zetas:
        cnt[z] += 1
    below = [0] * (p + 1)   # below[v] = #{zeta < v}
    acc = 0
    for v in range(p + 1):
        below[v] = acc
        acc += cnt[v]
    tot = len(zetas)
    S0 = lambda x: (2 * h <= x <= 2 * h + E - 8) or (2 * d + 8 <= x <= 2 * d + E)
    s = 0
    for v in range(1, p):
        if S0(p - v):
            continue
        a = tot - below[v] - cnt[v]
        s += a * below[v]
    return s


def omega_windows(case, q):
    """the same sum through the two windows W1, W2 of PROOF.md Lemma 8.1 (closed-form summands)."""
    p, h, d, E = case_params(case, q)
    nR = E - 11
    if case == 'A':
        W1, W2 = (16 * q - 8, 18 * q + 10), (24 * q + 2, 27 * q)
        z1lo, z1hi, z3lo, z3hi, z2lo = 21 * q + 15, 27 * q + 1, 15 * q + 15, 21 * q + 1, 12 * q
    else:
        W1, W2 = (16 * q - 4, 18 * q + 15), (24 * q + 8, 27 * q + 4)
        z1lo, z1hi, z3lo, z3hi, z2lo = 21 * q + 18, 27 * q + 5, 15 * q + 20, 21 * q + 7, 12 * q + 2
    s = 0
    for v in range(W1[0], W1[1] + 1):
        b3 = v - z3lo; a3 = z3hi - v
        b2 = -((-(v - z2lo)) // 2)          # #{z2lo + 2m < v}
        a2 = nR - ((v - z2lo) // 2) - 1      # #{z2lo + 2m > v}
        s += (nR + a3 + a2) * (b3 + b2)
    for v in range(W2[0], W2[1] + 1):
        s += (z1hi - v) * (2 * nR + v - z1lo)
    return s


def lagrange(points):
    """exact cubic through 4 points -> coefficient list c0..c3."""
    xs = [Fr(x) for x, _ in points]; ys = [Fr(y) for _, y in points]
    coeffs = [Fr(0)] * 4
    for i in range(4):
        num = [Fr(1)]
        den = Fr(1)
        for j in range(4):
            if j == i:
                continue
            num = [Fr(0)] + num
            for t in range(len(num) - 1):
                num[t] -= xs[j] * num[t + 1]
            den *= xs[i] - xs[j]
        for t in range(4):
            coeffs[t] += ys[i] * num[t] / den
    return coeffs


def ev(c, q):
    return sum(ci * q ** i for i, ci in enumerate(c))


if __name__ == '__main__':
    out = []
    for case in ('A', 'B'):
        pts = [(q, omega_windows(case, q)) for q in (40, 41, 42, 43)]
        c = lagrange(pts)
        out.append(f'case {case}: sum|Omega| = ' + ' + '.join(f'({ci}) q^{i}' for i, ci in enumerate(c)))
        ok = True
        for q in list(range(24, 80)) + [273, 4369, 17476, 1000, 2500]:
            if q > 600 and q not in (4369, 17476, 1000, 2500):
                continue
            w = omega_windows(case, q)
            dd = omega_direct(case, q) if q <= 4369 else None
            if w != ev(c, q) or (dd is not None and dd != w):
                ok = False
                out.append(f'  MISMATCH case {case} q {q}: windows {w} direct {dd} poly {ev(c, q)}')
        out.append(f'  polynomial = window sum = direct sum at q in 24..79 and q in (273, 1000, 2500, 4369; direct up to 4369), 17476 (window): {ok}')
        # main total M(q) - (847/1125) p
        for q in (24, 30, 50, 100, 273, 4369, 17476, 71582788, 10 ** 12, 10 ** 18):
            p, h, d, E = case_params(case, q)
            nR = E - 11; nS0 = 2 * (E - 7); nS0p = nS0 + 2
            Om = ev(c, q)
            Mq = nS0 + 3 * nR - Fr(3 * nR * nS0p, p) - Fr((p + 1) * Om, p ** 3)
            out.append(f'  q = {q}: M(q) - (847/1125)p = {float(Mq - Fr(847, 1125) * p):.4f}')
    print('\n'.join(out))
