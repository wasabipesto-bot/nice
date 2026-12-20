# PR 112, referee A: statement before reading the proof (2026-12-20 02:24 UTC)

Setting. Integer base b, large. I_b = roots n with len(n^2) + len(n^3) = b (ordinary base-b words, leading digit
included). Law: uniform on one nonempty residue class of I_b mod b - 1, or a nonempty union of classes. delta = 1/1000.

(1) For EVERY partition of {0..b-1} into l intervals (l <= b^delta) of sizes m_i >= b^(1-delta), uniformly in the
partition and the class: Pr(C_i = m_i for all i) = (1 + O((log b)^2 b^(-1+delta))) * b!/b^b * prod m_i^m_i/m_i!.
The main term is the exact multinomial point probability; it is as small as ~ sqrt(b) e^(-b) * prod sqrt(m_i)
(for l = b^delta parts: ~ e^(-b) * b^(O(b^delta))... i.e. exponentially small).

(2) For every interval I with p = |I|/b, min(p, 1-p) >= 2 b^(-delta): sup_t |sigma Pr(C = t) - phi((t - bp)/sigma)|
= o(1), sigma^2 = b p (1-p).

(3) For every A >= 1, k >= 0 there is D = O_{A,k}(log b) such that for b >= b_0(A,k), for every choice of interior
tests (interval-union sets U with J b/|U| <= b^delta, plus up to k arbitrary nonempty sets) and every edge
partition system (<= b^delta intervals per edge position), sum_y |Pr(F, Y=y) - p_0 Pr(Y=y)| <= b^(-A) p_0.

What would refute it. A class in which a digit position is not equidistributed at the scale needed (e.g. interior
digits correlated with the residue class mod b-1 through the digit sum: the class fixes sum of all digits mod b-1,
a GLOBAL constraint on the joint string! (3) asserts the joint law of interior strings, given the edges, is the
product of uniform marginals up to relative error b^(-A), for strings with p_0 exponentially small. The digit-sum
constraint mod b-1 kills about a factor (b-1) of strings: Pr(F) for a set of strings whose digit sums mod b-1 are
all off-class is 0, while p_0 > 0. With interval tests of size >= b^(1-delta) (and k arbitrary sets of size 1?) the
sum ranges are wide; with k arbitrary sets one can prescribe single digits at k positions, still the others free.
Test: is there a choice of U's (allowed shapes) such that all strings in prod U have digit sums in a set of residues
mod b-1 that misses the class? Sum over N interior positions with each U of size >= b^(1-delta) covers all residues
for N >= 2 typically. Fine at scale, but this is exactly where the relative error must be proved uniformly.)

Small exact cases: b from 6 to ~20: enumerate I_b, classes mod b-1; check emptiness claims (b = 1 mod 5; b = 3 mod
4 sieve); (1)-(2) only asymptotic, trend only.

Where the proof of this shape is weakest: (a) passing from (3) (fixed interior string, summed over edge outcomes) to
(1): summing over all strings consistent with the edge count vectors, the count of edge count vectors c is
superpolynomial (l^E with l = b^delta, E = 4D = O(log b)), so b^(-A) per string times sum over c of P(m - c) may
not be b^(-A) P(m); (b) the Fourier error majorant relative to an exponentially small product; (c) any inheritance
of b = 2^k from C10 (the digit-sum/sieve structure, lengths of n^2 and n^3, the Weyl estimates for 2-adic
denominators, the residue class mod b-1 handled through 2^k - 1).
