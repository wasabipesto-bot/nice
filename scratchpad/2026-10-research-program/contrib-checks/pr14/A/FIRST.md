# PR 14, referee A: statement before reading the proof (written after reading PROOF.md §1 only)

Notation: base b, m = b-1, D_b(n) = number of distinct digit values in base-b n^2 and n^3 together.
For a word of length L, C_k = max number of positions covered by at most k disjoint constant intervals
(= total length of the k longest maximal runs).

Statement. For every integer k >= 1 there exist eps > 0, delta > 0, B such that for every base b >= B and every
n whose base-b length is exactly L = ceil(b/5) (leading digit nonzero), if C_k(n) >= (1-eps)L then
D_b(n) <= (1-delta) b.

Sequence form (equivalent by diagonalisation): no sequence b_j -> oo, n_j of length ceil(b_j/5) with
L - C_k = o(b) and D/b -> 1. (Equivalence: negation of the theorem for fixed k gives, for eps=delta=1/j, B=j, a
base b_j >= j and root with C_k >= (1-1/j)L and D > (1-1/j)b; this is such a sequence. Fine.)

What would refute it: an infinite family of bases with roots of length ceil(b/5) made of <= k long constant
runs plus o(b) arbitrary digits whose square and cube together miss only o(b) digit values.

Consequence claimed: nice roots (D = b and L = ceil(b/5)) have number of runs -> oo, indeed L - C_k >= eps L
eventually. Needs: niceness forces L = ceil(b/5) exactly (5L-3 <= b <= 5L from len(n^2)+len(n^3) = b; check
the boundaries: len(n^2) in {2L-1, 2L}, len(n^3) in {3L-2,...,3L}, so b in [5L-3, 5L], so L = ceil(b/5) iff
b > 5L-5, true). Note the Consequence needs bases with nice roots; for bases without nice roots it is vacuous.

Small exact tests possible: the identity mn = sum (a_{j+1}-a_j) b^{L-j}; for two- or three-run words with a
short random gap, compute D/b at b ~ 100..2000 to see the deficit is visible; the §6 local counterexample (exact
data); any lemma about digits of (mn)^p / m^p in a long gap (periodic patterns of length dividing m/gcd).

Expected weakest points: (i) uniformity — compactness passes to subsequences of limiting shapes; quantities
"bounded" along a subsequence (gcds, orders) may diverge; the new case where gcd(X,m) and m/gcd both diverge;
(ii) the leading gap / prefix: a zero first retained digit means the word's real leading run is in a gap; (iii)
replacing a count of missed digits across all gaps by one gap: a deficit in one cube gap might be filled by
another gap's digits or by the square; the proof must show a positive fraction of digit values missed by ALL
contributions together, with o(m) cluster digits irrelevant; (iv) short runs dropped at the limit become
part of gaps of size o(m) — fine — but a run of length o(m) yet unbounded changes nothing structural.
