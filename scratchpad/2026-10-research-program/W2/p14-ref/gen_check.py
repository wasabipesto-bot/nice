# Referee check of the general-ends columns and of the occupancy rate R(l,e) in W2/P14-COVERAGE.md §4.
# R(l,e) = -H(e) - [l ln l - l + e ln(e^z - 1) - l ln z],  z e^z/(e^z-1) = l/e   (rate per L of
#   Pr(l L uniform draws from L labels have image exactly some set of size eL))
# C = 0.8 + 0.2[R(l,e) + (1-l) KL(q||e)],  Z = 1 - 0.2(1-e) exp(-(1-q)(1-l)/(1-e))
import math
from math import comb, lgamma, log

def H(e): return -e*log(e) - (1-e)*log(1-e)

def zsol(r):  # solve z e^z/(e^z-1) = r > 1
    lo, hi = 1e-15, 1.0
    g = lambda z: z/(-math.expm1(-z))
    while g(hi) < r: hi *= 2
    for _ in range(200):
        m = (lo+hi)/2
        if g(m) < r: lo = m
        else: hi = m
    return (lo+hi)/2

def R(l, e):
    if abs(l-e) < 1e-15: return l + (1-l)*log(1-l)
    z = zsol(l/e)
    return -H(e) - (l*log(l) - l + e*log(math.expm1(z)) - l*log(z))

def KL(q, e):
    return (0 if q == 0 else q*log(q/e)) + (1-q)*log((1-q)/(1-e))

def Zg(l, e, q): return 1 - 0.2*(1-e)*math.exp(-(1-q)*(1-l)/(1-e)) if e < 1 else 1.0

def best_le(l, e, rate):
    base = 0.8 + 0.2*R(l, e)
    if base > rate + 1e-15: return None
    if l >= 1 - 1e-12: return Zg(l, e, 0.0) if l < 1 else 1 - 0.2*(1-e)
    if 0.8 + 0.2*(R(l,e) + (1-l)*KL(0.0, e)) <= rate: return Zg(l, e, 0.0)
    lo, hi = 0.0, e
    for _ in range(100):
        m = (lo+hi)/2
        if 0.8 + 0.2*(R(l,e) + (1-l)*KL(m, e)) <= rate: hi = m
        else: lo = m
    return Zg(l, e, hi)

def best_l(l, rate):
    # maximise over e in (0, l] by grid + golden refinement
    bestz, beste = -1, None
    n = 400
    for i in range(1, n+1):
        e = l*i/n
        if e >= 1: e = 1 - 1e-9
        z = best_le(l, e, rate)
        if z is not None and z > bestz: bestz, beste = z, e
    a, b = max(1e-9, beste - l/n), min(l, beste + l/n)
    gr = (5**0.5 - 1)/2
    f = lambda e: (best_le(l, e, rate) or -1)
    for _ in range(80):
        c = b - gr*(b-a); d = a + gr*(b-a)
        if f(c) > f(d): b = d
        else: a = c
    e = (a+b)/2
    return max(bestz, f(e)), e

# 1) occupancy rate vs exact count (inclusion-exclusion, big integers)
print("== R(l,e) vs exact -ln[binom(L,k) Surj(m,k)/L^m]/L")
for L, m, k in [(300, 100, 80), (600, 300, 200), (600, 600, 400), (900, 300, 290)]:
    surj = sum((-1)**j * comb(k, j) * (k-j)**m for j in range(k+1))
    exact = -(math.log(comb(L, k)) + math.log(surj) - m*math.log(L))/L
    print(f"  L={L} m={m} k={k}: exact={exact:.6f}  R={R(m/L, k/L):.6f}")
print("  e=l reduces to I(l):", R(0.3, 0.3), 0.3 + 0.7*math.log(0.7))

# 2) general-ends table rows; injective entries for comparison use e=l
for rate in (0.85, 0.867):
    for lbar in (1/3, 0.4, 0.5):
        z, e = best_l(lbar, rate)
        print(f"rate {rate} lbar={lbar:.4f}: general Z*={z:.6f} (e={e:.5f}, at l=lbar)")
# l -> 1: model; check monotone in l for a few points near 1
for rate in (0.85, 0.867):
    for l in (0.9, 0.99, 0.999):
        z, e = best_l(l, rate)
        print(f"rate {rate} l={l}: general Z={z:.6f} e={e:.5f}")
    # model: l = 1, Z = 1-0.2(1-e), R(1,e) <= (rate-0.8)/0.2
    lo, hi = 0.3, 0.999999
    for _ in range(200):
        m = (lo+hi)/2
        if 0.8 + 0.2*R(1.0, m) <= rate: lo = m
        else: hi = m
    print(f"rate {rate} model (l=1): e={lo:.6f}  Z={1-0.2*(1-lo):.6f}")
