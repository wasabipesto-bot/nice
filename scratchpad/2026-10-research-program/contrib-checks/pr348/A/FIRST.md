# Referee A, pull request 348: the statement before the proof

Written from the statement of `power_scale` (WPScale.lean), the definitions `Data`, `entry` (WPFar.lean),
`cuts`, `peak` (WPPeak.lean), the statement of `pair` (PPRecord.lean, pull request 346, taken as given) and
C4.38 §2.3 (`contrib/lumen/full-heads/NOTES.md`, lines 173 to 236), before reading the proofs of WPRow,
WPPrefix, WPIntervals, WPBound and the notes' argument.

## The statement, every quantifier

For every real q in {3/2, 2/3}, every sequence w : N -> C with |w_r| <= 1 for all r, every real h with
|h| >= 1, every natural D with 32|h| <= D, every natural b with D^5 <= b, every real B >= b, every real A >= B/8
and every natural n with A + n <= B: put m = bB and, for each j < n,

  P_j = max over naturals 0 <= a <= c <= b of | sum_{a <= r < c} w_r e(h m ((b(A+j)+r)/m)^q) |,

e(x) = exp(2 pi i x). Then (1) D^2 sum_{j<n} P_j^2 <= 64 B b^2, and (2) for every real eps > 0,
D^2 eps^2 #{j < n : P_j >= eps b} <= 64 B.

Order: q, w, h, D, b, B, A, n first; the maximising cut (a, c) is chosen inside P_j, parent by parent, after w.
The mask is one sequence for all parents (as the record demands: "the same for all parents"; "taking the
maximum over all 2^b masks inside would be invalid"). The parents are j = 0..n-1, the integer translates of A
(A real, not necessarily an integer), all with (b(A+j)+r)/m in [1/8, 1 + 1/B] roughly: (A+j)/B in [1/8, 1).

Trivially P_j <= b, so sum P_j^2 <= n b^2 <= B b^2: (1) says a saving of the factor D^2/64 in mean square.
It beats the trivial bound only when D^2 > 64, i.e. D >= 9, hence b >= 9^5 = 59,049 and, with 32|h| <= D and
|h| >= 1, D >= 32 anyway: b >= 32^5 = 33,554,432 and B >= b. At D = 32: saving 1024/64 = 16. Statement (2):
the count of parents with P_j >= eps b is at most 64B/(D^2 eps^2); trivial when this exceeds n.

## What would refute it

A choice (q, w, h, D, b, B, A, n) meeting the hypotheses with D^2 sum P_j^2 > 64 B b^2. Hypotheses force
b >= 32^5, so an exhaustive test of the statement is out of reach; a sample of parents at b = 32^5 is
computable (the largest interval sum of one parent = the largest distance between two prefix sums, over
pairs of prefixes: the diameter of the set of b + 1 prefix points, exact maximisation over all cuts is
O(b^2) naively; the diameter of a planar point set can be found via the convex hull in O(b log b)).
The inner lemmas (the Gram expansion, the far-pair bound from `pair`, the block bound, the passage to all
subintervals) have hypotheses without D and hold at small b: there exhaustive tests of `weighted` with
`Data` (32|h|L^2 <= B) are possible for L = 1, 2 with B of a few hundred or thousand.

## Where I expect a proof of this shape to be weakest

1. The Gram sum over one block of L^2 digits: the pairs at distance < L (near diagonal) are bounded trivially
   by n each, L^2 * 2L of them: that is 2nL^3 per block, or rather the band; the far pairs need `pair`, whose
   hypothesis `Span` requires 0 < |h|, r < s, s <= b, 32|h|(s-r) <= B, B/8 <= A, A + n <= B: the
   condition 32|h|L^2 <= B must be what gives 32|h|(s-r) <= B for all pairs in one block.
2. From blocks to every subinterval [a, c) chosen per parent: the subinterval contains up to K = floor(b/L^2)
   whole blocks, but WHICH blocks depends on the parent: one cannot use the block bound for a fixed block set
   without a maximal inequality. A sum over all blocks of |block sum| (triangle inequality then Cauchy-Schwarz
   over K blocks) loses a factor K against a dyadic decomposition; the claimed bound carries K^2 B L^3,
   consistent with Cauchy-Schwarz over K blocks times K * (block bound): K * sum_k |S_k|^2, summed over
   parents: K * K * (block Gram bound). The partial blocks at the two ends: at most 2L^2 terms, trivially
   (2L^2)^2 per parent, or 8 n L^4 after (x + y + z)^2 <= ... factors. I must check the factor 8 and 56.
3. Natural division b / L^2 in Lean (floor) and the last incomplete block when L^2 does not divide b.
4. Real A and real B: A + j not an integer; the statement holds for any real A, which is wider than the record
   (A = floor(b^j F)); harmless if `pair` is as printed.
5. The exponent: 8nD^8 + 56 B b^2/D^2 <= 64 B b^2/D^2 needs 8nD^8 <= 8Bb^2/D^2, i.e. n D^10 <= B b^2: from
   n <= B (A >= B/8 > 0 gives n <= 7B/8) and D^10 <= b^2. Plausible.
6. Whether a D^2 saving for frequencies |h| <= D/32 with D <= b^(1/5) is what §2.3 needs: the record needs, for
   each FIXED h, o(b) outside o(b^j) parents; here B >= b replaces b^j (j >= 1), and the saving 64/D^2 tends to
   0 as b grows with D ~ b^(1/5): that is a power saving b^(-2/5) in mean square. It is for one fixed mask and
   one h; the record's uniformity over weights (the exceptional set allowed to depend on w) matches "one w".
