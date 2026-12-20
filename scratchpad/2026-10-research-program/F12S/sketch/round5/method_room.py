#!/usr/bin/env python3
"""Round 5, Part 1: the two margins of the finite small-square proof and the room of the method.
Exact rational arithmetic (fractions, integer square roots with outward rounding).  Run on eventeo.

Skeleton (contrib/lumen/finite-square/PROOF.md), with its constants as parameters:
  m >= M, label step d with 1 <= |d| <= dmax, t0 = m*||x^3/m|| >= tau, L = floor(m/ell) - 2, T = floor(m/20) - 3,
  ell = max(40, 4*dmax)   (4L <= E - 4 for the address window, 2L|d| <= m/2 for the fixed floor)
  lower side (frequencies divisible by m):  (L/m) * (1 - h/T) * (||h beta|| - 1/m),  h <= (2/5) m / tau + 1
  upper side (the others):  max( sqrt(m)/T , j0/sqrt(m) + 1/(4 sqrt(T)) ) + ctr / ((j0 - 1) sqrt(m)),
        ctr = m/L + 2 dmax  (translation loss per step, 61 in the proof), j0 = first square root kept (18)
"""
from fractions import Fraction as F
from math import isqrt

def sqrt_up(x, scale=10**12):      # upper bound of sqrt(x), x a Fraction
    n = isqrt((x.numerator*scale*scale)//x.denominator) + 1
    return F(n, scale)
def sqrt_dn(x, scale=10**12):
    return F(isqrt((x.numerator*scale*scale)//x.denominator), scale)

def sides(M, dmax, tau, j0):
    ell = max(40, 4*dmax)
    Lm = F(1, ell) - F(3, M)                 # L/m >= 1/ell - 3/m
    Tm = F(1, 20) - F(4, M)                  # T/m >= 1/20 - 4/m
    if Lm <= 0: return None
    # lower: three cases of delta = ||beta||
    hT = (F(2, 5*tau) + F(1, M)) / Tm        # h/T for h = ceil((2/5)/delta) <= (2/5)m/tau + 1
    if hT >= 1: return None
    c3 = (1 - hT) * (F(2, 5) - F(1, M))      # needs delta < 1/5 so that h*delta <= 3/5
    c1 = (1 - F(1, M)/Tm) * (F(3, 10) - F(1, M))
    c2 = (1 - F(2, M)/Tm) * (F(2, 5) - F(1, M))
    lower = min(c1, c2, c3) * Lm
    # upper
    ctr = 1/Lm + 2*dmax                       # m/L + 2|d|
    sM_dn = sqrt_dn(F(M)); sM_up = sqrt_up(F(M))
    T_M = Tm * M
    big = sM_up / T_M                         # sqrt(m)/T at m = M (decreasing in m)
    small = F(j0) / sM_dn + 1 / (4 * sqrt_dn(T_M))
    upper = max(big, small) + ctr / ((j0 - 1) * sM_dn)
    return lower, upper

print("1. The proof as written: M = 16,000,000, |d| <= 10, t0 >= 20, j0 = 18")
up = F(5001, 10**6) + F(61, 17*4000)
print("   upper side as proved (Cost.off_row): 5001/10^6 + 61/(17*4000) =", up, "=", float(up))
print("   59/10000 - upper =", F(59, 10000) - up, "=", float(F(59, 10000) - up))
worst = None
for m in range(16000000, 16000200):
    L = m//40 - 2
    lo = F(239, 1000) * F(L, m)
    if worst is None or lo < worst[0]: worst = (lo, m)
print("   lower side as proved (Pairing.gap): 239/1000 * L/m, least over 16,000,000 <= m < 16,000,200 at m =",
      worst[1], ":", worst[0], "=", float(worst[0]))
print("   lower - 59/10000 =", worst[0] - F(59, 10000), "=", float(worst[0] - F(59, 10000)))
lo, upp = sides(16000000, 10, 20, 18)
print("   this script's parametric sides at the same point: lower >=", float(lo), " upper <=", float(upp),
      " closes:", upp < lo)
assert up < F(59, 10000) < worst[0]

print("\n2. Least threshold M (to 3 digits) at which the same skeleton closes, by (dmax, tau), best j0 in 4..400")
def closes(M, dmax, tau):
    for j0 in range(4, 401):
        s = sides(M, dmax, tau, j0)
        if s and s[1] < s[0]: return j0
    return None
def least_M(dmax, tau):
    lo, hi = 10**3, 10**40
    if not closes(hi, dmax, tau): return None
    while hi - lo > max(1, lo // 1000):
        mid = (lo + hi) // 2
        if closes(mid, dmax, tau): hi = mid
        else: lo = mid
    return hi
print("   dmax \\ tau " + "".join("%12d" % t for t in (9, 12, 16, 20, 21, 40, 100, 1000)))
for dmax in (1, 5, 10, 20, 50, 100, 300, 1000):
    row = []
    for tau in (9, 12, 16, 20, 21, 40, 100, 1000):
        Mx = least_M(dmax, tau)
        row.append("%12s" % ("-" if Mx is None else "%.3g" % Mx))
    print("   %10d " % dmax + "".join(row))

print("\n3. At the thresholds of the remaining fields: largest dmax for which the skeleton closes at tau = 20, and least tau at dmax = 10")
for M, name in ((16*10**6, "16,000,000"), (10**9, "10^9"), (9*10**12, "9*10^12"), (10**16, "10^16"), (9*2**58, "9*2^58")):
    best = 0
    for dmax in list(range(1, 200)) + list(range(200, 20001, 50)):
        if closes(M, dmax, 20): best = dmax
    tmin = None
    for tau in range(9, 2000):
        if closes(M, 10, tau): tmin = tau; break
    print("   M = %-12s largest dmax at tau = 20: %6d    least tau at dmax = 10: %s" % (name, best, tmin))
