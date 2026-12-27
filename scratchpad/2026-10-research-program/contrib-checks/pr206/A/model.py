# Referee A, PR 206: random-model numbers for point (a).
from math import log, lgamma, exp
def lnp(b, s, d):           # ln of (b-1-2s)_(2d) / b^(2d)
    z = b - 1 - 2*s
    return lgamma(z + 1) - lgamma(z - 2*d + 1) - 2*d*log(b)
b, s = 2640, 264
print("b=2640: p_12 =", exp(lnp(b, s, 12)), " 4096*p_12 =", 4096*exp(lnp(b, s, 12)))
print("b=2640: ln P(full | depth 12) =", lnp(b, s, s) - lnp(b, s, 12))
def F(x): return -(1-x)*log(1-x) + (1-x) - 1     # integral_0^x ln(1-u) du
for th in (0.2, 0.4, 4/9):
    a = 0.2 + 0.2*th
    print(f"theta={th:.4f}: ln P(full | depth d)/b -> {F(0.4) - F(a):.5f};  ln p_d / b -> {F(a) - F(0.2):.5f}")
