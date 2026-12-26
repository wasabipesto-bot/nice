# PR 160 (dyadic-tail), referee B: first notes

**Order of work (a breach of the brief's method, recorded):** I read NOTES.md whole, proof included, before
writing this file (the statement and the proof are in one file and I read past §1). What follows is written as the
statement-only plan would have been; the expectations in the last section are therefore not blind.

## Statement with every quantifier

For every prime q ≥ 5 with ln(2q) ≥ 2760, b = 2q, and for every integer d with 1 ≤ d ≤ q:
T_d = #{v mod b^d : the digits 0..d−1 of v² mod b^d and of v³ mod b^d (zero padded) are 2d distinct values},
M_d = (b)_{2d}/b^d, and |T_d/M_d − 1| ≤ 14,000,000/b. One constant, uniform in d including d = q (all b digits used).
Consequence claimed: Conjecture TL2Q (a) (`W3/TL-2Q.md` §2: |T_k/M_k − (b − 4)/(b − 1)| ≤ C/b for all q ≥ 5, k ≤ q,
C absolute) — with C = 14,000,004 at ln b ≥ 2760 and a finite maximum below (existence only, not effective there).

## What would refute it

- A base b = 2q (any size) where b·|T_q/M_q − 1| grows with b (the statement is only for ln b ≥ 2760, so small bases
  cannot refute it, only make it implausible; the record's tables to b = 26 at saturation show T/M flat).
- A failure of an exact identity used (the Fourier split (4), the exchange (8), the mean square 1/n! (6)) on a small
  instance; a failure of the inequality chain (3)→(9) where it is an exact inequality (it is not, at small b, because
  the projection error (2) is only small for huge b).
- A use of Proposition W or Lemma Z outside their hypotheses.

## Small exact cases

- T_d at b = 10, 14, 22 every d ≤ q; b = 26 at the depths that are cheap: b·|T_d/M_d − 1| and against (b − 4)/(b − 1).
- ρ_d(A) = |V_d(A)|/(b^d p_d(A)) for all A with |A| + d ≤ q at b = 10, 14 (and the worst A): how large the
  simultaneous upper bound R must be at small b.
- (8) exactly, with a test ψ that is not symmetric; (4) and (6) exactly; the chain
  |L(D_n − D_{n−1})| ≤ Σ_modes E_z[|P(z)|·ρ_j(A ∪ [z])] on actual trees.

## Where a proof of this shape should be weakest

- The induction on depth with a fixed R: whether the constant stays fixed over ~q steps or compounds.
- The passage from the model (fresh letters) to the actual tree: (5) bounds a model expectation for a FIXED free set;
  the average over prefixes is where an unjustified independence could enter; (8) must carry it.
- Saturation: free sets of exactly 2n letters, n ≈ log₂ b; whether Proposition W is valid there (its range in d,
  the size of A).
- The base of the induction and the start (Lemma Z) and the threshold arithmetic (ln b ≥ 2760 and 14,000,000).
