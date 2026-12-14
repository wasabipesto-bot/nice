# Referee B: independent recomputation of Theorem B's bound (PROOF-v1 §7) from the text.
from math import pi, sin, sqrt
import sys
sys.path.insert(0, '.')
from myclass import F, sinc2, kap, wbar, least

AL = 0.07
N = [2085, 1619, 1405, 994, 510, 290, 230, 174, 143, 121, 102, 91, 79, 72, 64, 59, 54, 50, 46, 43, 40, 38, 36, 34]
R0 = 24
ETA = 3e-5

def sinc(u):
    return 1.0 if u == 0 else sin(pi * u) / (pi * u)

def h(w):
    w = abs(w)
    if abs(w - 1) < 1e-12: return 0.5
    return abs(sinc(w) / (1 - w * w))

def h2(w):
    w = abs(w)
    if abs(w - 1) < 1e-9: return 2/3      # limit sinc(w)/((1-w^2)(1-w^2/4)) at 1: (1/2)/(3/4)
    if abs(w - 2) < 1e-9: return 1/6      # limit at 2: sinc'(2)... computed below numerically instead
    return abs(sinc(w) / ((1 - w * w) * (1 - w * w / 4)))

def h2safe(w):
    w = abs(w)
    if abs(w - 1) < 1e-9 or abs(w - 2) < 1e-9:
        return max(h2(w + 1e-6), h2(w - 1e-6))
    return h2(w)

def env(u):
    return 8.005 / (pi * u * (u * u - 4.000001))

from functools import lru_cache
@lru_cache(None)
def tail_j(j, rmax=200000):
    s = 0.0
    for r in range(R0 + 1, rmax):
        s += env(r - j / 3) + env(r + j / 3 - 1e-6)
    # integral tail beyond rmax ~ 2*8.005/(pi*2*rmax^2)
    s += 2 * 8.005 / (pi * 2 * rmax ** 2)
    return s + 1e-8

@lru_cache(None)
def tail2(rmax=100000):
    s = 0.0
    for r in range(R0 + 1, rmax):
        s += 2 * 128.01 / (pi * (r - 4.000001) ** 5)
    return s + 1e-8

def pieces(M0):
    m0 = 3 * M0; b0 = m0 + 1
    t0 = (AL * m0 - 6) / 2
    mu0 = 1 / (AL - 6 / m0)
    def mn(r): return min(1.0, mu0 / N[abs(r) - 1])
    def body(j):
        return sum((h((r - j / 3) / 2) + ETA) * mn(r) for r in range(-R0, R0 + 1) if r != 0)
    err0 = body(0) + tail_j(0)
    err2 = sum((h2(r / 2) + ETA) * mn(r) for r in range(-R0, R0 + 1) if r != 0) + tail2()
    errj = {j: (h(j / 6) + ETA) / (t0 * sin(pi / 3)) + body(j) + tail_j(j) for j in (1, 2, 4, 5)}
    err3p = body(3) + tail_j(3)
    Xi = (1 + err2) / ((1 - err0) ** 2 * sqrt(1 - 1 / m0 ** 2))
    res = sum(wbar(j, b0) * 3 ** -0.5 * (1 + 18 / t0 ** 2) * (errj[j] / (1 - err0)) ** 2 for j in (1, 2, 4, 5))
    P3 = (h(0.5) + ETA + err3p) / (1 - err0)
    c3 = wbar(3, b0) * min(1.0, P3 ** 2)
    nonres = (sqrt(m0) / t0) * (3 * b0 * Xi / t0 - 0.5) + 3 * pi ** 2 / (4 * b0 ** 3)
    return dict(err0=err0, err2=err2, errj=errj, err3p=err3p, Xi=Xi, res=res, P3=P3, c3=c3, nonres=nonres)

def Dbar(tau, M0):
    m0 = 3 * M0
    tau = abs(tau)
    a = min(1.0, (sinc2(AL * tau / 2) + 3 * pi * tau / m0) * kap(tau / m0))
    return min(a, 1 / ((AL - 6 / m0) * tau) ** 2)

def bound(tau, M0):
    p = pieces(M0)
    return p['res'] + p['c3'] * Dbar(tau, M0) + p['nonres']

if __name__ == "__main__":
    for M0 in (5333334, 10 ** 7, 2 * 10 ** 7, 4 * 10 ** 7):
        p = pieces(M0)
        print(M0, {k: (round(v, 6) if isinstance(v, float) else {kk: round(vv, 6) for kk, vv in v.items()}) for k, v in p.items()})
    # thresholds
    for tau in (11, 13, 14, 16, 17, 19, 20, 22, 23, 25, 26, 41, 1, 10):
        th = least(lambda M: bound(tau, M) < 0.5, 5333334, 10 ** 10)
        print("tau", tau, "cert threshold", th, "bound at th %.12f" % bound(tau, th), "Dbar %.5f" % Dbar(tau, th))
    worst = max(range(23, 401), key=lambda t: Dbar(t, 10819336))
    print("worst Dbar over 23..400 at M_B:", worst, Dbar(worst, 10819336))
