import sys
sys.dont_write_bytecode = True; import os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib13 as L
for al in (0.07, 0.085, 0.13):
    for M0 in (1200000, 2000000, 3700000, 5000000, 10000000, 15000000, 45000000, 100000000):
        m0 = 3 * M0
        e3, e1 = L.Ebar(m0, 3, al), L.Ebar(m0, 1, al)
        line = 'al=%.3f M0=%9d Ebar3=%.4f Ebar1=%.4f' % (al, M0, e3, e1)
        if e3 < 0.5 - L.S3_empty(M0):
            thr, t3 = L.table3(M0, al)
            byq = {}
            for q0, t, s in t3: byq.setdefault(q0, []).append(t)
            line += ' | T3: ' + '; '.join('q%d:%s' % (q, ','.join(map(str, byq[q])) if len(byq[q]) < 12 else '%d vals to %d' % (len(byq[q]), byq[q][-1])) for q in sorted(byq))
        if e1 < 0.5 - L.S1_empty(M0, al):
            thr, t1 = L.table1(M0, al)
            byq = {}
            for q0, t, s in t1: byq.setdefault(q0, []).append(t)
            line += ' | T1: ' + '; '.join('q%d: %d vals to %d' % (q, len(byq[q]), byq[q][-1]) for q in sorted(byq))
        print(line)
