# PR 46 referee A: first notes

Procedural note: PROOF.md holds the statement and the proof in one file; I read it in one pass before
writing this file, so this note is not written "blind". I write it as the brief asks regardless.

Statement (own words). Let e >= 24, m = 2^e, b = m + 1, E = ceil(m/10). For every digit x with 1 <= x < m:
J(x) < m/10 and K(x) < m/10, where J, K are the low and high ends of XII2 §0 ([C12]): J(x) >= E iff the low E
digits (positions 0..E-1) of x^2/m^2 and of -x^3/m^3 (b-adic) are 2E distinct values; K(x) >= E iff the forced
digits (positions z2+1..E-3 of (x/m)^2 and z3+1..E-4 of (x/m)^3) are distinct. For x = 0 only the low end, J = 0.
For x = m the ends are 1 and 2. Consequence: no nice two-run number in base b (a nice word would need an end
>= L/2 >= m/10). e >= 30 in writing; 24 <= e <= 29 by exhaustive computation.

Refutation: an x (4 not dividing x, since 4 | x gives square period <= m/16) at some e >= 24 with a window of E
distinct digits. Tests: own exhaustive program at e = 24 (and smaller e outside the claim, to see where the end
bound starts to hold), both ends; check XII11 long-end lines are outside the row.

Expected weak points: the reflection with composite modulus (condition (3) replacing primality), the Gauss sums
modulo 2^e at even denominators (degenerate r = 2, 4), the explicit numeric margins at e = 30, the special cases
x = 1, m-1, 2, 2P +- 1.
