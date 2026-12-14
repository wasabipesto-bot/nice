# main terms and proved bounds at k = 31 (case B, q = 71582788), for comparison with cnt31.out
from fractions import Fraction as Fr
import math
q = 71582788
p = 30 * q + 7; assert p == 2 ** 31 - 1
E = 6 * q - 1; nR = E - 11; S0 = 2 * (E - 7); S0p = S0 + 2
Om = Fr(192) * q ** 3 + Fr(657, 2) * q ** 2 - Fr(10273, 2) * q + 4649
m = (p - 1) // 2
lb = (2 / math.pi) * (math.log(m) + 0.5773 + 1 / (2 * m)) + math.pi / (4 * (6 - math.pi ** 2 / 4))
T = lb * lb * (lb + 0.1) + 0.4 * lb * (lb + 0.1) + (lb + 0.1) ** 2 / 25
print(f'P main |R||S0\'|/p = {float(Fr(nR * S0p, p)):.2f}; Lemma 6.1 bound 2 lam(lam+1/5) sqrt p = {2 * lb * (lb + 0.2) * math.sqrt(p):.4g}')
print(f'sum N main: Sigma|Omega| (p-1..p+1)/p^3 = {float(Om * (p - 1) / p ** 3):.2f} .. {float(Om * (p + 1) / p ** 3):.2f}; '
      f'(8/1125)p = {8 * p / 1125:.2f}; Lemma 7.4 error bound 52 sqrt p T(0.1) = {52 * math.sqrt(p) * T:.4g}; sqrt p = {math.sqrt(p):.1f}')
Mq = S0 + 3 * nR - Fr(3 * nR * S0p, p) - (p + 1) * Om / p ** 3
print(f'M(q) = {float(Mq):.2f}; 3b/4 = {3 * (p + 1) // 4}; M(q) - 3b/4 = {float(Mq) - 3 * (p + 1) / 4:.1f}')
