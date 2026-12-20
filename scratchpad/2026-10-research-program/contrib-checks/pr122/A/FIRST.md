# PR 122 referee A: first notes

Honesty note: the statement sits at the head of `PROOF.md` and I read the file through once before writing this.
These notes record the statement and my plan of attack as fixed at that point. They are not written blind.

## Statement (own words)

Hypotheses:
- b ≢ 1 (mod 5), b → ∞.
- n is uniform on a nonempty union of residue classes mod b − 1 inside the length interval I_b (combined
  ordinary length of n², n³ equal to b). The sieve is included when it is nonempty.
- Fixed K ≥ 1 and fixed 0 ≤ δ < 1/20.
- For every b, ANY partition of {0..b−1} into parts i of m_i labels, part i a union of J_i intervals, with
  J_i·b/m_i ≤ K·b^δ for all i.
- E is the event that the two words contain exactly m_i digits from part i, for every i.
- D is the number of distinct labels in the two words.

Claim: there is b_0(K, δ, fixed choices) such that for b ≥ b_0, Pr(E) > 0 and
  sup_z |Pr(D ≤ ab + z√(vb) | E) − Φ(z)| ≤ C(K, δ)·b^(−1/4+δ/2)(ln b)^(3/4)(ln ln b)^(−1/4),
uniformly in the class union and in the partition.

## What would refute it

- A conditional mean or variance that differs from a·b or v·b by ≫ √b·rate, respectively ≫ b·rate. Conditioning
  on part totals could in principle shift the occupancy variance (without-replacement effect).
- A relative error on Pr(E) that is not small (E has probability like b^(−r/2)).

## Small exact cases

- Model only: the occupancy law given part totals, exactly, for small m_i.
- The real digits at tiny b are far outside every asymptotic range, so they test nothing here (that is B's part).

## Expected weak points

1. §1 uses C10.6's joint estimate with A, k growing like b^(1/2−δ), far outside C10.6's tests (U ≤ b^(2/5)).
   Every use of U ≤ b^(2/5) inside C10.6 §3 must be replaced.
2. Relative accuracy after conditioning on a rare event, with errors summed over ~ b^k subsets.
3. The parameter bookkeeping: d_H, d_L, U, k, p and the final optimisation.
4. The δ-dependence of the contraction (b^(−3δ) in C10.6 against b^(−2δ) claimed here).
