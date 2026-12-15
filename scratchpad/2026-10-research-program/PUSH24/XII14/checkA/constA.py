# Referee A, XII-14: constants and thresholds in exact / high-precision arithmetic.
from fractions import Fraction as Fr
from decimal import Decimal, getcontext
import math
getcontext().prec = 60

def P0(d):
    rho = min(d, 168723)
    return Decimal(6216) * d * Decimal(rho) ** (Decimal(7) / 4)

# E2: 2*56.66*27^(1/4) < 259
v = 2 * Decimal("56.66") * Decimal(27) ** (Decimal(1) / 4)
print("2H*27^(1/4) =", v, "< 259:", v < 259)
print("6*259*4 =", 6 * 259 * 4)
print("27*6249 =", 27 * 6249)
for d in [4, 5, 7, 8, 11, 12, 13, 100, 10**4, 168722, 168723, 168724, 10**6, 10**9]:
    p = P0(d)
    print(f"d={d:>10} P0={p:.6E}  m=d*P0={d*p:.4E}  P0>=6250:{p>=6250}  dP0>=2496644:{d*p>=2496644}")
# Theorem U inequality: P(d-10) > 10(16 rho d + 5) for P >= P0(d), d >= 11 (worst at P = P0)
worst = None
for d in list(range(11, 2000)) + [10**4, 168723, 10**6, 10**9]:
    rho = min(d, 168723)
    lhs = P0(d) * (d - 10); rhs = 10 * (16 * rho * d + 5)
    r = lhs / rhs
    if worst is None or r < worst[0]: worst = (r, d)
print("min ratio P0(d)(d-10)/(10(16 rho d+5)) over tested d:", worst)
# Lemma W hypothesis at extremes of the [X5.C] output: q = 4 rho - 2, |tau| = 259 rho^{3/4}: 6|tau| q d^2 <= d P0(d)
for d in [11, 12, 100, 168723, 10**6]:
    rho = min(d, 168723)
    lhs = 6 * Decimal(259) * Decimal(rho) ** (Decimal(3) / 4) * (4 * rho - 2) * d * d
    print("d", d, "6|tau|qd^2 / (d P0) =", lhs / (d * P0(d)))
# Corollary U': 10.3^(15/4) >= 6216 ; 6216*168723^(7/4) < 8.74e12 ; 2.96e6^2 >= 8.74e12
print("10.3^15 >= 6216^4:", Fr(103, 10) ** 15 >= 6216 ** 4, float(Fr(103, 10) ** 15 / 6216 ** 4))
c = Decimal(6216) * Decimal(168723) ** (Decimal(7) / 4)
print("6216*168723^(7/4) =", c, "< 8.74e12:", c < Decimal("8.74e12"))
print("2.96e6^2 =", Decimal("2.96e6") ** 2, ">= 8.74e12:", Decimal("2.96e6") ** 2 >= Decimal("8.74e12"))
# Corollary U' covers d up to?? check P >= 10.3 m^{11/15} => P >= 10.3^{15/4} d^{11/4} >= P0(d) for all d (rho<=d)
# Corollary 7 numbers
P = 3603600
print("Cor7: 100*7*13*396 =", 100 * 7 * 13 * 396, " P/5-553-sqrt(182P) =", P / 5 - 553 - math.sqrt(182 * P))
print("Cor7: 56.66*7 =", 56.66 * 7, " 56.66*7^0.75 =", 56.66 * 7 ** 0.75, " P0(7) =", P0(7))
print("Cor8: 16*8*8+5 =", 16 * 64 + 5, " P0(8) =", P0(8), " 8P0(8)=", 8 * P0(8))
print("Thm U range smallest m (d=11):", 11 * P0(11))
