import sys, os
sys.dont_write_bytecode = True; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib13 as L
from math import sqrt, ceil
def mkprof(C, R0):
    cb = L.uniV(R0)[0]
    out = []
    for r in range(1, R0 + 1):
        w = max(cb[j][r][0] + cb[j][r][1] for j in range(6))
        out.append(max(3, ceil(C * sqrt(w))))
    return out
for al in (0.07, 0.085):
    for R0, C in ((12, 800), (12, 1600), (24, 1600), (24, 3200), (28, 3200)):
        prof = mkprof(C, R0)
        print('alpha %.3f R0=%d C=%d prof=%s sum=%d' % (al, R0, C, prof[:8], sum(prof)))
        for M0 in (5400000, 8000000, 10000000, 12000000, 15000000, 20000000, 30000000, 45000000):
            r = L.certU3(M0, al, R0, prof)
            res, c3, non, e0, e2, Xi = r
            # largest |tau| not closed
            bad = [t for t in range(1, 200) if t % 3 and res + c3 * L.DbarU(t, M0, al) + non >= 0.5]
            print('   M0=%9d res124=%.5f c3=%.4f nonres=%.4f e0=%.4f e2=%.4f Xi=%.4f | tau not closed: %s' % (M0, res, c3, non, e0, e2, Xi, (bad if len(bad) < 30 else 'all up to %d (%d)' % (bad[-1], len(bad)))))
