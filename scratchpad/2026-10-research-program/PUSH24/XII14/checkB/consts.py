from fractions import Fraction as Fr
from decimal import Decimal, getcontext
import math, sys
sys.path.insert(0,'.')
from wtest import isprime
getcontext().prec = 60
def P0(d):
    r = min(d, 168723)
    return Decimal(6216)*d*(Decimal(r)**Decimal(7)/Decimal(4)) if False else Decimal(6216)*d*(Decimal(r).ln()*Decimal(7)/Decimal(4)).exp()
# the constant behind 259: 2*H*27^(1/4) with H = 56.66; also with the true H(1/10) recomputed below
print("2*56.66*27^(1/4) =", Decimal(2)*Decimal('56.66')*(Decimal(27).ln()/4).exp())
print("6*259*4 =", 6*259*4)
for d in (4,5,6,7,8,9,11,12,16,27,100,10**4,168723,168724,10**6):
    p = P0(d); print(f"d={d}: P0 = {p:.6E}  d*P0 = {d*p:.6E}  P0 >= 6250: {p>=6250}  d*P0>=2496644: {d*p>=2496644}")
# least prime >= P0(11)
n = int(P0(11)) + 1
while not isprime(n): n += 1
print("least prime >= P0(11):", n, "m =", 11*n)
# Theorem U inequality P(d-10) > 10(16 rho d + 5) at P = P0, exact enough: check for d = 11..300000 with floats margin
worst = None
for d in range(11, 300001):
    r = min(d,168723); p = 6216*d*r**1.75
    lhs = p*(d-10); rhs = 10*(16*r*d+5)
    q = lhs/rhs
    if worst is None or q < worst[0]: worst = (q, d)
print("min over d=11..3e5 of P0(d)(d-10)/(10(16 rho d+5)):", worst)
# Corollary U': 10.3^15 >= 6216^4 ; 6216*168723^(7/4) < 8.74e12 ; sqrt(8.74e12)
print("10.3^15 >= 6216^4:", Fr(103,10)**15 >= 6216**4, float(Fr(103,10)**15/6216**4))
print("6216*168723^(7/4) =", Decimal(6216)*(Decimal(168723).ln()*Decimal(7)/4).exp(), " sqrt(8.74e12) =", Decimal('8.74e12').sqrt())
# Corollary 7 / 8 constants
print("100*7*13*396 =", 100*7*13*396, " 56.66*7 =", 56.66*7, " 6*396*13*49 =", 6*396*13*49, " P0(7) =", P0(7))
P = 3603600; print("Cor7 at P=3603600: P/5-553 =", P/5-553, " sqrt(182P) =", math.sqrt(182*P))
print("Cor8: 16*8*8+5 =", 16*8*8+5, " 1029*200 =", 1029*200, " 1029/0.0001 =", 1029/0.0001, " 8*P0(8) =", 8*P0(8))
print("Prop E d=4: 16*4*4+5 =", 16*4*4+5, " P0(4)=", P0(4), "4*P0(4)=", 4*P0(4))
