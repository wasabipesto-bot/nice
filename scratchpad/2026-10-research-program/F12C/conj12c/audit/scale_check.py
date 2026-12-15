"""Auditor's independent check of the scale facts of conj12c (stdlib only; no huge power evaluated).

Large b  :=  2^24 <= L  and  L^670000 <= m,   m = b - 1,  L = LL m = floor(log2 m) + 1.
"""
from decimal import Decimal, getcontext
from fractions import Fraction
import math

getcontext().prec = 80
LOG10_2 = Decimal(2).ln() / Decimal(10).ln()      # 80 significant digits
LOG2_10 = Decimal(10).ln() / Decimal(2).ln()
EPS = Decimal(10) ** -70                           # far above the rounding error of 80-digit ln

# rigorous integer cross-check of log2(10): 2^33219 <= 10^10000 < 2^33220
assert 2 ** 33219 <= 10 ** 10000 < 2 ** 33220
assert Decimal("3.3219") <= LOG2_10 < Decimal("3.3220")

K = 670000
T = 2 ** 24
print("2^24 =", T)

# 1. dyadic_aux24 base case and the inequality used by dyadic_pow24
print("dyadic_aux24 base: 25*670000 =", 25 * K, "< 2^24:", 25 * K < T,
      " margin", T - 25 * K)
for j in range(24, 400):
    assert (j + 1) * K < 2 ** j
print("(j+1)*670000 < 2^j checked for 24 <= j < 400 (induction step: 2*(j+1) >= j+2)")

# 2. Large b  <=>  b - 1 >= 2^(2^24 - 1):  first clause is Nat.log 2 m >= 2^24 - 1; the second then
#    follows: with j = Nat.log 2 m >= 2^24 - 1, (j+1)^670000 <= 2^j.  At the smallest j:
j0 = T - 1
lhs_bits = K * math.log2(j0 + 1)  # = 670000 * 24 exactly
print("at j = 2^24-1: log2((j+1)^670000) =", lhs_bits, "<= j =", j0, ":", lhs_bits <= j0)
assert K * 24 <= j0
# and j -> j+1 adds at most K*log2((j+2)/(j+1)) < 1 bit on the left, 1 bit on the right.

# 3. the package's route: LL_large_gen gives L >= 3e, so it needs 3e >= 2^24
e_pkg = -(-T // 3)
print("least e with 3e >= 2^24:", e_pkg, "(3*(e-1) =", 3 * (e_pkg - 1), ", 3e =", 3 * e_pkg, ")")
assert e_pkg == 5592406

# 4. the exact threshold of the definition: least e with 10^e >= 2^(2^24 - 1), i.e. e >= (2^24-1)*log10 2
x = Decimal(T - 1) * LOG10_2
e_def = int(x.to_integral_value(rounding="ROUND_CEILING"))
frac = x - int(x)
print("(2^24-1)*log10(2) =", +x.quantize(Decimal("1e-12")), " fractional part", +frac.quantize(Decimal("1e-12")))
assert EPS < frac < 1 - EPS
print("least e for which Large(10^e + 1) holds (definition, exact):", e_def)

# 5. Lambda at the thresholds: L(10^e) = floor(e*log2 10) + 1 (10^e is never a power of 2 for e >= 1)
for e in (e_def - 1, e_def, e_pkg, 8_000_000, 10 ** 9):
    y = Decimal(e) * LOG2_10
    assert EPS < y - int(y) < 1 - EPS
    L = int(y) + 1
    print(f"e = {e:>10}: Lambda(10^e) = {L:>12}  >= 2^24: {L >= T}   3e = {3*e}")

# 6. the referee's tight Theta row (Lambda >= 16,220,534): in exponent terms
Lr = 16_220_534
xr = Decimal(Lr - 1) * LOG10_2
print("referee's tight row Lambda >= 16220534 corresponds to e >=",
      int(xr.to_integral_value(rounding="ROUND_CEILING")), "(informational; not the package's scale)")

# 7. Large.base_large: (2^24)^6 >= 10^36
print("(2^24)^6 = 2^144 >= 10^36:", 2 ** 144 >= 10 ** 36)

# 8. 69 is nice in base 10
d = sorted(str(69 ** 2) + str(69 ** 3))
print("69^2 =", 69 ** 2, " 69^3 =", 69 ** 3, " digits a permutation of 0-9:", d == list("0123456789"))
