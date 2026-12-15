# Referee B: own exact recomputation of the margins of PROOF.md section 3 (with 2/S^2 in place of 1/S^2).
from fractions import Fraction as F
from math import isqrt
pi_lo = F(314159, 100000)
# sin(pi t) >= 3.14 t on [0,.001]: sin(x) >= x - x^3/6, x = pi t <= pi/1000
x = F(31416, 10000) / 1000
assert (x - x ** 3 / 6) / F(1, 1000) * F(31415, 31416) > F(314, 100)  # pi >= 3.1415
L = F(314, 100)
# fixed, worst P = 400,000 (all bounds monotone in P)
P = 400000; N = 2 * P
H = F(4665 * P, 100000) - 2; S = F(5199 * P, 10000) - 1; R = F(2798 * P, 10000) - 1; J = V = 33
assert 10 * 33 ** 3 < P and 33 <= F(637, 10 ** 6) * N
gap = R / N - (N / (L * S * V)) ** 2 - 2 / S ** 2 - 2 * F(N) ** 2 / (L ** 2 * R * S * J ** 2)
lhs = (H / P) * (S / P) * gap * isqrt(P) / 2   # isqrt(P)=632 <= sqrt(P)
print("fixed: gap", float(gap), "lhs(1)", float(lhs))
span = F(44, 100) + 6 * H / P + F(135, 10 * P)
print("fixed: span", float(span), "arc - 2R", float(N * (1 - span) - 8 - 2 * R))
print("fixed: square fit E-4-(2S-1)", float(F(104 * P, 100) - 4 - (2 * S - 1)), " cube fit E-2H-7", float(F(104*P,100) - 2*H - 7))
# sublinear, worst t = 25 (P = t^4 = 390625; error decreasing in t)
t = 25; P = t ** 4; U = t ** 3; N = 2 * P
H = F(3, 2) * U - 2; S = F(P, 3) - 1; R = F(8995, 1000) * U - 1; J = V = t - 1
err_t = t * ((N / (L * S * V)) ** 2 + 2 / S ** 2 + 2 * F(N) ** 2 / (L ** 2 * R * S * J ** 2))
gap_t = t * R / N - err_t
lhs = (H / U) * (S / P) * gap_t / 2
print("sub t=25: t*err", float(err_t), "t*gap", float(gap_t), "lhs(1)", float(lhs))
print("sub: arc-2R", float(18 * U - 35 - 2 * R), " 10J^3<P", 10 * J ** 3 < P, " J<=.000637N", J <= F(637, 10**6) * N)
# crossovers
for k in range(1000000, 1100000, 1):
    if 12 * k ** 0.75 < (F(104, 100) - F(2, 3)) * k:
        print("sublinear below 13m/100 from P =", k); break
for k in range(1600000, 1700000, 1):
    if F(2, 3) * k + 12 * k ** 0.75 < k + 1029:
        print("sublinear below m/8+1029 from P =", k); break
