"""T7: every c with J(c) >= theta*L at the given bases; report the smallest (q, tau) with q*c^3 = tau (mod m),
q <= 6, |tau| <= 60, else 'NONE'."""
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import J
theta = float(sys.argv[1]); lo, hi = int(sys.argv[2]), int(sys.argv[3])
def sg(x, m):
    x %= m; return x if x <= m // 2 else x - m
nb = 0; ns = 0; none = 0
for b in range(lo, hi):
    if b % 5 == 1: continue
    m = b - 1; L = -(-b // 5); nb += 1
    for c in range(1, b):
        v = J(b, c, L)
        if v < theta * L: continue
        ns += 1
        best = None
        for q in range(1, 7):
            t = sg(q * pow(c, 3, m), m)
            if abs(t) <= 60: best = (q, t); break
        if best is None: none += 1
        print(f"b={b} m%24={m%24} c={c} J/L={v/L:.3f} q,tau={best if best else 'NONE'} c^2={sg(c*c,m)}", flush=True)
print(f"bases {nb} slow {ns} unexplained {none}")
