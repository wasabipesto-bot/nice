# PR 30 referee A: statement before reading the proof

Written after reading only PROOF.md lines 1-28 (setting and results) and the pinned `conj3`, `conj6`.

## Statement in my own words

Setting: base b, L = floor((b+3)/5), m = L-1, T = ceil(b/sqrt(ln b)), s = m - T. I_b = roots whose square and
cube have b digits in total. Middle = cube positions L..2L-1; exterior = the other b-L output positions.

(i) There is B such that for every integer b >= B with b mod 5 != 1 there EXISTS a set M of L labels (union of
O((ln b)^4) intervals) such that FOR EVERY residue r mod b-1, among the roots n in I_b with n = r mod b-1, at
least exp(-0.624 b) times their number satisfy all of:
 1. every cube digit at positions L..2L-1 lies in M;
 2. the s low digits of n^2 and the s low digits of n^3 (2s digits) are pairwise distinct and none is in M;
 3. there is a set E of at most 4T+5 exterior positions (fixed, i.e. depending on b only? "fixed set") such
    that every exterior digit at a position outside E is not in M;
 4. D_ext >= 0.5573 b and D >= 0.6838 b.
Consequence claimed: same fraction on A_b (the sieve is a union of classes mod b-1, so this is immediate if the
per-class claim holds), including b = 2^k. Explicitly NOT conjecture 3 (which needs exterior Nodup and full
disjointness of middle from exterior).

(ii) For every fixed theta < 1 - 3/(5e) = 0.779272..., there is B(theta) such that for every b >= B with
b mod 5 != 1, every residue class mod b-1 has at least exp(-1.455 b) of its I_b roots with 1-3 and
distinctLetters >= theta b. Hence pinned `conj6` (theta > 1 - 1/e = 0.632, admissible b) holds with any theta in
(0.632, 0.779). Not the constructive form.

## What would refute it

- A single large b (any reasonable size) where max D over I_b is below theta b for theta < 0.779 (cannot be
  tested at large b by enumeration; at small b, max D over I_b is known from nice-number data: near-nice numbers
  achieve D close to b, so no contradiction is expected; conj 6 existence is believed true for theta near 1).
- An inconsistency of the heuristic: the independent-model value. If digits outside the prefix were uniform
  i.i.d., a random root has expected D = b(1-1/e). Reserving M for the middle (L = b/5 positions using L labels)
  and putting 2s ~ 2b/5 distinct labels in the complement U, the remaining 2b/5 exterior positions drawn from
  the 4b/5 labels outside M ... I will recompute the optimum myself.
- The rate exponent: probability that L middle digits all fall in an L-label set is (1/5)^L ~ exp(-ln5 b/5) =
  exp(-0.3219 b); the distinct prefix costs prod over the prefix; the claimed 0.624 must be at least this sum.
  Check that 0.624 and 1.455 are consistent with (number of ways)/(total) computed in the independent model.

## Small exact cases

- The length-block fact (§2: n/P in [1,b) gives combined length 5m+2 + thresholds; b-(5m+2) in {0,..,3}):
  testable exactly for all b up to a few hundred.
- |F_a| between Y-1 and Y+1: exact.
- The independent-model count J(u) of (1): closed form integral, recompute exactly; compare with exact counts of
  greedy sequences in small toy models.
- The Lean file Grid.lean: compile, read what it states.

## Where a proof of this shape is weakest

1. The reuse of G (PR 28 GREEDY.md) with a changed initial condition: G's lookahead and Fourier bounds were for
   the full label set; here the available set is U (density u), and the lower density u_* changes; any constant
   in G that relied on density > 1/2 or on a specific initial set might fail.
2. Requiring ALL L middle digits in M simultaneously, uniformly in each residue class: a joint event on a linear
   number (b/5) of positions. A Fourier/mean-square argument for products over linearly many positions needs
   the error per frequency to beat (1/5)^L ~ exp(-0.32b); errors of size b^{-T} = exp(-b sqrt(ln b)) do beat it,
   but sums over 5^L... frequencies may not.
3. The middle digits of n^3 at positions L..2L-1 depend on the high part of n in a polynomial (cubic) way;
   with P = b^m and n = HP + a + Sx, positions near L are carries from cross terms; equidistribution of a block
   of the cube on the class mod b-1 is where the "small denominators" appear.
4. Clause 3 ("outside a fixed set of at most 4T+5 positions") and clause 4 (D_ext) constants: D bounds rely on
   second-moment concentration over the uncontrolled exterior positions, conditional on the prefix event of
   exponentially small probability - a conditional two-moment estimate must have errors smaller than that
   probability.
5. The theta claim 1 - 3/(5e) > 3/4: check it against the independent model; existence above 3/4 for all large
   b would exceed the constructive target, plausible for existence but must be consistent.
