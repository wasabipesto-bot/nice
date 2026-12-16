import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ledger_lib import *
N = 5000
Q1 = int(sys.argv[1]); kappa = int(sys.argv[2])
QR = [(q, q) for q in range(1, 10)] + [(10, 14), (15, 24), (25, Q1)]
worst = {}
for g in range(1, 11):
    us = [u for u in range(1, 13) if u % RAD[g] == 0]
    UR = [(u, u) for u in us] + [(13, kappa)]
    for (Qa, Qb) in QR:
        for (ulo, uhi) in UR:
            if 2 * Qa + ulo < 11 and Qa == Qb and ulo == uhi: continue      # allowed by (S)
            if 2 * Qb + uhi < 11: continue
            best = None
            for rho in (0.0005, 0.002):
                for c1 in (0.26, 0.3, 0.34):
                    for c2 in (0.03, 0.08):
                        def f(m):
                            S = slack(m, Qa, ulo, uhi, rho)
                            if S <= 0: return False
                            r = pass2(g, m, Qa, Qb, ulo, uhi, c1 * S, c1 * S, c2 * S, rho, N)
                            return r[0] > r[1]
                        mm = min_m(f, 1e8, 1e32)
                        if mm and (best is None or mm < best[0]): best = (mm, rho, c1, c2)
            worst[(g, Qa, Qb, ulo, uhi)] = best
            if best is None or best[0] > 3e15:
                print(g, (Qa, Qb), (ulo, uhi), best, flush=True)
print('done')
