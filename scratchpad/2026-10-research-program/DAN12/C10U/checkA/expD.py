# constants of my half, recomputed with extra digits
import math
from fractions import Fraction as F
print('13.62 const', 4 * 2 ** (1 / 3) / (1 - 2 ** (-2 / 3)))
print('ln(1/0.96)', math.log(1 / 0.96), '17*0.04082', 17 * 0.04082, 'ln2', math.log(2))
print('sin(pi/3)/(pi/3)', math.sin(math.pi / 3) / (math.pi / 3), '/0.998', math.sin(math.pi / 3) / (math.pi / 3) / 0.998)
print('1-(pi/32)^2/6', 1 - (math.pi / 32) ** 2 / 6, '1/(0.998 pi)', 1 / (0.998 * math.pi))
print('G* even bound', 4 - math.log(2) + 1 / 62, 'odd', 4 - math.log(2))
print('k(128)', 0.84 - 128 ** -4 - 128 / (2 * 127), 'k(64)', 0.84 - 64 ** -4 - 64 / 126)
print('15 ln 13.62', 15 * math.log(13.62), 'ln 2pi /151', math.log(2 * math.pi) / 151)
print('e^302 log10', 302 / math.log(10))
# W_low numbers (d=3, a'=0, kappa0=1, A=1)
c1 = F(884, 10) + F(17, 46)
D = 228
L = 1366
print('W_low 2^1366', 2 * D + 63 * math.ceil(c1 * L))
# b=10^411: lambda_b = log2 10, D=370, L = 411*log2(10)
from decimal import Decimal, getcontext
getcontext().prec = 60
L10 = Decimal(411) * (Decimal(10).ln() / Decimal(2).ln())
c1d = Decimal(c1.numerator) / Decimal(c1.denominator)
x = c1d * L10
print('W_low 10^411', 2 * 370 + 63 * int(x.to_integral_value(rounding='ROUND_CEILING')), '61*log2 10', 61 * math.log2(10))
