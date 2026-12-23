# (1) Fixed-depth single-label probabilities in base b = 2^k for the units digits of n^2 and n^3
#     (n uniform mod b): max_x Pr(n^j = x mod b), against b^(-1/2) and b^(-1/3).
# (2) Route (c) of P16: exact model ratio [mass of "one tripled label y != x inside T0, all else distinct, avoiding A u {x}"]
#     / nu({x}, A), with T0 of size nT inside the exterior of size ne.
# Usage: python3 -I theta_check.py
from fractions import Fraction as Fr
from math import comb

print("(1) b=2^k: max_x Pr(u^2=x), max_x Pr(u^3=x) mod b; Pr(u^3=0); b^-1/2; b^-1/3")
for k in range(3, 19):
    b = 1 << k
    c2 = [0] * b
    c3 = [0] * b
    for u in range(b):
        c2[u * u % b] += 1
        c3[u * u * u % b] += 1
    print(k, b, max(c2) / b, max(c3) / b, c3[0] / b, round(b ** -0.5, 6), round(b ** -(1 / 3), 6),
          "ratio Pr(u^3=0)*sqrt(b) =", round(c3[0] / b * b ** 0.5, 2))


def ff(x, r):
    p = 1
    for i in range(r):
        p *= (x - i)
    return p


print("(2) route (c): ratio triple-mass / nu({x},A), |A| = 2")
for b in (40, 160, 640, 2560):
    L = -(-b // 5)
    ne = b - L
    a = 2
    nu = Fr(comb(ne, 2) * ff(b - 1 - a, ne - 2), b ** ne)
    for nT in (ne, (ne * 9) // 10):
        trip = Fr((b - 1 - a) * comb(nT, 3) * ff(b - 2 - a, ne - 3), b ** ne)
        print(b, ne, nT, float(trip / nu), "n_T^3/(3 n_e^2) =", round(nT ** 3 / (3 * ne ** 2), 2),
              "report's n_e b/(3(b-n_e)) =", round(ne * b / (3 * (b - ne)), 2))
