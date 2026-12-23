"""Constants of Theorem B (W2/p12/P12 report): g = max_a 0.4 H(a) + f(0.8 a), H(0.8), in 50-digit decimal."""
from decimal import Decimal as Dm, getcontext
getcontext().prec = 60
def ln(x): return x.ln()
def H(a): return -a*ln(a)-(1-a)*ln(1-a)
def f(t): return (1-t)*ln(1-t)+t
def phi(a): return Dm('0.4')*H(a)+f(Dm('0.8')*a)
def dphi(a): return Dm('0.4')*ln((1-a)/a) - Dm('0.8')*ln(1-Dm('0.8')*a)
lo, hi = Dm('0.5'), Dm('0.999')
assert dphi(lo) > 0 and dphi(hi) < 0
for _ in range(200):
    m = (lo+hi)/2
    if dphi(m) > 0: lo = m
    else: hi = m
print('alpha* =', lo); print('g =', phi(lo)); print('H(0.8) =', H(Dm('0.8'))); print('g + H(0.8)/2 =', phi(lo)+H(Dm('0.8'))/2)
print('ln 4 =', ln(Dm(4)))
