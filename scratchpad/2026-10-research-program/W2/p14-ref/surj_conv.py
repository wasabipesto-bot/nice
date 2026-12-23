# Referee: does the exact finite-L occupancy rate approach R(l,e) as L grows (fixed l=1/3, e=4/15)?
import math, sys
sys.path.insert(0, ".")
from math import comb, log
def H(e): return -e*log(e) - (1-e)*log(1-e)
def zsol(r):
    lo, hi = 1e-15, 1.0
    g = lambda z: z/(-math.expm1(-z))
    while g(hi) < r: hi *= 2
    for _ in range(200):
        m = (lo+hi)/2
        if g(m) < r: lo = m
        else: hi = m
    return (lo+hi)/2
def R(l, e):
    z = zsol(l/e)
    return -H(e) - (l*log(l) - l + e*log(math.expm1(z)) - l*log(z))
def biglog(x):
    s = x.bit_length() - 60
    return math.log(x >> s) + s*math.log(2) if s > 0 else math.log(x)
for L in (150, 300, 600, 1200, 2400):
    m, k = L//3, (4*L)//15
    surj = sum((-1)**j * comb(k, j) * (k-j)**m for j in range(k+1))
    exact = -(biglog(comb(L, k)) + biglog(surj) - m*math.log(L))/L
    r = R(m/L, k/L)
    print(f"L={L}: exact={exact:.6f} R={r:.6f} diff={exact-r:.6f} diff*L/lnL={(exact-r)*L/math.log(L):.4f}")
