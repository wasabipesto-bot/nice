# Exact exponent bookkeeping of NOTES §§3-6 (exponents of b; o(1) terms dropped, each check strict).
from fractions import Fraction as F
g, h = F(1,1000), F(2,100)          # G = b^0.001, H = b^0.02
ok = {}
ok['weyl k=4: 0.95/8 > 0.11'] = F(95,100)/8 > F(11,100)
ok['weyl k=2,3 stronger'] = F(95,100)/2 > F(11,100) and F(95,100)/4 > F(11,100)
ok['§2 Pr(g>G) exp -g/2 < 0'] = -g/2 < 0
ok['§2 dead removal G*b^-1/2 <0'] = g - F(1,2) < 0
ok['§4 i>=2 G^2/b <0'] = 2*g - 1 < 0
ok['§4 i=1 Q range: b^(1-h) >= b^0.95'] = 1 - h >= F(95,100)
ok['§4 i=1 Q <= b^(1+g) <= b^(2-0.95)'] = 1 + g <= 2 - F(95,100)
ok['§4 i=1 err1 tau G^2 H^-1/2 <0'] = 2*g - h/2 < 0
ok['§4 i=1 err2 tau^2 G^3 H b^-0.11 <0'] = 3*g + h - F(11,100) < 0
ok['§5 L1 a=2 Q in [b^(2-h), b^2] within [0.95, 2.05]'] = 2 - h >= F(95,100) and 2 <= 3 - F(95,100)
ok['§5 L1 a=3 Q in [b^(1-h), b] within [0.95, 3.05]'] = 1 - h >= F(95,100)
ok['§5 L1 W: H*b^-0.11 < b^-0.019'] = h - F(11,100) < -F(19,1000)
ok['§5 i=2 Q >= b/(3HG) >= b^0.95'] = 1 - h - g >= F(95,100)
ok['§5 i>=3 W ~ H G /b < b^-0.019'] = h + g - 1 < -F(19,1000)
ok['(5): 1/H = b^-0.02 <= b^-0.019'] = -h <= -F(19,1000)
ok['§6 i^2 G b^-0.019 -> 0'] = g - F(19,1000) < 0
for k,v in ok.items(): print(v, k)
print('ALL', all(ok.values()))
