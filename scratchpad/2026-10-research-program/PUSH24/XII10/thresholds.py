#!/usr/bin/env python3
"""XII-10: the computations that are part of Theorems A, B and C (PROOF sections 4, 7, 8).  2 s.

  python3 -I thresholds.py > thresholds.out

1. The class lists of XII-9's Computation T at M0 = 1,777,778 (lib9.table9 / table1, unchanged code).
2. Theorem A: for each class (q0; t) of 3 | x the least M0 at which the inequality of Proposition 5 holds with the
   uniform constants of Lemmas 4 and 6 (and then for every M >= M0), for the profile |nu_M(r)| >= N (r <= R), and
   the integrality bound that makes this profile automatic.  The two exceptional digits of (8; +-1).
3. Theorem B: the profile N_r, and for each class (q0; tau) of 3 !| x the uniform bound of the right side of (W)
   at M0 = 1,777,778.
"""
import sys, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib10 as L, lib9 as L9
from math import sqrt

def least(pred, lo=1000, hi=10 ** 10):
    assert pred(hi)
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if pred(mid): hi = mid
        else: lo = mid
    return hi

def main():
    M0 = L.M_V
    print('XII-10 thresholds')
    print('=' * 100)
    print('1. Class lists at M0 = %d (XII-9 Computation T; thresholds 1/2 - Ebar_9, 1/2 - Ebar_1)' % M0)
    thr9, t9 = L9.table9(M0); thr1, t1 = L9.table1(M0)
    print('   3 | x : threshold %.6f; listed (q0, |t|, S9): %s' % (thr9, ', '.join('(%d;%d) %.4f' % r for r in t9)))
    print('   3 !| x: threshold %.6f; listed classes: %d' % (thr1, len(t1)))
    byq = {}
    for q, t, s in t1: byq.setdefault(q, []).append((t, s))
    for q in sorted(byq):
        print('      q0 = %d: |tau| in {%s}; largest S1 %.4f' % (q, ', '.join(str(t) for t, s in byq[q]), max(s for t, s in byq[q])))
    # the odd classes: wall hypotheses at M0
    worst = 0; wb = 0
    for q, t, s in t9:
        if q % 2:
            qq, tau = q, 27 * t
            while qq % 3 == 0: qq //= 3; tau //= 3
            worst = max(worst, 900 * qq * tau); wb = max(wb, (L9.wall_bound(M0, qq, tau) + 6) / (9 * M0))
    for q, t, s in t1:
        if q % 2:
            worst = max(worst, 900 * q * t); wb = max(wb, (L9.wall_bound(M0, q, t) + 6) / (9 * M0))
    print('   odd classes: 900 q |tau| <= %d <= M0; wall bound + 6 <= %.5f m < 0.0885 m' % (worst, wb))
    ev9 = [(q, t) for q, t, s in t9 if q % 2 == 0]
    ev1 = [(q, t) for q, t, s in t1 if q % 2 == 0]
    print('   even classes: 3 | x: %s;  3 !| x: %s' % (ev9, ev1))
    print()
    print('2. Theorem A (3 | x).  ell = Delta-length of Lemma 4; (R, N) = profile of Lemma 6; M_R = least M0 with')
    print('   (ell/(6|t|) - 1/M)(0.39825 - 2/M)(ell/2 - 4/M)(1 - epsS) > (1 + 8/sqrt(M))/sqrt(M);  M_I = integrality bound;  M_A = max.')
    grid = [(R, N) for R in (10, 15, 20, 30, 40, 60, 80, 100, 150, 200, 300) for N in (3, 4, 5, 6, 8, 10, 12, 15, 20, 30, 40, 60, 80)]
    for q0, t in ((2, 3), (4, 1), (4, 3), (6, 3), (8, 1)):
        best = None
        for R, N in grid:
            if not L.thrA_holds(q0, t, 10 ** 10, R, N)[0]: continue
            MR = least(lambda M: L.thrA_holds(q0, t, M, R, N)[0])
            MI = q0 * q0 * (N - 1) ** 3 + R ** 3 * t * t + 1
            MA = max(MR, MI)
            if best is None or MA < best[0]: best = (MA, MR, MI, R, N)
        MA, MR, MI, R, N = best
        ok, marg, eps, ell = L.thrA_holds(q0, t, MA, R, N)
        at = abs(t)
        ginf = (9 - 3 * at * 0.7965) / q0
        print('   (%d; +-%d): g = %.6f, ell(M_A) = %.7f, R = %d, N = %d, epsS <= %.5f, M_R = %d, M_I = %d, M_A = %d (margin %.7f at M_A; holds: %s)' % (
            q0, t, ginf, ell, R, N, eps, MR, MI, MA, marg, ok))
        # monotonicity spot check on a grid above M_A
        for M in (MA, MA + 1, 2 * MA, 10 * MA, 10 ** 9, 10 ** 12):
            assert L.thrA_holds(q0, t, M, R, N)[0]
    # the exceptional digits of (8; +-1)
    def pe(r, M): return r // 4 if r % 4 == 0 else M // 5
    R = 40
    MX = least(lambda M: L.thrA_holds(8, 1, M, R, None, prof_exc=pe)[0])
    ok, marg, eps, ell = L.thrA_holds(8, 1, MX, R, None, prof_exc=pe)
    print('   (8; +-1), the digits (m +- 3)/2 (x\' = +-1/2 mod M; nu_M(4k) = k, |nu_M(r)| >= M/5 otherwise): R = %d, epsS <= %.5f, M_R = %d (margin %.7f)' % (R, eps, MX, marg))
    for M in (MX, 2 * MX, 10 ** 7, 10 ** 10): assert L.thrA_holds(8, 1, M, R, None, prof_exc=pe)[0]
    print()
    print('3. Theorem B (3 !| x) at M0 = %d: R0 = %d, profile N_r (fixed integers; chosen as max(3, ceil(%d sqrt(w_r)))):' % (M0, L.R0_V, L.C_V))
    prof = L.profile_V()
    print('   N_r (r = 1..%d) = %s;  number of pairs (r, nu), 0 < |nu| < N_r: %d' % (L.R0_V, prof, 2 * sum(n - 1 for n in prof)))
    print('   uniform bounds: m/(2T) <= %.6f; ETA_C = %g; tails: tail_0 = %.6f, max_j tail_j = %.6f, tail(phi^2) = %.6f' % (
        1.0 / (2 * (L.ALPHA / 2 - 3.0 / (9 * M0))), L.ETA_C, L.hann_env_tail(L.R0_V, 0), max(L.hann_env_tail(L.R0_V, j) for j in range(18)), L.hann2_env_tail(L.R0_V)))
    worst = 0
    for q, t in ev1:
        res, non, tot, e0, e2 = L.certU(q, t, M0, L.R0_V, prof)
        worst = max(worst, tot)
        print('   (%d; +-%d): err_0 <= %.5f, err^(2) <= %.5f, resonant <= %.5f, non-resonant <= %.5f, total <= %.5f %s' % (q, t, e0, e2, res, non, tot, '< 1/2' if tot < 0.5 else 'FAILS'))
    print('   largest total: %.5f' % worst)
    # the same for larger M0 (the bound decreases)
    for Mx in (2 * 10 ** 6, 5 * 10 ** 6, 10 ** 7, 10 ** 8, 10 ** 10):
        w2 = max(L.certU(q, t, Mx, L.R0_V, prof)[2] for q, t in ev1)
        assert w2 < worst
        print('   at M0 = %d the largest total is %.5f' % (Mx, w2))
    # the classes of XII-9's list at 10^6 that are not listed at M0, with the same certificate (not needed)
    _, t1old = L9.table1(10 ** 6)
    extra = [(q, t) for q, t, s in t1old if q % 2 == 0 and (q, t) not in ev1]
    print('   classes listed at 10^6 but not at M0 (excluded by XII-9\'s certificate itself, S1 < %.4f): %s' % (thr1, extra))
    print()
    print('4. Theorem D (the middle of the word for pairs of digits of K9 = (2; +-1) and C4 = (4; +-1), not both in K9, both runs >= 4m/45 - 3.8):')
    hD = L.heights_D()
    print('   integrality: 27 j^3 q_a t_c = q_c (q_a eta + 2 j t_a)^3 (mod M), 1 <= j <= 17, |eta| <= 17: the two sides are at most %d in sum;  M_D = %d' % (hD, hD + 1))
    assert L.M_D == hD + 1
    bg, cG = L.boundD_generic(L.M_D); bf, rf = L.boundD_family(L.M_D)
    print('   generic pairs (d_j(X7) >= %d for 1 <= j <= 17): c_G <= %.5f, Phi <= (8.5 + 36/b)(c_G/%d)^2 + E + eps <= %.5f < 1/2  (E <= %.5f)' % (L.H_D, cG, L.H_D, bg, L.E_mid(9 * L.M_D)))
    print('   family a + c = m (segment X5 or X3): resonant part <= %.5f, Phi <= %.5f < 1/2' % (rf, bf))
    for Mx in (5 * 10 ** 6, 10 ** 7, 10 ** 8, 10 ** 10):
        assert L.boundD_generic(Mx)[0] < bg and L.boundD_family(Mx)[0] < bf
    assert bg < 0.5 and bf < 0.5
    print('   (both bounds decrease with M0: checked at 5e6, 1e7, 1e8, 1e10)')
    print('THRESHOLDS-END')

main()
