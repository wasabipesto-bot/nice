# PR 54 referee A: first notes (written after reading the statement and §1's first lines only)

Statement (own words). For every i ≥ 58, with m = 9·2^i and b = m + 1: there are no digits a ≠ c in [0, m] and
lengths u, v ≥ 1 with u + v = L = ⌈b/5⌉ such that n = a…a c…c (u copies of a, then v of c, base b) is nice
(n² and n³ together use each base-b digit exactly once). Via XII2 §0 [C12] a nice two-run word needs u ≤ K(a)
(high end of a) and v ≤ J(c) (low end of c), so at least one end ≥ L/2 ≈ m/10.

Difference from the 2^e row: here the claim is NOT that every end is short. Odd multiples of three (x = 3·odd·…)
can have long ends (gcd(s, m) structure with the factor 9), so the proof must exclude pairs (a, c) where both ends
are long, by a joint argument (digit sum / interior cube tests modulo 512).

What would refute it: a pair (a, c), u, v at some i ≥ 58 with the window conditions satisfied; more practically a
failure of an intermediate claim (a digit not of the forced form with an end ≥ ⌈.0888 m⌉; an error in a finite
table; a constant inequality that fails at i = 58).

Small exact tests: real bases 9·2^i + 1 at small i (i ≤ 12 or so): compute ends J, K exhaustively for every digit,
list long ends and their digit form; test the residue claims (modulo 512) for pairs with both ends long; recompute
the finite lists (28, 19, 8 pairs (q, |t|) at d = 1, 8, 9) and rational cube exceptions from the definitions.

Expected weak points: the half-integer centre reflection (sign and integrality of the slope), the stride for the odd
part of the square modulus (9 | m means g can carry 3 or 9), even-q estimates, the "periodic interval certificate"
for rational cubes (a finite check standing in for an infinite family: is the periodicity proved?), and the final
mod-512 contradiction with the digit sum (does it need the exact lengths u, v?), and where i ≥ 58 enters.
