#!/usr/bin/env python3
"""Driver: every threshold of XII-13 used for M >= 5,333,334, re-evaluated rigorously at its recorded value (rig.py)."""
import sys, os, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from rig import *

def out(s): print(s, flush=True)
mode = sys.argv[1] if len(sys.argv) > 1 else 'all'

if mode in ('all', 'lists'):
    for M0 in (3700000, 7875024, 44184955):
        lists(M0, AL, out)

if mode in ('all', 'a3'):
    A3 = [(2, 1, AL, 100, 100, 7875024), (2, 3, AL, 60, 60, 7209225), (2, 5, AL, 30, 80, 5461959), (3, 1, AL, 80, 80, 7093566),
          (3, 2, AL, 40, 60, 3511365), (3, 4, AL, 40, 60, 4920412),
          (1, 2, BE, 40, 60, 1251367), (1, 3, BE, 20, 60, 576831), (1, 4, BE, 20, 80, 1018154), (1, 5, BE, 20, 100, 1584431), (1, 6, BE, 20, 100, 2276752)]
    for q, t, al, R, N, MA in A3:
        MI = q * q * (N - 1) ** 3 + 3 * R ** 3 * t * t + 1
        r = ratio_A3(q, t, MA, R, N, al)
        extra = ' '.join('%d:%s' % (Mz, 'ok' if ratio_A3(q, t, Mz, R, N, al).lo > 1 else 'FAIL') for Mz in (MA + 1, 2 * MA, 10 * MA, 10 ** 9))
        out('A3 (%d;%d) bar %s (R,N)=(%d,%d) M_I=%d M_A=%d: ratio in %s -> %s; margin lo-1 = %.3e; later points %s' % (
            q, t, al, R, N, MI, MA, r, 'HOLDS' if r.lo > 1 and MA >= MI else ('FAILS' if r.hi < 1 else 'UNDECIDED'), r.lo - 1, extra))

if mode in ('all', 'a1'):
    for tau, Me in ((1, 13462067), (2, 15909335), (4, 23376453), (5, 28974204), (7, 37509678), (8, 40438505), (10, 44184955)):
        r = ratio_A1(tau, Me, AL, [100] * 60)
        rm = ratio_A1(tau, Me - 1, AL, [100] * 60)
        extra = ' '.join('%d:%s' % (Mz, 'ok' if ratio_A1(tau, Mz, AL, [100] * 60).lo > 1 else 'FAIL') for Mz in (Me + 1, 2 * Me, 10 ** 9, 10 ** 12))
        out('A1 tau=%d M_th=%d: ratio in %s -> %s; margin lo-1 = %.3e; at M_th-1: ratio in %s; later points %s' % (
            tau, Me, r, 'HOLDS' if r.lo > 1 else ('FAILS' if r.hi < 1 else 'UNDECIDED'), r.lo - 1, rm, extra))

if mode in ('all', 'b'):
    t0 = time.time(); uniV(24); out('uniV(24) built in %.0f s' % (time.time() - t0))
    for tau, Mc in ((11, 40292185), (13, 27908346), (14, 23825265), (16, 18214206), (17, 16286252), (19, 13562574), (20, 12610727), (22, 11272682)):
        res, c3, non = certU3(Mc, AL, 24, PROF_V)
        tot = res + c3 * DbarU(tau, Mc, AL) + non
        res2, c32, non2 = certU3(Mc - 1, AL, 24, PROF_V); tot2 = res2 + c32 * DbarU(tau, Mc - 1, AL) + non2
        out('B tau=%d M_th=%d: bound in %s -> %s; margin 1/2 - hi = %.3e (relative %.3e); at M_th-1: %s' % (
            tau, Mc, tot, 'HOLDS (< 1/2)' if tot.hi < D('0.5') else ('FAILS' if tot.lo >= D('0.5') else 'UNDECIDED'), D('0.5') - tot.hi, (D('0.5') - tot.hi) * 2, tot2))
    MB = 10819336
    res, c3, non = certU3(MB, AL, 24, PROF_V)
    worst = None; bad = []
    for tau in range(23, 401):
        tot = res + c3 * DbarU(tau, MB, AL) + non
        if not tot.hi < D('0.5'): bad.append(tau)
        if worst is None or tot.hi > worst[1].hi: worst = (tau, tot)
    v400 = I.q((1 / ((AL - F(6, 3 * 5333334)) * 400)) ** 2)
    tv = res + c3 * v400 + non
    out('B(a) at M_B=%d: tau 23..400 not certified: %s; largest bound at tau=%d: %s, margin 1/2 - hi = %.3e (relative %.3e); tau > 400 via v400: %s -> %s' % (
        MB, bad, worst[0], worst[1], D('0.5') - worst[1].hi, (D('0.5') - worst[1].hi) * 2, tv, 'HOLDS' if tv.hi < D('0.5') else 'NOT'))
    res, c3, non = certU3(MB - 1, AL, 24, PROF_V)
    out('B(a) at M_B-1: tau=23 bound %s' % (res + c3 * DbarU(23, MB - 1, AL) + non))
