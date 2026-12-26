# Constants of the proof, recomputed (floats with wide margins; the decisive ones also in exact rationals).
from fractions import Fraction as F
from math import pi, sqrt
print("Fejer: 27/(4 pi^2) =", 27/(4*pi*pi), "> 2/3:", 27/(4*pi*pi) > 2/3)
G = sqrt(2)*(1+1/sqrt(2))*(1+1/sqrt(3))*(1+1/sqrt(5)); print("Gamma(2,3,5) =", G, "< 5.6:", G < 5.6)
t1, t2, t3 = 33, 3*5.6*sqrt(3), 3*pi*pi*sqrt(2)/4; print("(1) terms", t1, t2, t3, "sum", t1+t2+t3, "<= 75:", t1+t2+t3 <= 75)
print("eps R bound: 1/sqrt(600) =", 1/sqrt(600), "<= 1/24 =", 1/24)
print("12^(1/3) =", 12**(1/3), "; 2^(2/3)*3^(1/3) =", 2**(2/3)*3**(1/3), "; 2*sqrt(2/3) =", 2*sqrt(2/3), "<= 2")
print("8 + 48/5 =", F(8)+F(48,5), "< 20; 150^3 =", 150**3, "= 600*75^2 =", 600*75**2)
worst = max((345 + 9.5*b**(2/3) + 20*min(b**(2/3), 75/b**(1/3)), b) for b in range(2, 210)); print("final max over b<=209:", worst)
for c in (345, 300, 200):
    pass
# mutant: the same chain at larger b, and with 600 -> 400*bB/(m-400) bound replaced by 400 (i.e. m>1200 dropped)
print("first b where the chain exceeds 1000:", next(b for b in range(2, 10**6) if 345 + 9.5*b**(2/3) + 20*min(b**(2/3), 75/b**(1/3)) >= 1000))
print("B<45 branch: max b with 44b < 1000 b^(1/3):", max(b for b in range(2, 200) if 44*b < 1000*b**(1/3)))
