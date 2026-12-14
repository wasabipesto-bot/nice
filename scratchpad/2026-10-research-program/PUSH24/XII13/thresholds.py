#!/usr/bin/env python3
"""XII-13: the computations that are part of Proposition A, Theorems A3, A1, B, D and C (PROOF sections 3-10).

  python3 -I thresholds.py > thresholds.out          (about 20 s)

1. Class lists of the certificate at alpha = 7/100 (Proposition A) at M0 = 3,700,000, at M_T3 and at M3.
2. Theorem A3 (3 | x, exact counting): for each class the least M0 at which (*) holds with the uniform constants,
   for the bar 7/100 (classes outside S) and the bar 13/100 (classes (1; +-t), 2 <= t <= 6, of S).
3. Theorem D (the middle for pairs of S): the cube test, the integrality bound, the two uniform bounds of Phi.
4. Theorem B (3 !| x, weighted certificate) and Theorem A1 (classes (1; tau), exact counting): the profile, the
   uniform pieces, the threshold of every |tau| <= 22 by both methods, the threshold M_B for |tau| >= 23.
5. M3.   6. The same thresholds at the bar 17/200 (what a smaller E3 would give; not part of any theorem).
"""
import sys, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib13 as L
from math import sqrt, gcd

GRID = [(R, N) for R in (10, 15, 20, 30, 40, 60, 80, 100, 150, 200) for N in (8, 12, 15, 20, 30, 40, 60, 80, 100, 120)]

def bestA3(q0, t, al):
    best = None
    for R, N in GRID:
        Mx = L.MA3(q0, t, R, N, al)
        if Mx and (best is None or Mx < best[0]): best = (Mx, R, N)
    return best

def show_lists(M0, al, full1=False):
    m0 = 3 * M0
    e3, e1 = L.Ebar(m0, 3, al), L.Ebar(m0, 1, al)
    print('   M0 = %d: Ebar_3 = %.6f, Ebar_1 = %.6f; thresholds 1/2 - Ebar: %.6f, %.6f; no small frequency: S3_empty = %.6f, S1_empty = %.6f' % (
        M0, e3, e1, 0.5 - e3, 0.5 - e1, L.S3_empty(M0), L.S1_empty(M0, al)))
    thr3, t3 = L.table3(M0, al)
    print('      3 | x : %s' % ', '.join('(%d;%d) %.4f' % r for r in t3))
    if e1 < 0.5 - L.S1_empty(M0, al):
        thr1, t1 = L.table1(M0, al)
        byq = {}
        for q, t, s in t1: byq.setdefault(q, []).append((t, s))
        for q in sorted(byq):
            ts = [t for t, s in byq[q]]
            if full1 or len(ts) <= 40: body = ', '.join(map(str, ts))
            else: body = '%s, ..., %s' % (', '.join(map(str, ts[:10])), ', '.join(map(str, ts[-4:])))
            print('      3 !| x, q0 = %d: %d values of |tau| (largest %d): %s; largest S1 %.4f' % (q, len(ts), ts[-1], body, max(s for t, s in byq[q])))
        return t3, t1
    print('      3 !| x: the certificate is vacuous (Ebar_1 >= 1/2 - S1_empty)')
    return t3, None

