"""T9: every a with K(a) >= theta*L at the given bases; smallest (q, tau) with q*a^3 = tau (mod m), q <= 6, |tau| <= 60."""
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import K
theta = float(sys.argv[1]); lo, hi = int(sys.argv[2]), int(sys.argv[3])
def sg(x, m):
    x %= m; return x if x <= m // 2 else x - m
nb = ns = none = 0
for b in range(lo, hi):
    if b % 5 == 1: continue
    m = b - 1; L = -(-b // 5); nb += 1
    for a in range(1, b):
        u = K(b, a, L)
        if u < theta * L: continue
        ns += 1; best = None
        for q in range(1, 7):
            t = sg(q * pow(a, 3, m), m)
            if abs(t) <= 60: best = (q, t); break
        if best is None: none += 1
        print(f"b={b} a={a} K/L={u/L:.3f} q,tau={best if best else 'NONE'} a^2={sg(a*a,m)}", flush=True)
print(f"bases {nb} slow {ns} unexplained {none}")
