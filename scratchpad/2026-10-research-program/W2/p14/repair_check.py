"""Author's checks of the referee's values (R1, R2, R8): 50-digit decimal, bisection in q, injective family."""
from decimal import Decimal as Dm, getcontext
getcontext().prec = 50
def I(t): return t + (1-t)*(1-t).ln()
def KL(q, l): return (q*(q/l).ln() if q != 0 else Dm(0)) + (1-q)*((1-q)/(1-l)).ln()
def C(l, q): return Dm('.8') + Dm('.2')*(I(l) + (1-l)*KL(q, l))
def Z(l, q): return 1 - Dm('.2')*(1-l)*(-(1-q)).exp()
def zq(l, r):
    if C(l, Dm(0)) <= r: return Z(l, Dm(0)), Dm(0)
    lo, hi = Dm(0), l
    for _ in range(170):
        m = (lo+hi)/2
        if C(l, m) <= r: hi = m
        else: lo = m
    return Z(l, hi), hi
third = Dm(1)/3
for r in (Dm('.85'), Dm('.867')):
    z, q = zq(third, r); print(f"rate {r}: lam=1/3 Z={z:.12f} q*={q:.12f}")
z, q = zq(Dm('0.33256'), Dm('.85')); print(f"companion constants lam=0.33256: Z={z:.10f} q*={q:.8f}")
z, q = zq(Dm('0.3'), Dm('.85')); print(f"lam=0.3: Z={z:.10f} q*={q:.8f} (lower end of R1 range)")
for lb in ('0.4', '0.5', '0.5418693'):
    z, q = zq(Dm(lb), Dm('.85')); print(f"lam={lb}: Z={z:.10f} q*={q:.8f}")
