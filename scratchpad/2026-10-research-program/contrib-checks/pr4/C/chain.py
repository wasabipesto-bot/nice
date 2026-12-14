#!/usr/bin/env python3
"""Referee C, PR4: the one-coefficient chain rule (6) of section 4 in floating point, own code.

Lifts z = u/12 (u integer, |u| <= 30), modes h(z) = z*m mod b with m = 12 t, b = m+1.  A relation
i+j+k = h (mod b) between such modes holds iff the lifts add (|sum of u| < b), so (6)
    z_h0 * L(3P^2 - 2P^3) = 6 L(D (P - P^2))
must hold for every h0 in S and arbitrary complex coefficients.  Second part: a set of lifts for which a
relation wraps (heights too large for b) and (6) fails -- the size bound of section 4 is what carries it.
Third part: the scalar contradiction, with the exponents of section 4, in exact rational arithmetic.
"""
import cmath, math
from fractions import Fraction
from random import Random
rng = Random(5)

def e(x): return cmath.exp(2j*math.pi*x)

def run(b, modes):   # modes: dict h -> (z, coefficient)
    P = [sum(c*e(h*d/b) for h, (z, c) in modes.items()) for d in range(b)]
    D = [sum(z*c*e(h*d/b) for h, (z, c) in modes.items()) for d in range(b)]
    worst = 0.0
    for h0, (z0, c0) in modes.items():
        Lg = sum((3*P[d]**2 - 2*P[d]**3)*e(-h0*d/b) for d in range(b))/b
        Lr = sum((D[d]*(P[d]-P[d]**2))*e(-h0*d/b) for d in range(b))/b
        worst = max(worst, abs(z0*Lg - 6*Lr))
    return worst

t = 50; m = 12*t; b = m+1
us = rng.sample(range(-30, 31), 14)
modes = {(u*t) % b: (u/12, complex(rng.uniform(-1, 1), rng.uniform(-1, 1))) for u in us}
assert len(modes) == 14
print(f"chain rule, additive lifts (b={b}, 14 modes): max |z L(G(P)) - 6 L(D(P-P^2))| = {run(b, modes):.2e}")
# wrap: b = 5, m = 4, lifts 1 and -2 (modes 4 and 2 mod 5): three copies of mode 4 hit mode 2 but 3 != -2
modes = {4 % 5: (1.0, 0.7+0.2j), (-8) % 5: (-2.0, -0.4+0.5j)}
print(f"chain rule, a wrapped relation (b=5, lifts 1 and -2): max defect = {run(5, modes):.3f}  (nonzero, as it must be)")
# scalar contradiction with the exponents of section 4: |a| >= H^-7, |p| >= H^-2, |p-g| <= H^-3, |e| <= H^-10, a g = 6 e
H = Fraction(10**100)
lhs_min = H**-7 * (H**-2 - H**-3)
rhs_max = 6*H**-10
print("scalar step: H^-7 (H^-2 - H^-3) > 6 H^-10 :", lhs_min > rhs_max)
# section 4 exponent ledger, exact: G=H, A=H^41, K=H^13
G, A, K = 1, 41, 13
assert 2*G + 16*A == 658 and K + G + 12*A == 506 and G + 3*A == 124 and 8*A == 328
assert 4*(G+3*A) + 8*A == 824 and 824 < 850 and 2 + 16*2 <= 850 and 1 + 3*2 == 7
assert (16 + 7) + 124 < 850 and (328 + 124) + 7 < 850
print("exponents of section 4 re-derived: 658, 506, 124, 328, 824, 7 ok")
