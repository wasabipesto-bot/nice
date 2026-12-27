# Referee B, PR 188, (b): tau(b)^3 <= 64 b and A_b^3 <= 14^3 b for every b >= 1, by the multiplicative argument (exact).
from fractions import Fraction as F
ps=[p for p in range(2,200) if all(p%q for q in range(2,p))]
# tau: tau(b)^3/b = prod_p (e_p+1)^3/p^e_p; each factor is maximised over e >= 0 (ratio test: decreasing after e=3 for p>=2)
mx={p:max(F((e+1)**3,p**e) for e in range(0,40)) for p in ps}
prod=1
for p in ps: prod*=mx[p]
print("tau: factors > 1 at", [p for p in ps if mx[p]>1], "product", prod, float(prod), "< 64:", prod<64)
# A_b: A_b^3/b <= prod over odd p | b of 27/p (and p^e >= p), maximised by taking every odd p < 27
pa=1
for p in ps:
    if p>2 and F(27,p)>1: pa*=F(27,p)
print("A_b: product", float(pa), "< 14^3 = 2744:", pa<14**3)
