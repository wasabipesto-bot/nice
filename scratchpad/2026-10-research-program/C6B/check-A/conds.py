# Checker A: every side condition and explicit bound of C6B Parts 1-2, exact rationals, odd k in [lo, hi].
import sys
from fractions import Fraction as Fr
from math import log2
from member import params, phases, canonical_j

def cube_le(x, C, b):
    """x <= C * b^(2/3) exactly (x rational)"""
    if x <= 0: return True
    return x ** 3 <= Fr(C) ** 3 * b * b

def norm(x, k):
    # x / 2^(2k/3) as float, x rational possibly huge
    e = (2 * k) // 3; f = (2 * k) / 3 - e
    return float(Fr(x) / (1 << e)) / 2 ** f

def run(k):
    res = {}
    js = canonical_j(k)
    if len(js) != 1: return dict(k=k, nocanon=js)
    out = {}
    for which in ('A2', 'A1'):
        ell0, a, c = phases(k, which)
        P = params(k, ell0, a, c)
        b, p, s, m, E, V, o = P['b'], P['p'], P['s'], P['m'], P['E'], P['V'], P['o']
        U = Fr(p, 180); nu = Fr(p, 3); bm = Fr(b, m)
        K0 = (m - 1) * (V + Fr(2, 3)) - Fr(V, 3) + Fr((m - 1) * (m - 2), 2)
        K2 = (m - 1) * (Fr(m, 2) - Fr(1, 3)) - Fr(V, 3)
        K1 = (m - 1) * (V + Fr(4, 3)) - Fr(2 * V, 3) + (m - 1) * (m - 2)
        lam = P['lam']; pos = lambda x: max(0, x); neg = lambda x: max(0, -x)
        C = {}
        C['C0'] = P['j'] >= 3 and s >= 2
        C['C1'] = o >= 0
        C['C2'] = 2 * s + 12 * m + 8 <= p
        C['C3'] = 2 * (s + 1 + 2 * P['cstar']) < b
        C['Vodd'] = V % 2 == 1 and 1 <= V <= m - 1
        C['V2<p'] = V * V < p
        C['kap0<=1.5m2'] = K0 <= Fr(3, 2) * m * m
        C['kap2<=m2/2'] = K2 <= Fr(m * m, 2)
        C['kap1<=2m2'] = K1 <= 2 * m * m
        C['Q0'] = (4 * s + 2 * m * m <= 30 * U) and (K1 + Fr(10 * s, 3) < 36 * U)
        dt = Fr(V * V, 3) - 2 * s - 1 - a - c
        arcs = {
            'S1': (20 * U - Fr(2 * s, 9) - Fr(2 * m, 3), 32 * U - Fr(2 * s, 9) - 2 * bm),
            'S0': (40 * U + Fr(2 * s, 9), 52 * U + Fr(2 * s, 9) + m - 2 * bm + Fr(1, 9)),
            'T0': (a - neg(lam[0]) * (s - 1), a + 12 * U - 2 * bm - Fr(s, 3) + K0 + pos(lam[0]) * (s - 1) + 1),
            'T2': (c - neg(lam[2]) * (s - 1), c + 12 * U - 2 * bm - Fr(s, 3) + K2 + pos(lam[2]) * (s - 1) + 1),
            'T1': (dt - 24 * U + 4 * bm + Fr(2 * s, 3) - K1 - neg(lam[1]) * (s - 1), dt + pos(lam[1]) * (s - 1) + 1)}
        C['arcs<nu'] = all(be - al < nu for al, be in arcs.values())
        aS1, bS1 = arcs['S1']; aS0, bS0 = arcs['S0']; aT0, bT0 = arcs['T0']; aT2, bT2 = arcs['T2']
        if which == 'A1':
            C['W0'] = s >= Fr(2 * o + 6, m) + 1
            C['W1'] = aT0 > bS0
            C['W2'] = bT0 < aT2
            C['W3'] = bT2 < aS1 + nu
            C["W1'"] = Fr(11 * s, 9) + m + 2 <= U
            C["W2'"] = K0 + 2 <= 2 * U
            C["W3'"] = Fr(8 * s, 9) + K2 + m <= U
            C['order'] = aS1 < bS1 < aS0 < bS0 < aT0 <= bT0 < aT2 <= bT2 < aS1 + nu
            bound = 4 * E - 54 * s - 2 * o - 3 * m - 3
            bform = Fr(4 * b, 5) - 36 * bm - 54 * s - 9 * m + 6
            C['bound>=bform'] = bound >= bform
            C['bform>=4b/5-281b^2/3'] = cube_le(Fr(4 * b, 5) - bform, 281, b)
            C['bound>=4b/5-281b^2/3'] = cube_le(Fr(4 * b, 5) - bound, 281, b)
            loss = norm(Fr(4 * b, 5) - bound, k); lossf = norm(Fr(4 * b, 5) - bform, k)
        else:
            C['V1'] = Fr(68 * s, 9) + 3 * m + 1 <= 4 * U
            C['V2'] = Fr(8 * s, 3) + K2 + 1 <= 12 * U
            C['V3'] = Fr(8 * s, 9) + K0 + m + 1 <= 12 * U
            C['V5'] = Fr(34 * s, 9) + 4 * bm <= 8 * U
            al1, be1 = 32 * U + 4 * bm + 2, 40 * U + Fr(2 * s, 9) - 2
            al2, be2 = 52 * U + Fr(2 * s, 9) + m + 1, 56 * U - Fr(10 * s, 3) - 2 * m - 4
            C['step1'] = (bS1 < aS0) and (bS0 < aS1 + nu) and (bS0 < aT0) and (bT0 < aS1 + nu) and (bT2 < aS0 + nu) \
                and aT2 > 68 * U - 1 and bT0 < aT2 + nu
            C['Lam>=0'] = (be1 - al1 - 4 * (s - 1) >= 0) and (be2 - al2 - 4 * (s - 1) >= 0) and be1 < al2
            C['new'] = (bS1 < al1) and (be1 + 1 < aS0) and (bS0 < al2) and (be2 + 1 < aT0) and (bT0 - nu < al1) \
                and (bT2 - nu < al1) and (aT2 > be2 + 1)
            tau = Fr(30 * b, m) / p + Fr(5 * m, p)
            C['tau<1'] = tau < 1
            bound = Fr(9 * b, 10) - 30 * bm - Fr(326, 3) * s - (6 + Fr(9, 4) / (1 - tau)) * m * m - Fr(145, 10) * m + Fr(26, 10)
            C['bound>=9b/10-311b^2/3'] = cube_le(Fr(9 * b, 10) - bound, 311, b)
            loss = norm(Fr(9 * b, 10) - bound, k); lossf = None
        out[which] = dict(C=C, bound=bound, loss=loss, lossf=lossf, j=P['j'], m=m, s=s, V=V, o=o, x=m / 2 ** (k / 3),
                          pt1=(2 * s + 12 * m + 8, s + 1 + 2 * P['cstar']))
    return dict(k=k, out=out)

