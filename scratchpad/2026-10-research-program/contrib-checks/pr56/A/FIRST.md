# PR 56, referee A: statement before reading the proof

Statement (own words). Let i be an integer with 21 ≤ i ≤ 57, m = 9·2^i, b = m + 1, E = ⌈0.0888·m⌉. For every digit
x with 0 ≤ x ≤ m and x ≠ m − 3, both ends of x in the sense of XII2 §0 [C12] (high end K(x): forced digits of
(x/m)², (x/m)³ distinct; low end J(x): low digits of x²/m², −x³/m³ distinct) are < E. Conclusion: for every such i
there is no nice number n = [a]^u [c]^v (u, v ≥ 1, a ≠ c, a ≠ 0) in base b.

Refutation would be: one i in range and one digit x ≠ m − 3 whose high or low end has length ≥ E (a window of E
positions with all square/cube digits distinct), or a failure of the deduction "ends < E except m − 3 ⇒ no root"
(needs u + v = ⌈b/5⌉, u ≤ K(a), v ≤ J(c), and a bound for the end of m − 3, e.g. the square period m/9).

Small exact tests: the deduction and the end definitions can be brute-forced at small i (b = 9·2^i + 1, i ≤ 12 or
so): compute all ends exactly, see which digits have ends ≥ E there and whether they lie in the proposed necessary
list (the list is claimed only for i ≥ 21, so failures at small i are allowed but informative).

Expected weak points: (1) the reduction to a small denominator (Fourier/large-sieve style constants that may depend
on m or on the 3-part of m); (2) the treatment of the case where the denominator is even (reflections/centres must
fit inside the window: 3P + 2qD ≤ E − 6 is tight); (3) completeness of the candidate generation (every residue class
mod 9 and every lift must be included; edge lifts); (4) the finite certificates (index ranges must be inside the
windows of length E, labels must be exact); (5) the retained digit m − 3 must be disposed of by another argument.
