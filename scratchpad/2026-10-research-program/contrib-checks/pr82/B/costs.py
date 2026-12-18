"""Referee B, PR 82: the selection inequality and the size bounds, recomputed (exact rationals where it matters)."""
from fractions import Fraction as F
import math
u = {9: F('.0442'), 10: F('.031251'), 11: F('.0221'), 12: F('.015626'), 13: F('.011049'), 14: F('.007814'),
     15: F('.005527'), 16: F('.003913'), 17: F('.002780'), 18: F('.002001')}
def Ubound(r, T):   # XII5 Lemma 7/8 bound used: (1 + r^2/(4T^2))/sqrt(r), and sqrt(r)/T for r >= T
    return (1 + r * r / (4 * T * T)) / math.sqrt(r)
for i in (22, 23, 24, 30, 43):
    m = 7 << i; b = m + 1; E = -(-9 * m // 100); T = (E - 5) // 2
    beta = F(b, m)
    print(f"i={i} m={m} E={E} T={T} T/m={T/m:.6f} (claim >= .04499)  sumW bound 2b/T-1/2 = {float(F(2*b,T)-F(1,2)):.4f} (<44?)")
    for (d, g, c, K0, k0, last) in ((1, 1, 3, 7, 9, 14), (8, 4, 1, 56, 9, 17), (7, 7, 1, 7, 10, 17)):
        # caps: r >= 2^k  =>  |U| < u_k ; worst r in [2^k, ...) is max(f(2^k) [f decreasing to 1.15T], sqrt(m/d)/T)
        capok = True
        for k in range(k0, last + 2):
            r = 2 ** k
            bound = max(Ubound(r, T), math.sqrt(m / d) / T) if r < T else math.sqrt(m / d) / T
            if not bound < float(u[k]):
                capok = False; print("   CAP FAILS", d, k, bound, float(u[k]))
        tot = F(0)
        for k in range(k0, last + 1):
            Bk = K0 * 2 ** k
            assert m % Bk == 0
            Mk = 2 * c * (g + F(Bk, T)) * beta - F(1, 2)
            tot += (u[k] - u[k + 1]) * Mk
        tot += 44 * u[last + 1] + F(8, b ** 3)
        print(f"   d={d}: upper cost {float(tot):.6f} (<1/2: {tot < F(1,2)}), caps ok {capok}")
    # inversion constants
    for (name, rmax, gam) in (("d=1,8 odd", 7, .0442), ("d=7 odd", 1, .031251), ("d=1,8 even", 448, .0442), ("d=7 even", 512, .031251)):
        th = rmax ** .75 / (2 * T * math.sqrt(gam))
        mt = m * rmax ** .75 / (3.14 * T * math.sqrt(gam))
        print(f"   {name}: theta <= {th:.2e}, m*theta <= {mt:.2f}, 2m*theta <= {2*mt:.1f}")
    # sizes for the centres
    for (d, D, h, q) in ((1, 14, 3, 4 * 1 * 448), (8, 7, 3, 4 * 8 * 448), (7, 1, 2, 4 * 7 * 512)):
        P = m // (d * D) // 4
        print(f"   d={d} D={D}: P={P} = m/{m//P}; h*P + 2*q*D (q < 4dr bound {q}) = {h*P + 2*q*D} <= E-6 = {E-6}: {h*P + 2*q*D <= E-6}")
    tp = 112 * (b / m) * 9700
    print(f"   |t'| < 112*beta*9700 = {tp:.1f}; 7*1086500*(12+4/m) <= m: {7*1086500*(12+4/m) <= m}; m/28+12 <= E-6: {m/28+12 <= E-6}")
    print(f"   2eps(three-centre) = 4*beta*d*D*|t|/m < 1/7 ?  d=1: {4*float(beta)*14*7400/m:.2e}  d=8: {4*float(beta)*56*7400/m:.2e}")
