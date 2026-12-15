# PR 28, referee A: statements before reading the proofs (written 2026-12-15 ~05:00 UTC)

## GREEDY.md, prefix lemma (G)
For each fixed alpha in (0, 1/2) and any s = s(b) with s/b -> alpha: the number of a in [0, b^s) such that the
lowest s digits of a^2 and the lowest s digits of a^3 (zero padded) are 2s pairwise distinct labels is at least
b^s exp(b(J(2 alpha) - o(1))), J(y) = int_0^y log(1-x) dx = -(1-y)log(1-y) - y. (Lower bound; the count is
claimed even inside the residue class a = -1 mod b^2.) Independent model: probability that 2s uniform labels are
distinct = prod (1 - i/b) = exp(b J(2s/b) + O(log b)), so (G) says "at least the independent-model count, up to
exp(o(b))".

Refutation: for some alpha < 1/2 the true count is exp(-eps b) smaller than the model. Small exact tests: for
b up to ~12, s up to 3-4, count exhaustively and compare to b^s prod_{i<2s}(1-i/b) (only indicative: o(b)).
Also the restriction a = -1 mod b^2 (b^{s-2} candidates) against b^{s-2} * model.
Weakest point expected: the "unused set stays equidistributed on lines" claim (Fourier on Z/b for composite b,
characters of order 2, 3 where the maps d -> (c2 - 2d, c3 + 3d) degenerate: 2 | b, 3 | b give non-bijective
coordinates), and the passage from a greedy random process (one path) to a count of exp(b J) many a: a random
greedy rule gives a lower bound on the count only via entropy of the path distribution (sum of log(#choices)),
which needs #choices >= u^2 b (1 - o(1)) at almost every step, not just on average.

## PROOF.md, theorem
theta_* = 1 - (3/5)e^{-3/5} = 0.6707130..., c_* = 2/5 + (3/5)log(3/5) = 0.0935046... (recomputed).
For all theta < theta_*, c > c_*, there is b0(theta, c) such that for all b >= b0 with b mod 5 != 1, and every
residue r mod b-1, among n in I_b with n = r mod b-1, at least exp(-cb) * #(class in I_b) satisfy
D(n) >= theta b and the lowest s digits of n^2 and of n^3 are 2s distinct labels, with L = floor((b+3)/5),
m = L-1, T = ceil(b/sqrt(log b)), s = m - T.
Ineffective b0 (claimed no threshold). Uniform over residue classes (b0 not depending on r).

Refutation: a residue class where the proportion is smaller (e.g. classes where n^2 + n^3 digit sums force
repetition? digit sum mod b-1 of square and cube is fixed by the class; that constrains the multiset of labels only
through the sum, and a sum of 2s distinct labels plus the rest is unconstrained enough, so probably fine).
Heuristic: independent model gives exactly theta_* and c_*; plausible.
Tests: small b exhaustive over I_b per class; only indicative.
Weakest expected: (1) equidistribution of the high part (cube middle and top digits) conditioned on a fixed low
part of length s with free part of length only T = b/sqrt(log b) digits: high digits of n^2, n^3 over x in a
short range must be near-uniform with exceptional proportion < exp(-Cb) for all C, which is a large-deviation
claim over only X = b^T values (needs concentration for D, not only the mean); (2) residue class mod b-1 is one
class of x (fine since S unit); (3) the lower bound for the union "over a" must be a fraction of the class, so the
greedy count must hold within the class distribution (counts of a up to S, combined with fibres of size ~ Y).
