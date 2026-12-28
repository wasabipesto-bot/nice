# R3 constants for markers (5): exact fractions; logs to 40 digits with decimal (rigorous enough: a margin check)
from fractions import Fraction as Fr
from decimal import Decimal as D, getcontext
getcontext().prec = 50

x = Fr(100, 512)
print("G ratio bound per factor p/(.01p) =", Fr(1, 1) / Fr(1, 100))
print("2*sum_{k>=1} (100/512)^k =", 2 * x / (1 - x), "=", float(2 * x / (1 - x)))
print("density lower bound 1 - that =", 1 - 2 * x / (1 - x))
print("O's analogue 2*sum (3/16)^k =", 2 * Fr(3, 16) / (1 - Fr(3, 16)))
print("largest admissible base B with 2*sum(100/B)^k<1: need 100/B < 1/3, i.e. B > 300")
print("cost per depth 4*512^2 =", 4 * 512**2, "= 2^", (4 * 512**2).bit_length() - 1)
# 2^(20 i) p^(-i/4000) <= p^(-i/10000)  iff  p^(1/4000-1/10000) >= 2^20
e = Fr(1, 4000) - Fr(1, 10000)
print("exponent gap 1/4000-1/10000 =", e, "; need log2 p >=", Fr(20) / e)
# with that p, p^(1/10000) >= 2^(20*(20000/3)/10000)
print("then log2 p^(1/10000) >=", Fr(20) / e / 10000, "-> geometric tail factor 1/(1-p^(-1/10000)) <= ",
      float(1 / (1 - D(2) ** (-D(40) / D(3)))))
# per-letter log average
ln = lambda v: D(v).ln()
c = ln("0.21") - D(20) / D(21)
print("ln .21 =", ln("0.21"))
print("(1/.21) int_0^.21 ln max(t,.01) dt = ln .21 - 20/21 =", c)
# check the integral: .01 ln .01 + [t ln t - t]_{.01}^{.21}
I = D("0.01") * ln("0.01") + (D("0.21") * ln("0.21") - D("0.21")) - (D("0.01") * ln("0.01") - D("0.01"))
print("integral =", I, " /.21 =", I / D("0.21"))
print("target ln .21 - .94 =", ln("0.21") - D("0.94"), " margin =", ln("0.21") - D("0.94") - c)
# exact discrete bound: sum_{t=1}^{M} g(t/p) <= p*int_0^{.21} g + |ln .01|, average <= c + |ln .01|/M
marg = ln("0.21") - D("0.94") - c
Mmin = (-ln("0.01")) / marg
print("|ln .01| =", -ln("0.01"), "; per-letter bound <= ln.21-.94 once floor(.21p) >=", Mmin)
# direct discrete check for some p: average over t=1..floor(.21p) of ln max(t/p,.01)
import math
for p in (2003, 10007, 100003):
    M = (21 * p) // 100
    s = math.fsum(math.log(max(t / p, 0.01)) for t in range(1, M + 1)) / M
    print("p =", p, "M =", M, "average =", s, "bound c+|ln .01|/M =", float(c) + 4.60517 / M,
          "<= ln.21-.94?", s <= float(ln("0.21") - D("0.94")))
# monotonicity of averages in m (increasing g) checked at p = 2003
p = 2003; M = (21 * p) // 100; run = 0.0; prev = -1e9; ok = True
for m in range(1, M + 1):
    run += math.log(max(m / p, 0.01)); a = run / m
    if a < prev - 1e-12: ok = False
    prev = a
print("averages nondecreasing in m up to floor(.21p) at p=2003:", ok)
# P§2.1 at A = 9
A = 9; k0 = A + 1; t0 = (A + 1) * k0 + A + 2; n = (A + 1) * t0 + A + 10; h = n + 1
print("A=9: k0,t0,n,h =", k0, t0, n, h, "; d0 threshold 1000(A+1)(h+1) =", 1000 * (A + 1) * (h + 1),
      "; block floor(i/(100(A+1))) = floor(i/", 100 * (A + 1), "); error exponent 1/", 400 * (A + 1))
# l = 1 needs m0 - 1 >= i/2000: floor(i/1000) - 1 >= i/2000
bad = [i for i in range(1, 4000) if not ((i // 1000) - 1 >= Fr(i, 2000))]
print("i < 4000 failing floor(i/1000)-1 >= i/2000: largest", max(bad), "; for i >= 4000 it holds since floor(i/1000)-1 > i/1000-2 >= i/2000")
