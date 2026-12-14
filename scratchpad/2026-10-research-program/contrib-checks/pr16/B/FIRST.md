# Referee B, PR 16 (run-growth): before reading the proof

Written after reading only the theorem statement (PROOF.md lines 1-12).

## Statement, all quantifiers
For every integer base b >= 2 and every positive integer n such that the base-b digit strings of n^2 and n^3,
taken together, contain each of 0..b-1 exactly once (n is nice in base b): if the base-b word of n (no leading
zeros) splits into exactly k maximal constant runs, then b - 1 < 10^(10^(30(k+1)^3)).
Equivalently, for each k the bases admitting a nice root with k runs are bounded by an explicit tower.

## What would refute it
A nice n in some base b with b - 1 >= 10^(10^(30(k+1)^3)): impossible to test numerically. Refutation must
be of the proof: a failing step, or a constant whose ledger does not give 30(k+1)^3 uniformly in k.

## Small exact tests available
- Digit-change identity: (b-1) n = sum of K = k+1 terms (a_{j+1}-a_j) b^{L-j}; check on random words.
- Length relation 5L-3 <= b <= 5L for nice n (check on known nice numbers, e.g. base 10: 69).
- Junction count: (mn)^p has at most K^p monomials before cancellation.
- Finite Fourier / projection identities on Z/b (P^2 = cP type statements) on small cyclic groups.
- The ledger: recompute every exponent exactly for k = 1, 2, 3 and symbolically in k.

## Where I expect weakness
- Uniformity in k: the number of scales grows with k; a pigeonhole on k+1 scales needs a gap ratio that
  compounds, and the final exponent must be checked to be cubic in K, not exponential.
- k = 1 (repdigit) and short leading runs: anchoring arguments that need a long run.
- The Fourier step: replacing control against all progressions by control at sums of <= 3 modes; the
  "AC = A" projection claim; whether truncation errors are absorbed by a density that may be small.
- Dependence on the sibling contributions (c12-density, bounded-runs) smuggled in as cited lemmas.
