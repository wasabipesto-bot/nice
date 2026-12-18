#!/usr/bin/env python3
"""Referee C, PR 60: exact check of the unit-extraction inequalities of PROOF.md §2.1 (with the two-residue
Lemma 9, c_1 = 2), and the m at which the binding projection line (pass 2, g = 4, Q 3-5, U 6-11) stops holding
with the contribution's rule of choice. Own code; imports only ledger_c.py (own)."""
from fractions import Fraction as Fr
from math import isqrt
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ledger_c as L

M = 10**16
b = M + 1
s0 = Fr(4439, 10**5)
alpha = Fr(888, 10**4)
# T >= s0*m for m >= M: T = floor((E-5)/2) >= (alpha*m - 6)/2
assert (alpha * M - 6) / 2 >= s0 * M
T = s0 * M          # lower bound for T; every bound below is monotone in T in the safe direction
pi_lo, pi_hi = L.PI_LO, L.PI_HI


def BT(r):          # XII5 Lemma 8(i) bound, decreasing in r for r^2 < 4T^2/3
    return (1 + Fr(r * r) / (4 * T * T)), r      # returns (numerator part, r): value = num/sqrt(r)


def BT_hi(r):       # rigorous upper bound on (1 + r^2/(4T^2))/sqrt(r)
    num, _ = BT(r)
    return num / L.root(Fr(r), 2)[0]


def BT_lo(r):
    num, _ = BT(r)
    return num / L.root(Fr(r), 2)[1]


mass_all = 2 * Fr(b) / T                      # Lemma 5: sum_h W(h) <= b/n2 <= 2b/T
print("sum W <= 2b/T =", float(mass_all), "< 45.1:", mass_all < Fr("45.1"))
D = 2**20 * 3**12
MD = 4 * (1 + D / T) * Fr(b, M) - Fr(1, 2)   # improved Lemma 9, n2 >= T/2, N_D <= 1 + (T-1)/D
print("M(D) <=", float(MD), "< 3.51:", MD < Fr("3.51"))
MD3 = 6 * (1 + D / T) * Fr(b, M) - Fr(1, 2)  # the same with the original c_1 = 3
print("with c_1 = 3 (original Lemma 9): M(D) <=", float(MD3))
sqmT = L.root(Fr(M), 2)[1] / T
print("C(h) for r >= T: sqrt(m)/T <=", float(sqmT))
print("B_T(2^20) <=", float(BT_hi(2**20)), "< .001:", BT_hi(2**20) < Fr("0.001") and sqmT < Fr("0.001"))
print("B_T(62) <=", float(BT_hi(62)), "< .128:", BT_hi(62) < Fr("0.128"), "; B_T(61) >=", float(BT_lo(61)))
eps_b = Fr(8, b**3)
tot = Fr("3.51") * Fr("0.128") + Fr("0.001") * Fr("45.1") + eps_b
print("3.51*.128 + .001*45.1 + 8/b^3 =", float(tot), "< 1/2:", tot < Fr(1, 2), " slack", float(Fr(1, 2) - tot))
# the same contradiction with c_1 = 3: what threshold gamma would be needed?
g3 = (Fr(1, 2) - Fr("0.001") * Fr("45.1") - eps_b) / MD3
print("with c_1 = 3 the largest admissible gamma is", float(g3), "; B_T^-1 gives r <", float(1 / g3**2))
# theta: C(h) sin^2(pi theta) <= r^(3/2)/T^2, C(h) >= .128, r <= 61
r = 61
s_hi = L.root(L.root(Fr(r)**3, 2)[1] / Fr("0.128"), 2)[1] / T
theta1 = s_hi / 2                                   # sin(pi th) >= 2 th on [0, 1/2]
print("theta <=", float(theta1), "< .001:", theta1 < Fr("0.001"))
# on [0, .001]: sin(pi th) >= pi th - (pi th)^3/6 >= th*(pi_lo - pi_hi^3 * 1e-6 / 6)
c = pi_lo - pi_hi**3 * Fr(1, 10**6) / 6
print("sin(pi th)/th >=", float(c), ">= 3.14:", c >= Fr("3.14"))
mth = M * s_hi / c                      # m*theta <= m sin(pi th)/c ; and m s_hi = sqrt(r^1.5/.128)/s0 at m=M (scale-free)
print("m*theta <=", float(mth), "< 450:", mth < 450)
print("Q <= 2*(2*61-1) =", 2 * (2 * 61 - 1), "<= 248; U <= 2*m*theta < 900")

# binding line threshold (pass 2, g = 4, Q 3-5, U 6-11), rule of choice re-applied at each Mv, N = 65536
dash = (".0005", ".23", ".23", ".09")
for Mv in (8 * 10**15, 7 * 10**15, 6 * 10**15, 5 * 10**15):
    Lh, R, B0, B1, _ = L.pass2(4, 3, 5, 6, 11, *dash, 65536, Mv=Mv, quiet=True)
    # pass2 evaluates the error at M; recompute at Mv
    qr = L.root(Fr(5), 2)
    fr = L.root(Fr(8, Mv), 4)
    _, _, _, _, (w, p, bU, bP, T2) = L.pass2(4, 3, 5, 6, 11, *dash, 64, Mv=Mv, quiet=True)
    sm = L.root(Fr(Mv), 2)
    Rhi = qr[1] * fr[1] * B1[1] + sm[1] * B0[1] / T2
    Rlo = qr[0] * fr[0] * B1[0] + sm[0] * B0[0] / T2
    print("binding line at m = %.1e: LHS %.6e, RHS in [%.6e, %.6e] -> %s" % (
        Mv, float(Lh[0]), float(Rlo), float(Rhi), "holds" if Lh[0] > Rhi else ("fails" if Lh[0] < Rlo else "undecided")))
