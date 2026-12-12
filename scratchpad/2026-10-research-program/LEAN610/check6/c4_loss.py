"""Exact loss of the bound against the limit 0.2+0.8*P4(0.8) at b = 2^100+1 and 2^100+2, in digits."""
import sys
sys.path.insert(0, '.')
from fractions import Fraction as Fr
from c3_numerics import lower_bound, params
G = Fr(4, 5)
lim = Fr(1, 5) + Fr(4, 5) * (G - G**2/2 + G**3/6 - G**4/24)
for b in (2**100 + 1, 2**100 + 2, 2**100 + 3, 2**100 + 4):
    lb = lower_bound(b)
    print(b - 2**100, "limit", float(lim), "bound", float(lb), "loss in units of 1 =", float((lim - lb) * b),
          "1.70*lam+0.80*kap =", 1.70 * params(b)[1] + 0.8 * 365, "margin over 0.633 (units of 1):", float((lb - Fr(633, 1000)) * b))
