# Independent recomputation of PROOF.md section 11 (audit X6). Standard library only.
from fractions import Fraction as Fr
from decimal import Decimal as Dc, getcontext
import math
getcontext().prec = 80

def ceil_fr(x):  # ceiling of a Fraction
    return -((-x.numerator) // x.denominator)

# --- Theorem A exponents (PROOF 0.2) ---
def cdiv(p, q): return -((-p) // q)
def clog2(n):
    k = 0
    while (1 << k) < n: k += 1
    return k
E = {1: (0, 0, 0, 1)}
for d in range(2, 7):
    a, e, c, f = E[d-1]
    ed = 4*e + 2
    ad = 2*a + 6*e + 5 + clog2(d)
    fd = max(2*f + 4*e + 4, d*(4*e + 4) - ed, cdiv(d*(2*f + 2*e + 2), d - 1) - ed)
    cd = max(2*a + 6*e + 3*f + c + 11, d*(2*a + 6*e + 11) - ad, cdiv(d*(a + 3*e + c + 3*f + 6), d - 1) - ad)
    E[d] = (ad, ed, cd, fd)
print("d a e c f g 2a+c+4")
for d in range(1, 7):
    a, e, c, f = E[d]
    print(d, a, e, c, f, 2*e + f, 2*a + c + 4)

# --- thresholds x0(g) ---
def ln(x): return Dc(x).ln()
def phi(g, x): return Dc(x) - 3*Dc(g)*ln(Dc(x) + 4)
LN2 = Dc(2).ln(); LN10 = Dc(10).ln()
print("\nd g x0 (40 digits) rounded_up_0.01 phi(xbar)>0 phi(xbar-0.01)<0 x0>ln2^(2a+c+4) x0>40 xbar/ln2")
X0 = {}
for d in range(2, 7):
    a, e, c, f = E[d]; g = 2*e + f
    lo, hi = Dc(3*g - 4), Dc(10**7)
    assert phi(g, lo) < 0 and phi(g, hi) > 0
    for _ in range(300):
        mid = (lo + hi) / 2
        if phi(g, mid) >= 0: hi = mid
        else: lo = mid
    x0 = hi; X0[d] = x0
    xbar = (x0 * 100).to_integral_value(rounding="ROUND_CEILING") / 100
    print(d, g, f"{x0:.12f}", xbar, phi(g, xbar) > 0, phi(g, xbar - Dc("0.01")) < 0,
          x0 > (2*a + c + 4) * LN2, x0 > 40, f"{xbar/LN2:.4f}",
          "lower-0.01 bracket ok:", (xbar - Dc("0.01")) < x0 <= xbar)

# --- parameters (PROOF 0.3), exact rationals; lam passed as Fraction or Decimal-ish ---
def params(d, lam_times_K1_ceil, a1, k0, A):
    a, e, c, f = E[d]; g = 2*e + f
    A = Fr(A)
    m0 = ceil_fr(Fr(18, 10)*A + Fr(2*a1 + k0, 2*g)) + 4
    K1 = e*m0 + a1 + 1
    K2 = f*m0 + k0 + 1
    tau1 = Fr(2*a1 + k0 + 2, 3*g)
    Y = Fr(m0, 3) + Fr(12, 10)*A + 2 + tau1
    crho = 17*Y
    D = lam_times_K1_ceil(K1) + K2 + a1 + ceil_fr(Fr(22, 10)*A + Fr(m0, 3)) + 4
    return dict(m0=m0, K1=K1, K2=K2, tau1=tau1, Y=Y, crho=crho, D=D)

pp = lambda K1: K1  # prime power: lam = 1
print("\nprime-power tables A=1,a'=0,k0=1")
for d in (2, 3, 4):
    p = params(d, pp, 0, 1, 1)
    print(d, p["m0"], p["K1"], p["K2"], p["D"], p["K1"] + 2, p["crho"], float(p["crho"]), 10**6 * p["D"]**2)
print("crho d3 == 88.4+17/46:", params(3, pp, 0, 1, 1)["crho"] == Fr(884, 10) + Fr(17, 46))
print("crho d4 == 88.4+17/218:", params(4, pp, 0, 1, 1)["crho"] == Fr(884, 10) + Fr(17, 218))
print("crho d2 == 90.1:", params(2, pp, 0, 1, 1)["crho"] == Fr(901, 10))

# lam for 10^j = max(ln10^j/(j ln2), ln10^j/(j ln5)) = log2 10
L2_10 = LN10 / LN2
print("\nlog2(10) =", L2_10, " 61*log2 10 =", 61 * L2_10)
D10 = params(3, lambda K1: int((K1 * L2_10).to_integral_value(rounding="ROUND_CEILING")), 0, 1, 1)["D"]
print("D(1) d=3 at 10^j:", D10, " 10^6 D^2 =", 10**6 * D10**2)
print("D(1) d=3 general = 167 + ceil(61 lam):", params(3, lambda K1: 0, 0, 1, 1)["D"], "+ ceil(61 lam)")

# W_low at 2^1366 and 10^411
p3 = params(3, pp, 0, 1, 1)
crho = p3["crho"]
W2 = 2*228 + 63 * ceil_fr(crho * 1366)
crhoD = Dc(crho.numerator) / Dc(crho.denominator)
W10 = 2*370 + 63 * int((crhoD * 411 * L2_10).to_integral_value(rounding="ROUND_CEILING"))
print("W_low(1) at 2^1366:", W2, " at 10^411:", W10)
Lr = Dc("946.23") / LN2
print("formal W_low with L=946.23/ln2, D=228:", 2*228 + 63 * int((crhoD * Lr).to_integral_value(rounding="ROUND_CEILING")))
# least powers
t = Dc("946.23")
print("least powers: 1365 ln2 =", 1365*LN2, "<", t, "<=", 1366*LN2, ":", 1365*LN2 < t <= 1366*LN2)
print("              410 ln10 =", 410*LN10, "<", t, "<=", 411*LN10, ":", 410*LN10 < t <= 411*LN10)
print("2^1365 vs e^x0(3) (true x0):", 1365*LN2 < X0[3] <= 1366*LN2, " 10^410:", 410*LN10 < X0[3] <= 411*LN10)

# D(A) <= 67.6A + 190.1, d=3 prime power, A in [1,101] step 1/50 and finer near ceilings
worst = None
for k in range(0, 100*500 + 1):
    A = 1 + Fr(k, 500)
    D = params(3, pp, 0, 1, A)["D"]
    slack = Fr(676, 10)*A + Fr(1901, 10) - D
    if worst is None or slack < worst[0]: worst = (slack, A, D)
print("\nD(A)<=67.6A+190.1 on A=1..101 step 1/500: min slack", float(worst[0]), "at A", worst[1], "D", worst[2])
# also at m0 jump points just after ceilings: A where 1.8A+1/92 is just above integer
worst2 = None
for n in range(2, 200):
    A = (Fr(n) - Fr(1, 92)) / Fr(18, 10) + Fr(1, 10**12)
    if A < 1: continue
    D = params(3, pp, 0, 1, A)["D"]
    slack = Fr(676, 10)*A + Fr(1901, 10) - D
    if worst2 is None or slack < worst2[0]: worst2 = (slack, A, D)
print("at m0 jump points: min slack", float(worst2[0]), "at A", float(worst2[1]), "D", worst2[2])
print("25*228 =", 25*228)
