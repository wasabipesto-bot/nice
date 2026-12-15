from fractions import Fraction as F
from math import isqrt
R = 18432
for i in (55, 56, 57, 58, 59):
    m = 9 * 2 ** i; E = -(-888 * m // 10000); T = (E - 5) // 2
    # §3 even r: 7.1 d |t| q D^2 <= m with |t| < 8.8e6, q < 4 d 600000
    ev = {d: F(71, 10) * d * 8800000 * (4 * d * 600000) * D * D for d, D in ((1, 9), (8, 9), (9, 2))}
    # §5: 32 R sqrt(m) < .001 m  <=>  32000 R < sqrt(m)
    sw = F(isqrt(m), 32000 * R)
    # §4.3 positivity with M = .05, P = 2^(i-3) (d = 8) and floors
    P = 2 ** (i - 3); H0 = P // 10000 - 1; S = 4 * P // 100 - 1
    pos = F(H0, P) * F(S, P) * F(5, 100) * isqrt(P)
    # T >= .04439 m and 2b/T < 45.1
    print(f"i={i}: m/(even-r LHS) d=1,8,9: {float(m/ev[1]):.3g} {float(m/ev[8]):.4f} {float(m/ev[9]):.4g}; "
          f"sqrt(m)/(32000R) = {float(sw):.4f}; positivity {float(pos):.1f}; T/m = {T/m:.6f}; 2b/T = {2*(m+1)/T:.4f}; "
          f".0888m+m/9+4 < m/5: {F(888,10000)*m + F(m,9) + 5 < F(m,5)}")
# r < 600000 from |U| >= .0013 and m theta bound
import math
for r in (591000, 592000, 600000):
    T = 0.04439 * 9 * 2 ** 58
    print(r, (1 + r * r / (4 * T * T)) / math.sqrt(r))
print("m theta bound:", 600000 ** 0.75 / (3.14 * 0.04439 * math.sqrt(0.0013)))
print("|delta(0)| d=8 q=4 t=4:", (2 - 0.08 * 8 * 4 / 4) / 2, " d=9 q=5 t=3:", (9 / 5 - 0.08 * 9 * 3 / 5) / 2)
print("143*.003+45.1*.0013 =", 143 * .003 + 45.1 * .0013, "  45.1*.0013 =", 45.1 * .0013)