def main():
    al = L.ALPHA; be = L.BETA
    print('XII-13 thresholds   (alpha = %d/%d, beta = %d/%d, B = %g)' % (L.ALPHA_NUM, L.ALPHA_DEN, L.BETA_NUM, L.BETA_DEN, L.BCUT))
    print('=' * 110)
    print('2. Theorem A3 (3 | x).  (*): (ell/(6|t|) - 1/M)(1.5 a - 2/M)(ell/2 - 4/M)(1 - epsS) > (1 + 8/sqrt(M))/sqrt(M), a = the bar;')
    print('   M_I = q0^2 (N-1)^3 + 3 R^3 t^2 + 1 (Lemma 7); M_A = least M0 >= M_I with (*).')
    MA = {}
    EXC = []          # relative excess of each inequality at its threshold (double precision evaluation)
    for (q0, t, a_, lab) in [(2, 1, al, 'S2'), (2, 3, al, 'S2'), (2, 5, al, 'S2'), (3, 1, al, 'S2'), (3, 2, al, 'S2'), (3, 4, al, 'S2'),
                             (1, 2, be, 'S1'), (1, 3, be, 'S1'), (1, 4, be, 'S1'), (1, 5, be, 'S1'), (1, 6, be, 'S1'),
                             (1, 3, al, 'alt'), (1, 4, al, 'alt'), (1, 5, al, 'alt'), (1, 6, al, 'alt'), (1, 2, al, 'alt'), (1, 1, be, 'alt')]:
        Mx, R, N = bestA3(q0, t, a_)
        ok, ratio, eps, ell = L.thrA3_holds(q0, t, Mx, R, N, a_)
        okm = L.thrA3_holds(q0, t, Mx - 1, R, N, a_)[0] if Mx > L.MI3(q0, t, R, N) else None
        ell_, ginf, epsg, Dinf = L.geomA3(q0, t, Mx, a_)
        print('   [%s] (%d; +-%d) at the bar %.2f: g_inf = %.6f, D_inf = %.6f, ell(M_A) = %.7f, (R, N) = (%d, %d), epsS <= %.5f, M_I = %d, M_A = %d (ratio %.7f; at M_A - 1: %s)' % (
            lab, q0, t, a_, ginf, Dinf, ell, R, N, eps, L.MI3(q0, t, R, N), Mx, ratio, 'fails' if okm is False else ('= M_I' if okm is None else 'HOLDS?')))
        for Mz in (Mx, Mx + 1, 2 * Mx, 10 * Mx, 10 ** 9, 10 ** 12):
            if Mz >= Mx: assert L.thrA3_holds(q0, t, Mz, R, N, a_)[0]
        MA[(q0, t, lab)] = Mx
        if lab != 'alt': EXC.append((ratio - 1, 'A3 (%d;%d) at %.2f' % (q0, t, a_)))
    MT3 = max(v for (q, t, lab), v in MA.items() if lab == 'S2')
    MS1 = max(v for (q, t, lab), v in MA.items() if lab == 'S1')
    print('   M_T3 := max over the classes [S2] = %d;  max over the classes [S1] = %d' % (MT3, MS1))
    print()
    print('4. Theorem B and Theorem A1 (3 !| x).')
    prof = L.profile_V(); pA = L.profile_A1(); pall = L.profile_all()
    print('   Lemma V profile (R0 = %d): N_r = %s' % (L.R0_V, prof))
    print('   Theorem A1 profile: |nu_M(r)| >= %d for r <= %d.  P* = max of the two: sum_r (P*_r - 1) = %d pairs (r, |nu|)' % (L.N_A1, L.R_A1, sum(p - 1 for p in pall)))
    for Mx in (5333334, 10 ** 7, 2 * 10 ** 7, 4 * 10 ** 7):
        res, c3, non, e0, e2, Xi = L.certU3(Mx, al, L.R0_V, prof)
        print('   uniform pieces at M0 = %d: err_0 <= %.5f, err^(2) <= %.5f, Xi <= %.5f, resonant part of j = 1,2,4,5 <= %.5f, c3 = wbar_3 (|P||Q|)(m) <= %.5f, non-resonant <= %.5f' % (Mx, e0, e2, Xi, res, c3, non))
    rows = []
    for tau in range(1, L.TAU_SMALL + 1):
        if tau % 3 == 0: continue
        Mc = L.Mcert(tau); Me = L.Mexact1(tau)
        h = L.thrA1_holds(tau, Me, al, pA)
        rows.append((tau, Mc, Me, h))
        print('   (1; +-%d): certificate from M = %d; exact counting from M = %d (lam = %.5f, lam3 = %.5f, epsS <= %.5f, ratio %.6f) -> M_th = %d by %s' % (
            tau, Mc, Me, h[3], h[4], h[2], h[1], min(Mc, Me), 'the certificate' if Mc <= Me else 'exact counting'))
        assert not L.thrA1_holds(tau, Me - 1, al, pA)[0]
        if Me <= Mc: EXC.append((h[1] - 1, 'A1 tau = %d' % tau))
        else:
            r_ = L.certU3(Mc, al, L.R0_V, prof)
            EXC.append((2 * (0.5 - (r_[0] + r_[1] * L.DbarU(tau, Mc, al) + r_[2])), 'B tau = %d' % tau))
        for Mz in (Me, 2 * Me, 10 ** 9, 10 ** 12): assert L.thrA1_holds(tau, Mz, al, pA)[0]
    Mth = max(min(Mc, Me) for tau, Mc, Me, h in rows)
    # |tau| >= 23: the certificate
    MB = 0; worst = None
    for tau in range(23, 401):
        Mc = L.Mcert(tau)
        if Mc > MB: MB = Mc; worst = tau
    v400 = (1.0 / ((al - 6.0 / (3 * 5333334)) * 400)) ** 2
    r = L.certU3(MB, al, L.R0_V, prof)
    assert r[0] + r[1] * v400 + r[2] < 0.5 and v400 < L.DbarU(worst, MB, al)
    print('   |tau| >= 23: largest certificate threshold over 23 <= |tau| <= 400: M_B = %d (at |tau| = %d); for |tau| > 400: D_T <= 1/((alpha - 6/m)|tau|)^2 <= %.6f, and the bound is < 1/2 at M_B as well' % (MB, worst, v400))
    r_ = L.certU3(MB, al, L.R0_V, prof)
    EXC.append((2 * (0.5 - (r_[0] + r_[1] * L.DbarU(worst, MB, al) + r_[2])), 'B at M_B'))
    M3T1 = max(Mth, MB)
    print('   M3(3 !| x) := max(max_{|tau| <= 22} M_th, M_B) = %d' % M3T1)
    print()
    print('3. Theorem D (the middle for pairs of S = classes (1; +-t), 1 <= t <= %d).' % L.TS)
    cp = L.cube_pairs()
    assert all(abs(a) == abs(c) for a, c in cp)
    hD = L.heights_D()
    print('   t_a^2 t_c is a cube only for |t_c| = |t_a| (checked for 1 <= |t| <= %d: %d pairs).  Integrality: the two sides of' % (L.TS, len(cp)))
    print('   27 j^3 t_a^2 t_c = (eta + 2 j t_a)^3 (mod M), j <= 5, |eta| <= %d, are at most %d in sum: M_int = %d' % (L.H_D // 9 - 1, hD, hD + 1))
    MD = 2000000
    bg, cG = L.boundD_generic(MD)
    print('   M_D := %d.  generic pairs (d_j(X7) >= %d): c_G <= %.5f, Phi <= (2.5 + 12/b)(c_G/%d)^2 + E + eps <= %.5f < 1/2 (E <= %.5f)' % (MD, L.H_D, cG, L.H_D, bg, L.E_mid(3 * MD)))
    assert bg < 0.5 and MD > hD
    for t in range(1, L.TS + 1):
        bf, rf = L.boundD_family(MD, t)
        print('   family a + c = m in (1; +-%d): resonant part <= %.5f, Phi <= %.5f < 1/2' % (t, rf, bf))
        assert bf < 0.5
    for Mz in (3 * 10 ** 6, 10 ** 7, 10 ** 8, 10 ** 10):
        assert L.boundD_generic(Mz)[0] < bg
        for t in range(1, L.TS + 1): assert L.boundD_family(Mz, t)[0] < L.boundD_family(MD, t)[0]
    print('   (all bounds decrease with M0: checked at 3e6, 1e7, 1e8, 1e10)')
    print()
    M3 = max(MT3, MS1, MD, M3T1)
    print('5. M3 := max(M_T3, M_S1, M_D, M3(3 !| x)) = %d   (m >= %d, base >= %d)' % (M3, 3 * M3, 3 * M3 + 1))
    EXC.sort()
    print('   double precision: relative excess of each inequality at its threshold (the least integer at which the computed')
    print('   inequality holds); smallest: %s' % '; '.join('%.2e [%s]' % e for e in EXC[:4]))
    print('   each inequality gains about 1/(2M) = 1e-8 to 1e-7 per unit of M, so at threshold + 1000 every excess is above 1e-5')
    print()
    print('1. Class lists (Proposition A) at alpha = 7/100.')
    t3a, t1a = show_lists(3700000, al)
    t3b, t1b = show_lists(MT3, al)
    t3c, t1c = show_lists(M3, al, full1=True)
    # coverage of the 3 | x lists
    def covered3(t3, Mz):
        bad = []
        for q, t, s in t3:
            if q == 1 and t <= L.TS: continue
            key = (q, t, 'S2')
            if key not in MA or MA[key] > Mz: bad.append((q, t))
        return bad
    print('   3 | x classes listed at M_T3 that are neither in S nor closed by Theorem A3 at M_T3: %s' % covered3(t3b, MT3))
    print('   3 | x classes listed at M3   that are neither in S nor closed by Theorem A3 at M3  : %s' % covered3(t3c, M3))
    print('   3 | x classes listed at 3,700,000 not in S: %s with thresholds %s' % ([(q, t) for q, t, s in t3a if not (q == 1 and t <= L.TS)],
          [MA.get((q, t, 'S2')) for q, t, s in t3a if not (q == 1 and t <= L.TS)]))
    cubes = [t for q, t, s in t1c if q == 1 and round(t ** (1 / 3)) ** 3 == t]
    print('   3 !| x classes listed at M3: %d; cubes among the |tau| of q0 = 1: %s (the digits c, m - c)' % (len(t1c), cubes))
    assert cubes == [1, 8]
    assert all(q in (1, 2) for q, t, s in t1c)
    print('   number of pairs (class, r, nu) of Computation X: %d classes x 2 x %d = %d integers q0^2 nu^3 - r^3 tau^2' % (len(t1c), sum(p - 1 for p in pall), len(t1c) * 2 * sum(p - 1 for p in pall)))
    mx = max(q * q * (pall[0] - 1) ** 3 + L.R_A1 ** 3 * t * t for q, t, s in t1c)
    print('   largest |integer| <= %d' % mx)
    print()
    print('6. For comparison only (not part of any theorem): the same thresholds at the bar 17/200 = 0.085')
    a2 = 0.085
    for (q0, t) in [(2, 1), (2, 3), (3, 1), (3, 2)]:
        Mx, R, N = bestA3(q0, t, a2)
        print('   (%d; +-%d): M_A = %d' % (q0, t, Mx))
    worst = 0
    for tau in range(1, 23):
        if tau % 3 == 0: continue
        def okc(M):
            r = L.certU3(M, a2, L.R0_V, prof)
            return r is not None and r[0] + r[1] * L.DbarU(tau, M, a2) + r[2] < 0.5
        Mc = L.least(okc, 5333334); Me = L.least(lambda M: L.thrA1_holds(tau, M, a2, pA)[0], 10 ** 6)
        worst = max(worst, min(Mc, Me))
    print('   3 !| x: max over |tau| <= 22 of min(certificate, exact counting) = %d' % worst)
    for Mz in (1500000, 1700000, 2000000):
        e1 = L.Ebar(3 * Mz, 1, a2)
        print('   classification of 3 !| x at M0 = %d: Ebar_1 = %.4f %s' % (Mz, e1, '(usable)' if e1 < 0.5 - L.S1_empty(Mz, a2) else '(vacuous)'))
    for Mz in (3500000, 3600000, 3700000):
        e1 = L.Ebar(3 * Mz, 1, al)
        print('   at the bar 7/100: classification of 3 !| x at M0 = %d: Ebar_1 = %.4f %s' % (Mz, e1, '(usable)' if e1 < 0.5 - L.S1_empty(Mz, al) else '(vacuous)'))
    print('THRESHOLDS-END')

main()
