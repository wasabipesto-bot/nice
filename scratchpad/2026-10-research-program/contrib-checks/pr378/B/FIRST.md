# FIRST.md (referee B, pull request 378), written before reading the proofs of FDScale/FDTree/FDQuota and NOTES.md

Read so far: C4.38 §2 (full-heads NOTES lines 79 to 278), the assignments paragraph on 378, the definitions
`param`, `minBase`, `level` and the statement of `population` (their header lines only), and the statements of
376 that they use (PCLevel structures, `Budget`, `selected`, `pairs`, `advance`, `next_family`, `next_count`,
`grow`, `tags`, `roots`, `start_family`, `start_count`), plus `threshold` (FMRecord) and `power` (CUPowers).

## What the record's text asks for (C4.38 §2.4, last paragraph)

"Starting from §2.2 we obtain ≫_T b^T clean long cells at depth T, since at each of the fixed number of steps the
total number of exceptional parents is o(b^j), even if all of them were clean." Quantifiers: for every fixed T,
there are c(T) > 0 and b₀(T) such that for every integer b ≥ b₀(T) and every alphabet omitting at most 3b/10
letters, the number of clean long cells at depth T is ≥ c(T)·b^T. The induction step: each non-exceptional
clean long parent has ≥ 0.005b clean long children; the exceptional parents number o(b^j); hence
N(j+1) ≥ (N(j) − o(b^j))·0.005b. Piece of the record NOT in this step: what "clean" means (digits of t², t³
distinct from each other and from D), length ≥ b^(−T)/6, the measure statement.

## My own derivation of the Lean form, from 376's statements as given

Take T := param n = max(60000, 20^(n−1)) fixed by n. One orientation q from `start_count` (it depends on b, D
only). Induction on j from 1 to n with B_j = b^j:
- j = 1: `start_count` gives Family q b 1 (roots) and #roots ≥ b/200. Need quota(b,1) = b/200:
  b/(2·200) + b/400 = b/400 + b/400 = b/200. Exact.
- j → j+1 (1 ≤ j < n): `grow` with B = b^j, T = param n needs Budget T b (b^j) j D:
  60000 ≤ T (max); (32T⁴)⁵ ≤ b (minBase); b ≤ b^j (j ≥ 1, b ≥ 1); #D ≤ 3b/10 (hypothesis);
  1000(1000 + 4j) ≤ b (j < n and minBase). Gives Family q (b·b^j) (j+1) (advance q (b^j) b D (level j)),
  and b·b^j = b^(j+1) (commutation needed in Lean), and level(j+1) = advance q (b^j) b D (level j) by the
  definition (j+1 = j'+2 with j' = j−1, b^(j'+1) = b^j).
- Count: with m = #level j ≥ quota(j) and T² ≥ 400^j:
  (m − b^j/(2T²))·b/200 ≥ (b^j/(2·200^j) + b^j/400^j − b^j/(2·400^j))·b/200
  = b^(j+1)/(2·200^(j+1)) + b^(j+1)/400^(j+1) = quota(j+1). Equality in the tight case m = quota(j),
  T² = 400^j. T² ≥ 400^j for every j ≤ n−1 since T ≥ 20^(n−1).
- So the statement I expect: for every n, every natural b ≥ minBase n, every finite D with #D ≤ 3b/10, there is
  q ∈ {3/2, 2/3} with, for all 1 ≤ j ≤ n, level j a Family at scale b^j, depth j, with ≥ quota(b, j) nodes.
  My own constants: nothing smaller than 1/(2·200^n)+1/400^n follows from grow's loss B/(2T²) unless T grows
  with n; T ≥ 20^(n−1) is exactly what keeps the loss b^j/(2T²) below half of the second term.

## What would refute it, tests

- An arithmetic failure in the recurrence (e.g. quota with 400^j replaced by something larger), a Budget field
  not met at some transition (history at j = n−1 with b = minBase n; b ≤ b^j at j = 1), minBase below the real
  threshold (it must dominate 4.9·10^69 = threshold: (700·10^32)² exactly), or the scale b·B vs B·b.
- Small exact tests: the recurrence with rationals at the tight boundary, j = 1..40; a small-T control where
  B/(2T²) swallows the count (T² < 400^j); the sizes of minBase at n = 1, 2, 5, 10, and at depth ≈ 80,000.
- A toy instance of the level recursion with abstract Ready/children to test that `previous`/`original`
  recover the actual tree (injective fast label ⇒ distinct nodes).

## Where I expect it to be weakest

Not in the arithmetic (it is a clean induction over given statements) but in what is not there: the nodes are
abstract `Node`s with a history H of the right size; nothing says H holds the digits of t², t³ at the points of
the span, that the 2j digits are distinct (clean) and avoid D, or any measure. The constant is 1/(2·200^n) per
b^n, not the record's 0.005^n; minBase is astronomically large already at n = 1 (the (32T⁴)⁵ term with T =
60000 is about 10^103) and grows by about 26 digits per depth.
