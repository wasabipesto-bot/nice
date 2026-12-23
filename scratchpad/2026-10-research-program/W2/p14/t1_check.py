"""Checks for Theorem T1 and the conditional table (P14).
(a) a rational point (lam, q) with lam < 1/3, C(lam,q) < .85 and Z(lam,q) > .94924, in 60-digit decimal arithmetic;
(b) sup_{lam<lam_bar} Z at rate < .85 (and .867) for several window caps lam_bar (the conditional theorem T2)."""
from decimal import Decimal as Dm, getcontext
getcontext().prec = 60
def I(t): return t + (1-t)*(1-t).ln()
def KL(q, l): return (q*(q/l).ln() if q != 0 else Dm(0)) + (1-q)*((1-q)/(1-l)).ln()
def C(l, q): return Dm('.8') + Dm('.2')*(I(l) + (1-l)*KL(q, l))
def Z(l, q): return 1 - Dm('.2')*(1-l)*(-(1-q)).exp()
for l, q in ((Dm('0.3333'), Dm('0.0341')), (Dm('0.33333'), Dm('0.03408')), (Dm('0.3325'), Dm('0.0337'))):
    print(f"lam={l} q={q}: C={C(l,q):.15f}  Z={Z(l,q):.12f}")
import math
def If(t): return t + (1-t)*math.log(1-t)
def KLf(q, l): return (q*math.log(q/l) if q else 0.0) + (1-q)*math.log((1-q)/(1-l))
def Cf(l, q): return .8 + .2*(If(l) + (1-l)*KLf(q, l))
def Zf(l, q): return 1 - .2*(1-l)*math.exp(-(1-q))
def zb(l, r):
    if Cf(l, 0) <= r: return Zf(l, 0), 0.0
    if Cf(l, l) > r: return None
    lo, hi = 0.0, l
    for _ in range(100):
        m = (lo+hi)/2
        if Cf(l, m) <= r: hi = m
        else: lo = m
    return Zf(l, hi), hi
for r in (.85, .867):
    for cap in (1/3, .36, .40, .45, .50, .55, .60, .70, .99):
        best = max((zb(cap*i/4000, r) or (0, 0)) + (cap*i/4000,) for i in range(1, 4001))
        print(f"rate {r} lam_bar {cap:.4f}: Z* = {best[0]:.6f} at lam={best[2]:.4f}, q={best[1]:.4f}")
