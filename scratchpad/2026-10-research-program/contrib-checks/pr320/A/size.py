#!/usr/bin/env python3
# Referee A, PR 320: size of the bound 4^i * C0 * b^(-gamma*i/2), C0 = 96 + 40pi + 72pi^2 + sqrt(16pi^2 + 1024pi + 837).
# Range of the statement: b >= 2, c, gamma > 0, 100 gamma < min(c, 1-4c), ceil(100/gamma) <= i <= d <= b/10.
# Work with base-10 logarithms at 60 digits (decimal); pi to 60 digits.
from decimal import Decimal as Dd, getcontext
getcontext().prec = 60
PI = Dd("3.14159265358979323846264338327950288419716939937510582097494")
C0 = 96 + 40 * PI + 72 * PI**2 + (16 * PI**2 + 1024 * PI + 837).sqrt()
def log10(x): return x.ln() / Dd(10).ln()
L4, L2, LC = log10(Dd(4)), log10(Dd(2)), log10(C0)
print("C0 =", +C0)
print("C0 parts: 96+40pi+72pi^2 =", +(96 + 40 * PI + 72 * PI**2), " sqrt(...) =", +(16 * PI**2 + 1024 * PI + 837).sqrt())
# gamma < 1/500 strictly: max of min(c,1-4c) is 1/5 at c = 1/5.
# log10(bound) = i*log10(4) + log10(C0) - (gamma*i/2)*log10(b)
def logbound(b_log10, gamma, i):
    return i * L4 + LC - gamma * i / 2 * b_log10
# smallest admissible point: b = 500010 requires i <= 50001, gamma >= 100/i
i0 = 50001; g0 = Dd(100) / i0; b0 = log10(Dd(500010))
print("check 100*g0 < 1/5:", 100 * g0 < Dd(1) / 5, " g0 =", +g0)
print("log10 bound at b=500010, i=50001, gamma=100/50001:", +logbound(b0, g0, i0))
# b = 10^9, best case for the bound at fixed b: it decreases in gamma; gamma -> 1/500, i = ceil(100/gamma) = 50000 or more
for e in [6, 9, 100, 300, 600, 602]:
    gl = Dd(1) / 500
    print("b=10^%d, gamma->1/500, i=50001: log10 bound ->" % e, +logbound(Dd(e), gl, 50001),
          "; per-unit-i slope log10 4 - gamma/2*log10 b =", +(L4 - gl / 2 * Dd(e)))
# threshold: 4 * b^(-gamma/2) < 1  <=>  log10 b > 2*log10(4)/gamma ; at gamma -> 1/500: log10 b > 1000*log10 4 = 2000*log10 2
thr = 2000 * L2
print("b^(gamma/2) > 4 for some admissible gamma  <=>  log10 b >", +thr, " (b > 2^2000)")
# For b <= 2^2000 every admissible point has b^(gamma/2) < 4, so bound > C0 * (4/b^(gamma/2))^i > C0 > 2 (and > 1).
# For b > 2^2000: bound < 2 at some admissible point iff one can take i large: need i*(gamma/2*log10 b - log10 4) > log10(C0/2).
for extra in [Dd("0.001"), Dd("0.01"), Dd("0.1"), Dd(1), Dd(10), Dd(100)]:
    lb = thr + extra
    gl = Dd(1) / 500    # supremum; any gamma below it gives a slightly worse slope
    slope = gl / 2 * lb - L4
    imin2 = (LC - L2) / slope
    imin1 = LC / slope
    print("log10 b = 2000 log10 2 + %s: slope %s; bound<2 needs i > %s ; bound<1 needs i > %s ; also need i <= b/10"
          % (extra, +slope, +imin2, +imin1))
# At the smallest admissible i for gamma just below 1/500 (i = 50001, gamma*i ~ 100): bound < 2 iff
# log10 b > (i*log10 4 + log10(C0/2)) / (gamma*i/2)
for (gi, i) in [(Dd(100), 50001), (Dd(100), 10**6)]:
    gamma = gi / i
    if 100 * gamma >= Dd(1) / 5: print("gamma*i=%s, i=%d: not admissible" % (gi, i)); continue
    need2 = (i * L4 + LC - L2) / (gamma * i / 2)
    need1 = (i * L4 + LC) / (gamma * i / 2)
    print("gamma*i=%s, i=%d (gamma=%s): bound<2 iff log10 b > %s ; bound<1 iff log10 b > %s" % (gi, i, +gamma, +need2, +need1))
# 322/1 comparison: 16^i b^(-gamma i/2) < 1 needs b^(gamma/2) > 16: log10 b > 4000 log10 2
print("16^i factor (division by p_i >= 4^-i): needs log10 b >", +(4000 * L2))