if __name__ == '__main__':
    lo, hi = int(sys.argv[1]), int(sys.argv[2])
    worst = {'A1': (0, None), 'A2': (0, None)}
    for k in range(lo, hi + 1, 2):
        R = run(k)
        if 'nocanon' in R:
            print(k, 'no canonical j', R['nocanon']); continue
        line = [f"k={k}"]
        for w in ('A2', 'A1'):
            O = R['out'][w]
            fails = [n for n, v in O['C'].items() if not v]
            line.append(f"{w}: j={O['j']} x={O['x']:.3f} "
                        f"bound/b={float(O['bound'] / (1 << k)):.5f} loss={O['loss']:.2f} fails={fails}")
            if k >= 31 and O['loss'] > worst[w][0]: worst[w] = (O['loss'], k)
            if w == 'A1' and k >= 31 and O['lossf'] > worst.get('A1f', (0, 0))[0]: worst['A1f'] = (O['lossf'], k)
        if k <= 61 or k % 200 == 1: print(' | '.join(line), flush=True)
        else:
            if any(not v for w in ('A2', 'A1') for v in R['out'][w]['C'].values()) and k >= 25:
                print(' | '.join(line), flush=True)
        if k in (21, 23, 25):
            print('   Part1 numbers (2s+12m+8, s+1+2c*, o):', R['out']['A2']['pt1'], R['out']['A2']['o'])
    print('worst over k>=31 (loss, k):', worst)
