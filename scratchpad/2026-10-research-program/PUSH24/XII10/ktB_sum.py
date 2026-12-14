#!/usr/bin/env python3
"""XII-10 KT-B: summary.   python3 -I ktB_sum.py ktB.classes ktB_nomed.out ktB_med.out [noends]  > ktB.summary

Per digit: the profile |nu_M(r)|, r <= 12; the bounds of Lemma V (exact c for this m, VBound) against the measured
Zrel, Nrel, |P(jM)| (rule K6); the weighted certificate with the measured values (rule K7); exact ends capped at E
(rule K5).  Per class and per range of M: the largest values."""
import sys, os
from math import sqrt, pi
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib10 as L, lib9 as L9

def main():
    fcls, files = sys.argv[1], sys.argv[2:4]
    noends = len(sys.argv) > 4
    cls = {}
    for line in open(fcls):
        f = line.split()
        cls[(int(f[1]), int(f[4]))] = (int(f[2]), int(f[3]))
    H = {}; V = {}
    for fn in files:
        if not os.path.exists(fn): continue
        for line in open(fn):
            f = line.split()
            if not f: continue
            if f[0] == 'H': H[(int(f[1]), int(f[2]), f[3])] = [float(v) for v in f[4:]]
            elif f[0] == 'V': V[(int(f[1]), int(f[2]), f[3])] = [float(v) for v in f[4:]]
    R0 = 12
    profV = L.profile_V()
    vb = {}
    k6 = 0; k6ex = []; ndig = 0; nexc = 0
    stats = {}          # (q0, |tau|) -> dict
    worst_ratio = 0.0
    certrows = []
    VKEYS = set(L.classes_V()); k7 = []; k7n = [0]; k7max = [0.0]; k7res = [0.0]
    maxend = {}
    k5 = []
    medmax = {}
    for (M, x), (q0, tau) in sorted(cls.items()):
        if (M, x, 'bQ') not in H: continue
        ndig += 1
        if M not in vb:
            vb.clear(); vb[M] = L.VBound(M, R0)
        B = vb[M]; m = 9 * M; b = m + 1; T = B.T
        s_M = x * x % M
        prof = [abs(L.cres(r * s_M, M)) for r in range(1, R0 + 1)]
        exc = any(prof[r] < profV[r] for r in range(R0))
        nexc += exc
        e0 = {'a': B.err('a', 0, prof), 'b': B.err('b', 0, prof)}
        e2 = {'a': B.err2('a', prof), 'b': B.err2('b', prof)}
        key = (q0, abs(tau))
        st = stats.setdefault(key, {'n': 0, 'maxP': 0.0, 'maxratio': 0.0, 'maxcert': {}, 'exc': 0})
        st['n'] += 1; st['exc'] += exc
        for seq, sq in (('bQ', 'b'), ('aL', 'a'), ('aH', 'a')):
            v = H[(M, x, seq)]
            Zrel, Nrel = v[0], v[1]; P = [None] + v[2:]
            # K6: bounds
            if abs(Zrel - 1) > e0[sq] + 1e-9: k6 += 1; k6ex.append(('Z', M, x, seq, Zrel, e0[sq]))
            if e0[sq] < 1 and Nrel > (1 + e2[sq]) / (1 - e0[sq]) ** 2 + 1e-9: k6 += 1; k6ex.append(('N', M, x, seq, Nrel, e2[sq], e0[sq]))
            for j in range(1, 18):
                if j == 9: continue
                bd = B.err(sq, j, prof) / (1 - e0[sq]) if e0[sq] < 1 else 9.9
                if P[j] > bd + 1e-9: k6 += 1; k6ex.append(('P', M, x, seq, j, P[j], bd))
                if bd < 9: st['maxratio'] = max(st['maxratio'], P[j] / bd); worst_ratio = max(worst_ratio, P[j] / bd)
                st['maxP'] = max(st['maxP'], P[j])
        # K7: certificate with measured values, both ends
        for end, seq in (('low', 'aL'), ('high', 'aH')):
            va = H[(M, x, seq)]; vq = H[(M, x, 'bQ')]
            res = 0.0
            for j in range(1, 18):
                p, r = L.pr9(j)
                w = 2 * L.Ftr(j * M / b)
                if j == 9:
                    rho = 1.0 / q0 - abs(tau) / (q0 * m)
                    res += w * min(1.0, (1.0 / (2 * T * rho)) ** 2)
                elif p % q0 == 0:
                    i = p // q0
                    u = min(1.0, L.DT(T, i * abs(tau) / (m * r)) + (r - 1) * r * r / T ** 2)
                    res += w / sqrt(r) * u * va[1 + j] * vq[1 + j]
                else:
                    rho = 1.0 / q0 - p * abs(tau) / (q0 * m)
                    res += w / sqrt(r) * (min(1.0, (r / (2 * T * rho)) ** 2) + (r - 1) * r * r / T ** 2)
            # measured norm: b ||alpha|| ||beta|| = b * sqrt(Nrel_a * 3m/(2 la T) * Nrel_b * 3m/(2 lb T))
            la, lb = B.ell['a'], B.ell['b']
            norm = b * sqrt(va[1] * 3 * m / (2 * la * T) * vq[1] * 3 * m / (2 * lb * T))
            nonres = sqrt(m) / T * (norm - 0.5) + 3 * pi * pi / (4 * b ** 3)
            tot = res + nonres
            rng = 0 if M < 500000 else 1 if M < 1000000 else 2
            cur = st['maxcert'].get(rng, (0, 0, 0, 0))
            if tot > cur[0]: st['maxcert'][rng] = (tot, res, M, x)
            if exc: certrows.append((M, x, q0, tau, end, res, nonres, tot))
            if not exc and M >= L.M_V and key in VKEYS:
                k7n[0] += 1; k7max[0] = max(k7max[0], tot); k7res[0] = max(k7res[0], res)
                if tot >= 0.5: k7.append((M, x, q0, tau, end, res, nonres, tot))
            # median split for comparison
            if (M, x, end) in V:
                vv = V[(M, x, end)]
                mm = max(vv[j - 1] for j in range(1, 18) if j != 9)
                medmax[key] = max(medmax.get(key, 0.0), mm)
        if not noends:
            E = L.Eend(m)
            J = L9.J_exact(b, x, cap=E); K = L9.K_exact(b, x, cap=E)
            me = maxend.setdefault(key, [0.0, 0, 0])
            for e in (J, K):
                if e / m > me[0]: me[0] = e / m; me[1] = M; me[2] = x
            if M >= 500000 and (J >= E or K >= E): k5.append((M, x, q0, tau, J, K, E))
    print('KT-B summary: digits %d (with all three H lines), digits with a small nu_M(r) relative to the profile of Theorem B: %d' % (ndig, nexc))
    print('profile of Theorem B (r = 1..12):', profV)
    print('rule K5 (an end >= E at M >= 500000): %d' % len(k5))
    for r in k5[:20]: print('   K5', r)
    print('rule K6 (a measured quantity above its bound): %d violations; largest measured/bound over all |P(jM)|: %.4f' % (k6, worst_ratio))
    for r in k6ex[:20]: print('   K6', r)
    print('rule K7 (digits of the 16 classes of Theorem B without a small nu_M(r), at M >= 1,777,778: right side of (W) with the measured |P|, |Q|, norms >= 1/2): %d of %d digit-ends; largest value %.4f (largest resonant part %.6f)' % (len(k7), k7n[0], k7max[0], k7res[0]))
    for r in k7[:20]: print('   K7', r)
    print('per class (q0; |tau|): digits, exceptional, largest |P(jM)| or |Q(jM)| (9 !| j), largest measured/bound, largest end/m (at M, x),')
    print('   largest certificate value res+nonres with measured |P||Q| and measured norms for M < 5e5, 5e5 <= M < 1e6, M >= 1e6; largest median-split |V(jM)|')
    for key in sorted(stats):
        st = stats[key]
        me = maxend.get(key, [0, 0, 0])
        cs = ' | '.join('%.4f (res %.4f, M=%d)' % (st['maxcert'][r][0], st['maxcert'][r][1], st['maxcert'][r][2]) if r in st['maxcert'] else '-' for r in (0, 1, 2))
        print('  (%d; %d): n %d exc %d maxP %.5f ratio %.4f end/m %.6f (M=%d x=%d) | %s | med %.5f' % (key[0], key[1], st['n'], st['exc'], st['maxP'], st['maxratio'], me[0], me[1], me[2], cs, medmax.get(key, -1)))
    print('exceptional digits (a small nu_M(r)): certificate with measured values (first 40):')
    for r in certrows[:40]: print('   X M=%d x=%d (%d;%d) %s res %.4f nonres %.4f total %.4f' % r)
    print('KTB-SUMMARY-END')

main()
