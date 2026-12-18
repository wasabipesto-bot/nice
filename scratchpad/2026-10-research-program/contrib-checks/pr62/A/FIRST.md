# PR 62 referee A: before reading the proof

**Statement (my words).** For every m = b − 1 = 2^i·3^j with i ≥ 3, j ≥ 3 and 16,000,000 < m < 10^16, and for every
digit x with 0 ≤ x ≤ m, both J(x) < E and K(x) < E, where E = ⌈0.0888·m⌉ and J, K are the low and high ends of [C12]
(XII2 §0: J(x) = largest v ≤ L − 1 with the low v digits of x²/m² and −x³/m³ (b-adic) 2v distinct values; K(x) =
largest u ≤ L − 1 with the forced digits of (x/m)², (x/m)³ distinct, K ≥ 7 by convention). Consequence: no nice
two-run root [a]^u[c]^v in these bases, since u + v = L = ⌈b/5⌉, u ≤ K(a), v ≤ J(c) would force K(a) + J(c) ≥ L,
while K(a), J(c) ≤ E − 1 gives K + J ≤ 2E − 2 < L as soon as 2⌈.0888m⌉ − 2 < ⌈(m+1)/5⌉ (to check with the ceilings;
2·.0888 = .1776 < .2, holds for all m in range with large margin).

**What would refute it.** One base in range and one digit x with a run of E distinct digits (low or high end), i.e.
an end ≥ E. Or a gap in the reduction (e.g. the claim that K(a) + J(c) ≥ L is necessary).

**Small exact tests.** (1) Enumerate the 591 bases. (2) All-digit brute force of both ends against ⌈.0888m⌉ at
members of 2^i3^j, i, j ≥ 3 below 1.6·10⁷ (outside the range) and at the smallest member(s) in range, compared with
the contribution's list method. (3) Certify each listed digit at every base (or a sample) by exhibiting a collision
inside the length-E window, with my own digit formulas validated against big-integer arithmetic.

**Expected weak points.** Completeness of the list (units via subgroup weights: is every denominator covered? the
"eleven bases" by direct enumeration; non-units: the two-centre bound and the Dirichlet step, uniformity in q);
the reduction to 301,581,546 digits (symmetries must preserve both ends: x ↦ m − x? x ↦ unit multiples? only if
they are exact digit permutations); the bar E vs. the window actually certified (E − 6 cube integers, E − 4 square
positions; a collision must lie inside the window an end of length exactly E needs, high end offsets z₂, z₃).
