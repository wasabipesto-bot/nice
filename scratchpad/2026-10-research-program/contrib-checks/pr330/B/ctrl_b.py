#!/usr/bin/env python3
"""Referee B, PR 330: the contributed controls of check.py re-derived with my own closed forms (not its code).
Lag form: Q = 1/H + (2/H^2) sum_{l=1}^{H-1} (H-l) * 4 int_{1/2}^{3/4} cos(2 pi l beta g(t)) dt, g = 2ut + 3vt^2;
for v = 0 the cosine integral is elementary.  Runs in well under a second."""
from fractions import Fraction as Fr
import math

def cl(q): return -((-q.numerator) // q.denominator)
def window(Np, x): return list(range(cl(Np * Fr(1, 2) - x), cl(Np * Fr(3, 4) - x)))

# (a) index enumeration: n = 1..17, shifts r/21 (the notes' 357) and x = 1 (17 endpoint changes)
ok = sum(window(Fr(4 * n), Fr(r, 21)) == list(range(2 * n, 3 * n)) for n in range(1, 18) for r in range(21))
ch = sum(window(Fr(4 * n), Fr(1)) == list(range(2 * n - 1, 3 * n - 1)) for n in range(1, 18))
print(f"(a) windows {{2n..3n-1}} at shifts r/21, n=1..17: {ok}/357; index change at x=1: {ch}/17")

def Q_axis(H, beta, u):
    tot = 1.0 / H
    for l in range(1, H):
        lam = 2 * math.pi * l * beta * 2 * u
        c = (math.sin(lam * 0.75) - math.sin(lam * 0.5)) / lam
        tot += 2.0 * (H - l) / H ** 2 * 4 * c
    return tot

# (b) resonant example H=2, beta=1, k=(4,0), n=2: sample phases at x=0 are beta*2u*t = 8t at t=1/2, 5/8: 4 and 5
ph = [Fr(1) * 2 * 4 * Fr(j, 8) for j in window(Fr(8), Fr(0))]
print(f"(b) resonant: window at N'=8, x=0: {window(Fr(8), Fr(0))}, phases {ph} (integers: sample mean exactly 1); "
      f"Q = {Q_axis(2, 1.0, 4):.15f} (closed form: 1/2 exactly, since sin(12 pi) = sin(8 pi) = 0); "
      f"n=2 violates 16 H beta K = {16*2*1*4} <= 8")
# (c) axis H=2, beta=3/8, k=(1,0)
q = Q_axis(2, 0.375, 1)
print(f"(c) axis H=2, beta=3/8, k=(1,0): Q = {q:.15f}; without the factor four {q/4:.15f}")
# (d) H = 1: the integrand is one, Q = 4 * 1/4 = 1 for every beta, k
print(f"(d) H=1: Q = {Q_axis(1, 1.5, 3):.1f} (lag sum empty); the notes' (1, 1.5, -3, 2) gives 1 by the same reason")
# (e) K = 0: phase identically zero, Q = 1 for every H, while Lean's 832/sqrt(0) = 832/0 = 0 gives the bound 1/H
print("(e) K=0: Q = 1 for every H; Lean reading of the bound: 1/H < 1 for H >= 2: the hypothesis K > 0 is needed")
