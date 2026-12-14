# PR 16 referee A — FIRST.md (written before reading the proof)

## Statement in my words
For every base b ≥ 2 and every positive integer n such that the base-b digits of n² and n³ (ordinary
representation, no leading zeros) together form a permutation of {0,…,b−1}: let k ≥ 1 be the number of maximal
constant runs of the base-b word of n, m = b − 1. Then m < 10^(10^(30(k+1)³)).
Equivalently: for all k ≥ 1, all b with b − 1 ≥ 10^(10^(30(k+1)^3)), no n with exactly k runs is nice in base b.
No hypothesis on b (no prime/residue conditions). k = 1 → threshold 10^(10^240); k = 2 → 10^(10^810);
k = 3 → 10^(10^1920).

## What would refute it
A nice number in a base b ≥ 10^(10^240)+1 with few runs: impossible to test numerically. Only internal errors
can refute it: a lemma false on small instances, a constant ledger that does not close, or a step that is
non-uniform in k (e.g. a count over one block replacing a count over k blocks, a gap among scales that need not
exist, an anchor that fails when the leading run is short).

## Small exact tests possible
- Digit formula of n^p for n with k runs: the digit at position e equals ⌊b{F(e)/m}⌋ away from junctions —
  testable on real words at moderate b.
- Counting statements (how many positions are lost near junctions; total digits 2L+3L ≈ b).
- Pigeonhole over scales: among k+1 scales with given exponents, existence of a gap — pure combinatorics, test
  exhaustively for small k.
- Exponent ledger: recompute exactly for k = 1,2,3 and symbolically.
- Nice numbers are known in small bases (b ≤ ~100): check k vs b against the claimed bound (trivially satisfied).

## Expected weak points
- Uniformity in k: k runs give O(k²) or O(k³) junctions; the fraction of positions lost is not small unless m
  is huge in terms of k; error terms in Fourier mass bounds grow with k (W(A) bounds of size k·L₀²?).
- Anchor: the leading run determines the "phase" of the linear/quadratic structure; if the first run is short,
  the relevant block length is short and the anchor might not carry enough positions.
- Scale selection: with k runs of arbitrary lengths, need a scale H such that no run length lies in a forbidden
  window [H^α, H^β]; with k lengths and k+1 scales pigeonhole gives one, but exponents must nest (H_{i+1} = H_i^C)
  so the final scale is H^(C^k) — this is where a doubly-exponential-in-k^3 bound would come from; check C^(k+1)
  versus 10^(30(k+1)^3) — a tower C^k is single exponential in k, so 10^(c k^3) is generous unless C itself
  grows with k.
- Projection AC = A, frequency exclusion, support restriction: the analogue of §4 binary lemma of pr4 with
  more blocks.
