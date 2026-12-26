"""PR 174 referee A: exact recomputation of the explicit exponents and constants of NOTES §§3-5."""
from fractions import Fraction as F
eta = F(1, 36)
print("(6) alt 1: (4/3+eta)/3 - 1/2 =", (F(4, 3) + eta) / 3 - F(1, 2))
print("(6) alt 2: 4/3+eta-3/2 =", F(4, 3) + eta - F(3, 2))
print("k/m exponent 5/6 - s/2 + eta, s=2..7:", [F(5, 6) - F(s, 2) + eta for s in range(2, 8)])
print("§3 T exponent 2-3/(2(s+1)), s=1..7:", [2 - F(3, 2 * (s + 1)) for s in range(1, 8)])
print("§3 bT^2/B exponent at s=2 (T<=b^{3/2}):", 1 + 2 * F(3, 2) - 2, " s>=3 (T<=b^2): ", [1 + 4 - s for s in range(3, 8)])
print("§3 QD exponent 3/2+3/4 =", F(3, 2) + F(3, 4), "<= s+1 for s>=2")
print("(7) constant 12^(1/3) =", 12 ** (1 / 3), "<= 3:", 12 <= 27)
print("§4 end: Z<=64*3 =", 64 * 3, " n*mu <= 3*(2*192)^(1/3) =", 3 * 384 ** (1 / 3))
rho = F(1, 50)
print("§5: 13/12 - 3rho/4 =", F(13, 12) - 3 * rho / 4, "> 1;  7/6 - rho =", F(7, 6) - rho, "> 1;  2/3 - rho > 1/2:", F(2, 3) - rho > F(1, 2))
print("§7: -1-3/4 =", -1 - F(3, 4), "< -1;  -1-2/4 =", -1 - F(2, 4), "< -4/3;  1 - 9/10 =", 1 - F(9, 10), "< 1/3")
