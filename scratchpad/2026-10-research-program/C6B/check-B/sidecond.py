# Checker B: side conditions of Parts 1 and 2 for the canonical member, every odd k in a range, exact rationals.
import sys
from fractions import Fraction as Fr
from member import params, canonical_j

def disj(A, B, NU):
    (a1, b1), (a2, b2) = A, B
    return (a2 - a1) % NU > b1 - a1 and (a1 - a2) % NU > b2 - a2

def check(k):
    b = 1 << k; p = b - 1
    cj = canonical_j(k)
    if len(cj) != 1:
        return dict(k=k, canonical=cj)
    j = cj[0]; out = dict(k=k, j=j)
    U = Fr(p, 180); NU = Fr(p, 3)
    for tag, ell0, an, cn in (('A2', 1, 56, 68), ('A1', -1, 53, 67)):
        a = an * p // 180; c = cn * p // 180
        P = params(k, j, ell0, a, c)
        m, s, E, V, o, cst = P['m'], P['s'], P['E'], P['V'], P['o'], P['cst']
        Bm = Fr(b, m)
        C = dict(C0=(j >= 3 and s >= 2), C1=(o >= 0), C2=(2 * s + 12 * m + 8 <= p), C3=(2 * (s + 1 + 2 * cst) < b),
                 V2p=(V * V < p))
        K0 = (m - 1) * (V + Fr(2, 3)) - Fr(V, 3) + (m - 1) * (m - 2) // 2
        K2 = (m - 1) * (Fr(m, 2) - Fr(1, 3)) - Fr(V, 3)
        K1 = (m - 1) * (V + Fr(4, 3)) - Fr(2 * V, 3) + (m - 1) * (m - 2)
        C['Q0'] = (4 * s + 2 * m * m <= 30 * U and K1 + Fr(10 * s, 3) < 36 * U)
        lam = P['lam']; lm = lambda x: max(0, -x); lp = lambda x: max(0, x)
        dt = Fr(V * V, 3) - 2 * s - 1 - a - c
        arcs = {
            'S1': (20 * U - Fr(2 * s, 9) - Fr(2 * m, 3), 32 * U - Fr(2 * s, 9) - 2 * Bm),
            'S0': (40 * U + Fr(2 * s, 9), 52 * U + Fr(2 * s, 9) + m - 2 * Bm + Fr(1, 9)),
            'T0': (a - lm(lam[0]) * (s - 1), a + 12 * U - 2 * Bm - Fr(s, 3) + K0 + lp(lam[0]) * (s - 1) + 1),
            'T2': (c - lm(lam[2]) * (s - 1), c + 12 * U - 2 * Bm - Fr(s, 3) + K2 + lp(lam[2]) * (s - 1) + 1),
            'T1': (dt - 24 * U + 4 * Bm + Fr(2 * s, 3) - K1 - lm(lam[1]) * (s - 1), dt + lp(lam[1]) * (s - 1) + 1)}
        C['arcs_short'] = all(be - al < NU for al, be in arcs.values())
        if tag == 'A1':
            C['W0'] = s >= Fr(2 * o + 6, m) + 1
            C['W1'] = arcs['T0'][0] > arcs['S0'][1]
            C['W2'] = arcs['T0'][1] < arcs['T2'][0]
            C['W3'] = arcs['T2'][1] < 80 * U - Fr(2 * s, 9) - Fr(2 * m, 3)
            C["W1'"] = Fr(11 * s, 9) + m + 2 <= U
            C["W2'"] = K0 + 2 <= 2 * U
            C["W3'"] = Fr(8 * s, 9) + K2 + m <= U
            names = ['S1', 'S0', 'T0', 'T2']
            C['A1_six_disjoint'] = all(disj(arcs[x], arcs[y], NU) for i, x in enumerate(names) for y in names[i + 1:])
            bA1 = 4 * E - 54 * s - 2 * o - 3 * m - 3
            bA1b = Fr(4, 5) * b - 36 * Bm - 54 * s - 9 * m + 6
            C['A1_link1'] = bA1 >= bA1b
            X = Fr(4, 5) * b - bA1b
            C['A1_link2_281'] = X <= 0 or X ** 3 <= 281 ** 3 * b * b
            X1 = Fr(4, 5) * b - bA1
            out['A1_loss_b23'] = float(X1) / b ** (2 / 3) if k < 1000 else None
            out['A1_bound_frac'] = float(Fr(bA1, b))
        else:
            C['V1'] = Fr(68 * s, 9) + 3 * m + 1 <= 4 * U
            C['V2'] = Fr(8 * s, 3) + K2 + 1 <= 12 * U
            C['V3'] = Fr(8 * s, 9) + K0 + m + 1 <= 12 * U
            C['V5'] = Fr(34 * s, 9) + 4 * Bm <= 8 * U
            tau = (30 * Bm + 5 * m) / p
            C['tau<1'] = tau < 1
            for x, y in (('S1', 'S0'), ('S0', 'T0'), ('T0', 'S1'), ('T2', 'S0')):
                C[f'disj_{x}_{y}'] = disj(arcs[x], arcs[y], NU)
            J1 = (32 * U + 4 * Bm + 2, 40 * U + Fr(2 * s, 9) - 2 + 1)
            J2 = (52 * U + Fr(2 * s, 9) + m + 1, 56 * U - Fr(10 * s, 3) - 2 * m - 4 + 1)
            C['J_vs_four'] = all(disj(Jx, arcs[y], NU) for Jx in (J1, J2) for y in ('S1', 'S0', 'T0', 'T2'))
            C['Lambda_nonneg'] = (J1[1] - 1 - J1[0] - 4 * (s - 1) >= 0) and (J2[1] - 1 - J2[0] - 4 * (s - 1) >= 0)
            bA2 = Fr(9, 10) * b - 30 * Bm - Fr(326, 3) * s - (6 + Fr(9, 4) / (1 - tau)) * m * m - Fr(29, 2) * m + Fr(26, 10)
            X = Fr(9, 10) * b - bA2
            C['A2_311'] = X <= 0 or X ** 3 <= 311 ** 3 * b * b
            out['A2_loss_b23'] = float(X) / b ** (2 / 3) if k < 1000 else None
            out['A2_bound_frac'] = float(bA2 / b)
            out['x'] = m / b ** (1 / 3) if k < 1000 else None
        out[tag] = {kk: bool(v) for kk, v in C.items()}
    return out

if __name__ == '__main__':
    lo, hi = int(sys.argv[1]), int(sys.argv[2])
    fails = {}
    for k in range(lo, hi + 1, 2):
        r = check(k)
        if 'A2' not in r:
            print('NOCANON', r); continue
        bad = [(t, c) for t in ('A2', 'A1') for c, v in r[t].items() if not v]
        if bad or k <= 41:
            print(k, r['j'], 'FAIL' if bad else 'ok', bad, {x: r.get(x) for x in ('A2_bound_frac', 'A1_bound_frac', 'A2_loss_b23', 'A1_loss_b23', 'x')}, flush=True)
        for t, c in bad:
            fails.setdefault((t, c), []).append(k)
    print('SUMMARY failures by condition:', {f'{t}:{c}': (len(v), v[:12]) for (t, c), v in fails.items()})
