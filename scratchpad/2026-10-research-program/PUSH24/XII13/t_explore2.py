import sys, os
sys.dont_write_bytecode = True; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib13 as L
for al in (0.07, 0.085, 0.10, 0.13):
    print('alpha', al)
    for (q0, t) in [(1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(2,1),(2,3),(2,5),(3,1),(3,2),(3,4),(3,5),(4,1),(4,3),(5,1),(5,2)]:
        best = None
        for R in (10, 15, 20, 30, 40, 60, 100, 200):
            for N in (8, 12, 15, 20, 30, 40, 60, 80, 120):
                Mx = L.MA3(q0, t, R, N, al)
                if Mx and (best is None or Mx < best[0]): best = (Mx, R, N)
        if best:
            h = L.thrA3_holds(q0, t, best[0], best[1], best[2], al)
            print('  (%d;%d): M_A = %12d  (R,N)=(%d,%d)  ell=%.4f epsS=%.4f MI=%d' % (q0, t, best[0], best[1], best[2], h[3], h[2], L.MI3(q0, t, best[1], best[2])))
        else: print('  (%d;%d): none' % (q0, t))
