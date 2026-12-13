"""Independent recomputation of B_P, kappa, nu, Lambda*, G1 constants (high precision via decimal + own sin)."""
import sys
sys.dont_write_bytecode = True
from decimal import Decimal as D, getcontext
getcontext().prec = 50
PI = D('3.14159265358979323846264338327950288419716939937510')

def dsin(x):
    # reduce to [-pi, pi]
    x = x % (2 * PI)
    if x > PI: x -= 2 * PI
    s = t = x; n = 1
    while True:
        t = -t * x * x / ((2 * n) * (2 * n + 1)); n += 1
        if abs(t) < D(10) ** -45: break
        s += t
    return s

def t_(m): return (D(m) / 10 - 6) / 2
def kappa(m, T=None):
    b = D(m + 1); T = t_(m) if T is None else D(T)
    return (1 - (D(m).sqrt() / T) * (4 * b / T - 1) - 3 * PI * PI / (2 * b ** 3)) / (1 + 2 / b)
def DT(T, z):
    T = D(T); z = D(z)
    v = dsin(PI * T * z) / (T * dsin(PI * z)); return v * v
def Lstar(m):
    return (D(m - 392) ** (D(1) / 3) if False else (D(m - 392)).ln().__truediv__(3).exp()) * t_(m) / D(m)
def nu(L, b):
    s2 = D(2).sqrt(); b = D(b)
    return (s2 / 2 + (1 + s2 / 4) / (2 * L) + PI * (2 + s2) / b) ** 2
def conds(m):
    k = kappa(m); t = t_(m)
    return k > D('0.25'), DT(t, D(8) / m) < k, nu(Lstar(m), m + 1) < k, k, DT(t, D(8) / m), Lstar(m), nu(Lstar(m), m + 1)

def allok(m):
    a, b_, c, *_ = conds(m); return a and b_ and c

lo, hi = 10 ** 6, 10 ** 9
assert not allok(lo) and allok(hi)
while hi - lo > 1:
    mid = (lo + hi) // 2
    if allok(mid): hi = mid
    else: lo = mid
print('B_P recomputed =', hi)
for m in (hi - 1, hi, 14287922):
    c = conds(m)
    print(m, c[:3], 'kappa=%.12f D=%.12f L*=%.8f nu=%.12f' % tuple(float(v) for v in c[3:]),
          'nu-kappa=%.3e' % float(c[6] - c[3]))
# which condition binds just below?
for m in (14287921, 14287900, 14000000):
    print(m, conds(m)[:3])
# G1 at 6,880,923
m = 6880923; t = t_(m); k = kappa(m)
print('G1: m=%d kappa=%.6f D_t(11/m)=%.6f D_t(10/m)=%.6f' % (m, float(k), float(DT(t, D(11) / m)), float(DT(t, D(10) / m))))
print('G1 at m-1 (should fail somewhere?):', float(kappa(m - 1)), float(DT(t_(m - 1), D(11) / (m - 1))))
# find least m where kappa>1/4 and D_t(11/m)<kappa
def g1(m): k = kappa(m); return k > D('0.25') and DT(t_(m), D(11) / m) < k
lo, hi = 10 ** 6, 10 ** 8
while hi - lo > 1:
    mid = (lo + hi) // 2
    if g1(mid): hi = mid
    else: lo = mid
print('least m with G1 conditions:', hi)
# monotonicity on a grid [6.8e6, 1e11] for kappa, D_t(8/m), D_t(11/m), nu(L*)
import math
prev = None; bad = 0
ms = sorted(set([int(6.8e6 * (1.0005 ** i)) for i in range(0, 20000) if 6.8e6 * (1.0005 ** i) < 1e11]))
for m in ms:
    c = conds(m); d11 = DT(t_(m), D(11) / m)
    cur = (c[3], c[4], c[6], d11)
    if prev is not None:
        if not (cur[0] > prev[0] and cur[1] < prev[1] and cur[2] < prev[2] and cur[3] < prev[3]): bad += 1
    prev = cur
print('grid points', len(ms), 'monotonicity violations', bad, 'last m', ms[-1], 'conds', conds(ms[-1])[:3])
