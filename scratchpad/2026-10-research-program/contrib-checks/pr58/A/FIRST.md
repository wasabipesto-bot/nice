# PR 58 referee A: before reading the proof

Statement (own words): for every integer i ≥ 23, put m = 3·2^i, b = m + 1. There is no n whose base-b expansion is
[a]^u [c]^v (u, v ≥ 1, digits a ≠ c, a the leading digit so a ≠ 0) such that n is nice (n², n³ together use each
of the b digits exactly once). Digit count L = u + v is forced to be ⌈b/5⌉ (XII2 §0), u ≤ K(a), v ≤ J(c) (high and
low ends).

Refutation: a base 3·2^i+1, i ≥ 23, with such n; or (for the proof) a digit x whose high or low end is ≥ E with x
not in the necessary list, or a listed unequal pair (a, c) surviving.

Small exact tests: exact ends of every digit by long division at small i (3·2^i + 1, i ≤ 14) to see which digits have
long ends (expect x with x² ≡ small mod m, e.g. x = m − 1, m − 2, m − 3 (g = 9 impossible: 9 ∤ m) ...); the cube
classification; interval certificates by modular powers at i = 58 … 63 and larger.

Expected weak points: (1) the threshold logic: L = ⌈b/5⌉ ≥ (m+1)/5 and E + E′ − 2 < m/5 needs checking; a digit
whose end lies in [E, E′) is not excluded by the "E′" step and must be dealt with by the E-list; (2) uniformity in i
for i ≥ 58 (one interval table claimed for all i: period one, i.e. 2^i·(something) mod a small modulus constant);
(3) "equal digits" survivors: a pair with a = c is not a two-run number by definition (a ≠ c), but then the number
is a one-run number [a]^L, a separate case (the conjecture concerns at most two runs? must check whether one-run is
claimed); (4) the finite range: completeness of the generated list, zeros left by the generator.
