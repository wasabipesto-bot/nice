from decimal import Decimal as Dm, getcontext
from fractions import Fraction as F
import math
getcontext().prec = 60

# Theorem A recursion (needed for a,c,e,f)
def params(dmax):
    t = {1: (0, 0, 0, 1)}
    for d in range(2, dmax + 1):
        a, e, c, f = t[d - 1]
        ed = 4 * e + 2
        ad = 2 * a + 6 * e + 5 + (d - 1).bit_length()
        fd = max(2 * f + 4 * e + 4, d * (4 * e + 4) - ed, -(-d * (2 * f + 2 * e + 2) // (d - 1)) - ed)
        cd = max(2 * a + 6 * e + 3 * f + c + 11, d * (2 * a + 6 * e + 11) - ad, -(-d * (a + 3 * e + c + 3 * f + 6) // (d - 1)) - ad)
        t[d] = (ad, ed, cd, fd)
    return t

T = params(6)
print("table", T)

def phi(g, x):
    return x - 3 * g * (x + 4).ln()

def x0(g):
    lo, hi = Dm(3 * g - 4), Dm(10) ** 7
    for _ in range(300):
        mid = (lo + hi) / 2
        if phi(g, mid) < 0:
            lo = mid
        else:
            hi = mid
    return lo

ln2 = Dm(2).ln()
for d in range(2, 7):
    a, e, c, f = T[d]
    g = 2 * e + f
    x = x0(g)
    xr = (x * 100).to_integral_value(rounding="ROUND_CEILING") / 100
    print(d, g, str(x)[:14], "rounded", xr, "phi(xr)>0", phi(g, xr) > 0, "phi(xr-.01)<0", phi(g, xr - Dm("0.01")) < 0,
          "log2", str(xr / ln2)[:12], "2a+c+4", 2 * a + c + 4, "x0>(2a+c+4)ln2", x > (2 * a + c + 4) * ln2)

# parameters
def par(d, A, ap, k0, lamb):
    a, e, c, f = T[d]
    g = 2 * e + f
    m0 = math.ceil(F(18, 10) * A + F(2 * ap + k0, 2 * g)) + 4
    K1 = e * m0 + ap + 1
    K2 = f * m0 + k0 + 1
    tau1 = F(2 * ap + k0 + 2, 3 * g)
    Y = F(m0, 3) + F(12, 10) * A + 2 + tau1
    c1 = 17 * Y
    D = math.ceil(lamb * K1) + K2 + ap + math.ceil(F(22, 10) * A + F(m0, 3)) + 4
    return dict(m0=m0, K1=K1, K2=K2, tau1=tau1, Y=Y, c1=c1, D=D, g=g)

for d in (2, 3, 4):
    p = par(d, 1, 0, 1, 1)
    print(d, p["m0"], p["K1"], p["K2"], p["D"], float(p["c1"]), p["c1"], 10**6 * p["D"] ** 2)
# d=3 composite
p = par(3, 1, 0, 1, 1)
print("61*log2(10)", 61 * math.log2(10), "D10", 167 + math.ceil(61 * math.log2(10)))
c1 = p["c1"]
for name, L, D in (("2^1366", F(1366), 228), ("10^411", None, 370)):
    if L is None:
        Lf = Dm(411) * Dm(10).ln() / ln2
        prod = Dm(c1.numerator) / Dm(c1.denominator) * Lf
    else:
        prod = Dm(c1.numerator) / Dm(c1.denominator) * Dm(1366)
    W = 2 * D + 63 * int(prod.to_integral_value(rounding="ROUND_CEILING"))
    print(name, "c1L", prod, "Wlow", W)
Lth = Dm("946.23") / ln2
print("at e^946.23", 2 * 228 + 63 * int((Dm(c1.numerator) / Dm(c1.denominator) * Lth).to_integral_value(rounding="ROUND_CEILING")))
print("ln2^1365", 1365 * ln2, "ln2^1366", 1366 * ln2, "ln10^410", 410 * Dm(10).ln(), "ln10^411", 411 * Dm(10).ln())
# D(A) <= 67.6A+190.1, d=3 prime power, fine grid
worst = -1e9
for i in range(0, 100 * 500 + 1):
    A = 1 + F(i, 500)
    p = par(3, A, 0, 1, 1)
    worst = max(worst, float(p["D"] - (F(676, 10) * A + F(1901, 10))))
print("max D(A)-(67.6A+190.1) on [1,101]:", worst)

# Part (ii) constants
r = Dm(1) / (1 - Dm(1) / Dm(3 * 10**7))
print("r", r)
print("6r(1+1e-131)", 6 * r * (1 + Dm(10) ** -131), "*0.1089 with 6.0000003", Dm("6.0000003") * Dm("0.1089"))
print("12r", 12 * r)
print("eps*e^u at 3.6e9", Dm("0.2100001") * (Dm("3.6e9").ln() * Dm("-0.3465999")).exp())
e0121 = Dm("0.0121").exp()
print("e^0.0121", e0121, "num", Dm("12.0000006") * Dm("1.012174") + Dm("12.0062"))
print("quot", Dm("24.1523") / Dm("0.98779"), Dm("0.4200002") / Dm("0.98779"))
print("21^(1/.3465999)", (Dm(21).ln() / Dm("0.3465999")).exp())
print("0.999*0.99/0.7237", Dm("0.999") * Dm("0.99") / Dm("0.7237"), "2/1.36", Dm(2) / Dm("1.36"))
print("sqrt(pi/6)", math.sqrt(math.pi / 6))
print("pi^2(1-1/4096)/24", math.pi**2 * (1 - 1 / 4096) / 24, "0.2*(4096/4095)^2", 0.2 * (4096 / 4095) ** 2)
N = 64
k1 = N * (1 + 0.7237 * math.sqrt(N)) * math.exp(-0.4111 * N)
k2 = N * 0.7237 * math.sqrt(N) * 2 ** (1 - N) / (N - 1)
print("k1,k2 at 64", k1, k2)
# Lemma 7.4 numbers
print("151-30ln155", 151 - 30 * math.log(155), "15ln13.62", 15 * math.log(13.62), "302/ln10", 302 / math.log(10))
print("4*2^(1/3)/(1-2^(-2/3))", 4 * 2 ** (1 / 3) / (1 - 2 ** (-2 / 3)), "ln(1/.96)", math.log(1 / 0.96), "17*.04082", 17 * 0.04082)
# Lambda(151)
x = 151
print("Lambda(151)", (0.33 * math.sqrt(x) + 1) * 0.111 * x**3 * math.exp(-x / 2), "k(151)", x - math.log(4) - 4 * math.log(x))
