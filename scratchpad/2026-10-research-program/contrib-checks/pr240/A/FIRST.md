# FIRST.md, referee A, pull request 240 (`final-hits`), written before reading the contribution's proofs

## What the record says (C4.36 = offset-words §3.4, §5.1; C4.44 = low-sampler §3.2)

Setting: b = pR, gcd(p, R) = 1. A retained prefix at depth j = i − h, h = n + 1 pairs. Each pair: a square letter
then a cube letter, each uniform among the unused nonzero letters of the bin fixed by the divisibility condition
(bin = residue mod R of the next digit, fixed by the word so far), the cube with the square removed; continued
without killing (C4.51 `run`). Reference law (C4.49 `roll`): two independent words, each uniform on its class
modulo R^l (p^l words), digits read from the low end.

Recorded steps the contribution claims to formalise, with quantifiers:

1. Density (§5.1, first sentence): for every retained prefix with the cap holding at the start, for the first n
   pairs, d(draw)/d(reference) ≤ 3^(2n) pointwise. (Needs ≥ p/3 spares at every step of the block.)
2. Offset mass (§5.1, via §4 (3)): under the reference law, for every residue c mod R, Pr(last offset of a slot = c)
   = R^(−1)(1 + O(R/p^n)); in particular ≤ 2/R when R ≤ p^n.
3. Last letter (§5.1): given the offset, a given value has conditional probability ≤ 3/p in the draw.
4. Hence for every letter z: Pr(a slot's final letter = z) = O(1/b), constant 3^(2n)·O(1)·3 (§5.1, low-sampler
   "C_n/b"). Double hit for distinct z, y: O(1/(bp)) (§5.1 last sentence; low-sampler C_n/(bp)).
5. NOT among the coarse bounds: the two-sided density λ^(−2n)(1 + O(D + 1/p)), the avoidance estimate (5), (4),
   §5.2, the bound on T.

## What would refute the contribution's claim

- `run` not the record's draw (cube without the square removed, zero counted as spare, wrong bin, cube first).
- A likelihood identity run(f) = roll(L·f) false for some payoff (e.g. on paths where L = 0 but the run gives
  mass; or where the rate of the second letter is computed from the wrong history).
- A rate exceeding 3 somewhere inside the block under the stated hypotheses (residue-0 bin with p − 1 nonzero
  letters; cap crossed inside the block).
- The block read at position k not uniform on the class modulo R^l (carries; frozen prefix; l > m − k).
- An exact count with the wrong rounding direction; 2/b failing for some R ≤ p^n.
- "X" not the last letter of the last pair, or the event "X = z" not the record's hit (z a letter of the whole
  word versus a digit value in a bin).
- Hypotheses unsatisfiable together on the record's ranges (n = 800, R ≤ p^8), or the bound 4·9^h/b² ≥ 1 there
  unless p is astronomically large.

## Small exact cases

p ∈ {3, 5, 7}, R ∈ {1, 2, 3, 4, 6}, h ∈ {1, 2}, m small; full enumeration of the continued draw with exact
rationals; L as a product of rates; compare run(f) with roll(L f) for random f; distribution of the final pair; the
three bounds; mutants (cube without removal; zero spare; class mod R^(l+1); 2/b → 1/b; 9^n; joint with one 1/b).

## Where I expect a formal statement to fall short

- The bound is a one-sided upper bound with constant 9^h; (5) needs a relative two-sided asymptotic, so it cannot
  replace (5) or the density λ^(−2n)(1 + O(D + 1/p)).
- The hypothesis 3(⌊p/2⌋ + 2h) ≤ 2p requires p ≥ 12h roughly; R ≤ p^n is the width assumption; whether the
  final-digit event is at the record's position (the (m−1)-th digit of the word versus the h-th letter of the
  block).
- Domination via a ≤ 3^t likelihood that depends on legality: illegal histories must get rate 0.
