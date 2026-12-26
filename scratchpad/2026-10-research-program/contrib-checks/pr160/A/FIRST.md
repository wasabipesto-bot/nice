# PR 160, referee A: before reading the proof

Written after reading only NOTES.md §1 (statement) and the first lines of §2 (definitions), 2026-12-26.

## The statement in my words

For every prime q ≥ 5 with ln(2q) ≥ 2760, put b = 2q. For every integer d with 1 ≤ d ≤ q let T_d be the number of
v in [0, b^d) such that the 2d base-b digits (positions 0..d−1 of v² mod b^d and of v³ mod b^d, zeros included)
are pairwise distinct, and M_d = b(b−1)…(b−2d+1)/b^d. Then, for all such d at once, |T_d/M_d − 1| ≤ 14,000,000/b.

Same objects as Conjecture TL2Q in `W3/TL-2Q.md` §2 (same T_k, same M_k, same range 1 ≤ k ≤ q); TL2Q (a) centres at
(b−4)/(b−1) = 1 − 3/(b−1), which differs from 1 by < 4/b, so "add 4/b" is right (3/(b−1) ≤ 4/b for b ≥ 4).
The claim is effective (explicit threshold and constant), not uniform below e^2760.

## What would refute it

- No finite computation can: the threshold is e^2760. What can refute the PROOF: a lemma with small instances
  that fails on exact data; an inequality between explicit constants that is false; an induction whose constant
  grows with depth (q steps).
- Plausibility at saturation: data at b ≤ 26 (full trees) show b·|T_d/M_d − 1| ≈ 3 at every d up to q. If my own
  counts show b·|T_q/M_q − 1| growing with b at the last levels, the O(1/b) shape is in doubt.

## Small exact tests

- T_d for b = 10, 14, 22 (and 26 if the tree is cheap), every d ≤ q; b·|T_d/M_d − 1| at the last levels.
- The notes' D_l(S;c) = 4^l·Pr((X,Y) ≡ c mod 2^l) for words without replacement from small S: whatever bound
  the proof claims on it.
- ρ_d(A) = |V_d(A)|/(b^d p_d(A)) for small b and several A with |A| + d ≤ q, against the induction's bound.
- The "mean square 1/n!" and "4^n modes": recompute exactly for small n.

## Where a proof of this shape is weakest

1. The induction over depth with forbidden sets A: q ≈ b/2 steps; any per-step factor (1 + c/b) multiplied over q
   steps gives e^(c/2), not 1 + O(1/b); any additive error per step must be summed. The invariant |A| + d ≤ q at
   d = q forces A = ∅ at the top, fine, but intermediate steps need |A| up to q.
2. Near saturation the free set has F = K − 2j letters, very few; the 2-adic constraints (the pair (v², v³) mod 2^l
   is far from uniform, squares mod 2^l occupy ~1/... of classes) must be paid with only n free letters; a mean
   square of 1/n! against 4^n modes needs n large enough that 4^n/n! is small, which fails for small n: the
   last few positions are where it must break or be handled separately.
3. The projection (TL.3 Proposition W, i.e. Theorem R′ + Proposition TV) used outside the range where it was
   proved (TL.3 stops at 0.085·b; TV needs τ(P) ≤ b^(m/16) and a block length m; the threshold 2760 came from it).
