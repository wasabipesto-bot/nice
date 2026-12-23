"""Companion's construction (injective ends): best coverage Z at rate < r as a function of the window cap lam_max.
C(lam,q) = .8 + .2[I(lam) + (1-lam)KL(q||lam)], Z = 1 - .2(1-lam)exp(-(1-q)); Z decreases in q, so q = smallest
feasible value in [0, lam].  Closed forms; runs in well under a second."""
import math
def I(t): return t + (1-t)*math.log(1-t)
def KL(q, l): return (0.0 if q == 0 else q*math.log(q/l)) + (1-q)*math.log((1-q)/(1-l))
def C(l, q): return .8 + .2*(I(l) + (1-l)*KL(q, l))
def Z(l, q): return 1 - .2*(1-l)*math.exp(-(1-q))
def qmin(l, r):
    if C(l, 0.0) <= r: return 0.0
    if C(l, l) > r: return None
    lo, hi = 0.0, l
    for _ in range(200):
        m = (lo+hi)/2
        if C(l, m) <= r: hi = m
        else: lo = m
    return hi
def Zbest_at(l, r):
    q = qmin(l, r); return None if q is None else (Z(l, q), q)
for r in (.85, .867):
    print(f"rate {r}:")
    for l in (.332, .3326, 1/3 - 1e-3, 1/3 - 1e-4, 1/3 - 1e-6, 1/3):
        zb, q = Zbest_at(l, r); print(f"  lam={l:.7f}: q*={q:.6f}  Z={zb:.8f}  C={C(l,q):.10f}")
    # unconstrained optimum over lam
    best = max(((Zbest_at(i/20000, r) or (0, 0))[0], i/20000) for i in range(1, 19999))
    print(f"  best over all lam<1: Z={best[0]:.6f} at lam={best[1]:.4f}")
    # Z at the cap as function of cap: is it increasing up to 1/3?
    print("  Z at lam = .30,.31,.32,.33:", [round(Zbest_at(l, r)[0], 6) for l in (.30, .31, .32, .33)])
