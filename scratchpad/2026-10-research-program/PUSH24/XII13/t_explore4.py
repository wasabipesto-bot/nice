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
prof = mkprof(3200, 24)
print(prof)
for al in (0.07, 0.085):
    print('alpha', al)
    for N6, R6 in ((100, 60), (150, 80), (200, 100), (300, 100), (300, 150)):
        pA = [max(prof[r - 1] if r <= 24 else 0, N6) for r in range(1, R6 + 1)]
        line = '  N6=%d R6=%d:' % (N6, R6)
        for tau in (1, 2, 4, 5, 7, 8, 10, 11, 13, 14, 16, 17, 19, 20, 22):
            Mx = L.least(lambda M: L.thrA1_holds(tau, M, al, pA)[0], 10 ** 6)
            h = L.thrA1_holds(tau, Mx, al, pA)
            # certificate threshold for this tau
            def certok(M):
                r = L.certU3(M, al, 24, prof)
                return r[0] + r[1] * L.DbarU(tau, M, al) + r[2] < 0.5
            Mc = L.least(certok, 5400000)
            line += ' %d:%.1f/%.1f(e%.3f)' % (tau, Mx / 1e6, Mc / 1e6, h[2])
        print(line)
