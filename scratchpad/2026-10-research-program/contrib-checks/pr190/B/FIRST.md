# Referee B, pull request 190: before reading the proof

Statement in my words. For every integer b > (1000/121)^40 (about 4.88e36), with B = b^2, and for all finite
sets X of integers in [B, bB) and Y of integers in [0, B) with |Y| = n >= 2: if for every y in Y the number
floor((xB + y)^3 / (bB^2)) mod B takes one value for all x in X, then (|X| n)^3 <= 1000^3 b^7.

What refutes it: one base b above the threshold and sets X, Y as above with mn > 1000 b^(7/3). Not testable
by search (b is about 5e36); only the steps are testable, at small b with the constants scaled.

Small exact cases: the window identity (xB+y)^3/(bB^2) at small b, B = b^2 (that the window changes by a
quadratic in x with coefficient 3(y - y0)/b^3 etc.); the second-difference weights (c, -a-c, a)/g on three
prefixes; the integer lattice/determinant step (two independent points give a bound (4K+1)^2, collinear points
give a progression); the rank selection for every n.

Where I expect weakness: (1) the reuse of C4.29 inputs whose derivation sat next to the wrong line (is any
quantity defined after the bad line used?); (2) the passage from "approximately" (bins of width 1/B) to exact
integer relations (closed vs strict inequalities, rounding of D = floor(T^2/L)); (3) uniformity: the lattice step
needs the error to be smaller than the spacing M, with M possibly as small as 1; (4) the exponent bookkeeping
(m^6 <= b^10 M^3, K^6 <= b) where T bounds are b^(1/24) and b^(1/80); (5) the cited windows lemmas applied
with a different modulus (b^3 B) or a progression variable w instead of y.
