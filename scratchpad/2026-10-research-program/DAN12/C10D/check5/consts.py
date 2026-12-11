"""Recompute the constants of PROOF-ALLBASES section 3 and the stated numbers, with Decimal (60 digits)."""
from decimal import Decimal as Dm, getcontext
import math
getcontext().prec = 60
ln2 = Dm(2).ln()
print("1/ln2 =", 1 / ln2)
print("1.4427*1.14 =", Dm('1.4427') * Dm('1.14'))
print("2.57/151 =", Dm('2.57') / 151, " 1.645+that =", Dm('1.645') + Dm('2.57') / 151)
print("1.663/15 =", Dm('1.663') / 15)
x = Dm(151)
pref = (Dm('0.33') * x.sqrt() + 1)
print("0.33*sqrt(151)+1 =", pref, " 151^3 =", x ** 3)
val = pref * Dm('0.111') * x ** 3
print("prefactor =", val, " e^-75.5 =", (-Dm('75.5')).exp(), " lambda bound at 151 =", val * (-Dm('75.5')).exp())
# log-derivative at x>7 negative; check sign of exact log-derivative at a few x
for xx in (7, 8, 151):
    X = Dm(xx)
    ld = Dm('0.165') / (X.sqrt() * (Dm('0.33') * X.sqrt() + 1)) + Dm(3) / X - Dm('0.5')
    print(f"  logderiv at {xx}: {ld}")
print("0.222/151 =", Dm('0.222') / 151, " 1.14*48.4 =", Dm('1.14') * Dm('48.4'), " 55.2/15 =", Dm('55.2') / 15)
print("151 - ln4 - 4 ln151 =", x - Dm(4).ln() - 4 * x.ln())
# d = 3, a'=0, kappa0=1, A=1
d, a, e, c, f = 3, 31, 10, 74, 26
g = 2 * e + f
A = 1; ap = 0; k0 = 1
m0 = math.ceil(1.8 * A + (2 * ap + k0) / (2 * g)) + 4
K1 = e * m0 + ap + 1; K2 = f * m0 + k0 + 1
D = K1 + K2 + ap + math.ceil(2.2 * A + m0 / 3) + 4
print("d=3: m0,K1,K2,D =", m0, K1, K2, D)
lam10 = Dm(10).ln() / ln2
print("lambda_10 =", lam10, " 61*lambda =", 61 * lam10, " D_b =", D - K1 + math.ceil(61 * lam10))
# check lambda for 10^j is log2 10 (primes 2,5)
print("ln10/ln5 =", Dm(10).ln() / Dm(5).ln())
x0 = Dm('946.23')
L = x0 / ln2
print("L at e^946.23 =", L, " 61L =", 61 * L, " D_b =", D - K1 + math.ceil(61 * L))
# exact x0(46): zero of x - 3g ln(x+4) on (3g-4, inf)
lo, hi = Dm(3 * g - 4), Dm(2000)
for _ in range(200):
    mid = (lo + hi) / 2
    if mid - 3 * g * (mid + 4).ln() < 0:
        lo = mid
    else:
        hi = mid
print("x0(46) =", lo, " L =", lo / ln2, " D_b at exact threshold =", D - K1 + math.ceil(61 * lo / ln2))
# section 4 ratio
print("D_b/D coefficient: 61/228 =", Dm(61) / 228, " 1-60/228 =", 1 - Dm(60) / 228)
# x0(g) >= 151 for g=10
lo, hi = Dm(26), Dm(2000)
for _ in range(200):
    mid = (lo + hi) / 2
    if mid - 30 * (mid + 4).ln() < 0:
        lo = mid
    else:
        hi = mid
print("x0(10) =", lo)
# exact parameters at x0(46), A from w=b (A=1) .. check D_b <= bound and W_low,b <= w, lambda<=1e-3 for lambda_b = L, C=0.33 sqrt(x)
for (lnb, Aw) in ((946.23, 1.0), (946.23, 2.0), (946.23, 50.0), (5000.0, 1.0), (1e5, 1.0), (1e5, 10.0)):
    for apv in (0, int(lnb / math.log(2))):
        A = Aw
        x = lnb * A
        Lb = lnb / math.log(2)
        m0 = math.ceil(1.8 * A + (2 * apv + 1) / (2 * g)) + 4
        K1 = e * m0 + apv + 1; K2 = f * m0 + 2
        tau1 = (2 * apv + 3) / (3 * g)
        Y = m0 / 3 + 1.2 * A + 2 + tau1
        c1 = 17 * Y
        Dd = K1 + K2 + apv + math.ceil(2.2 * A + m0 / 3) + 4
        Db = Dd + math.ceil(Lb * K1) - K1
        Wl = 2 * Db + (K1 + 2) * math.ceil(c1 * Lb)
        bound = (1.9 * g + 6.7) * x + 1.645 * g * x * x
        lam_ln = math.log((0.33 * math.sqrt(x) + 1) * Db) - x / 2
        print(f"  ln b={lnb} A={A} a'={apv}: D={Dd} D_b={Db} D_b/bound={Db/bound:.4f} ln(W_low,b/w)={math.log(Wl)-x:.1f} "
              f"ln(lambda)={lam_ln:.1f}")
