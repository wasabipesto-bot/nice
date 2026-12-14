#!/usr/bin/env python3
"""XII-9: the two class tables of PROOF.md section 3 (a computation that is part of Theorem 4).

  python3 -I tables.py [M0 ...]      default M0 = 1500000

For each M0: the non-resonant bounds Ebar_9, Ebar_1 at m0 = 9 M0 (valid for every m >= m0), the classes
(q0, |t|) of 3 | x and (q0, |tau|) of 3 !| x with S9, S1 >= 1/2 - Ebar (every other digit has both ends
< 0.0885 m), the wall representation (q, tau) of the classes with odd q0 and the hypotheses of Lemma W6
(M0 >= 900 q |tau|, and the run bound + 6 < 0.0885 m at M0)."""
import sys, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from math import gcd, sqrt
import lib9 as L

def wall_rep9(q0, t):
    q, tau = q0, 27 * t
    while q % 3 == 0: q //= 3; tau //= 3
    return q, tau

def main():
    M0s = [int(a) for a in sys.argv[1:]] or [1500000]
    for M0 in M0s:
        m0 = 9 * M0
        print('=' * 100)
        print('M0 = %d   m0 = %d   B = %g' % (M0, m0, L.BCUT))
        e9, e1 = L.Ebar(m0, 9), L.Ebar(m0, 1)
        print('Ebar_9(m0) = %.6f   Ebar_1(m0) = %.6f   (thresholds 1/2 - Ebar: %.6f, %.6f)' % (e9, e1, 0.5 - e9, 0.5 - e1))
        print('no small frequency at all: S9_empty = %.6f, S1_empty = %.6f' % (L.S9_empty(M0), L.S1_empty(M0)))
        thr9, t9 = L.table9(M0)
        thr1, t1 = L.table1(M0)
        print('\n3 | x: classes q0 x\'^3 = t (mod 3M) not excluded by the certificate: %d' % len(t9))
        byq = {}
        for q0, t, s in t9: byq.setdefault(q0, []).append((t, s))
        worst = 0
        for q0 in sorted(byq):
            ts = byq[q0]
            line = '  q0 = %2d: |t| in {%s}' % (q0, ', '.join('%d' % t for t, s in ts))
            if q0 % 2:
                reps = [wall_rep9(q0, t) for t, s in ts]
                need = max(900 * q * abs(tau) for q, tau in reps)
                bnd = max(L.wall_bound(M0, q, tau) + 6 for q, tau in reps)
                worst = max(worst, need)
                line += '   walls: (q, tau) = %s; 900 q|tau| <= %d; run bound + 6 <= %.1f = %.5f m0 (E = %d)' % (
                    ', '.join('(%d,%d)' % r for r in reps), need, bnd, bnd / m0, L.Eend(m0))
            else:
                line += '   EVEN: ' + ('class K9' if (q0 == 2 and [t for t, s in ts] == [1]) else 'residual (K9 is |t| = 1 of q0 = 2)' if q0 == 2 else 'residual')
            print(line)
            print('           S9 = %s' % ', '.join('%.4f' % s for t, s in ts))
        print('\n3 !| x: classes q0 x^3 = tau (mod m) not excluded by the certificate: %d' % len(t1))
        byq = {}
        for q0, tau, s in t1: byq.setdefault(q0, []).append((tau, s))
        for q0 in sorted(byq):
            ts = byq[q0]
            taus = [tau for tau, s in ts]
            line = '  q0 = %2d: %3d values of |tau|, from %d to %d' % (q0, len(taus), taus[0], taus[-1])
            if q0 % 2:
                need = 900 * q0 * taus[-1]
                bnd = max(L.wall_bound(M0, q0, tau) + 6 for tau in taus)
                worst = max(worst, need)
                line += '   walls: 900 q|tau| <= %d; run bound + 6 <= %.1f = %.5f m0' % (need, bnd, bnd / m0)
            else:
                line += '   EVEN: residual'
            print(line)
            if len(taus) <= 40: print('           |tau| in {%s}' % ', '.join(map(str, taus)))
            else: print('           |tau| in {%s, ..., %s}' % (', '.join(map(str, taus[:12])), ', '.join(map(str, taus[-6:]))))
            print('           largest S1 = %.4f (|tau| = %d), smallest listed S1 = %.4f' % (max(s for tau, s in ts), max(ts, key=lambda r: r[1])[0], min(s for tau, s in ts)))
        print('\nwall hypothesis M0 >= 900 q |tau| for every odd class: needs M0 >= %d : %s' % (worst, 'OK' if M0 >= worst else 'FAILS'))

main()
