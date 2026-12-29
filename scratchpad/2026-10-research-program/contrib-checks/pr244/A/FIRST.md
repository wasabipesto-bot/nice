# FIRST.md, referee A, pull request 244 (written 2026-12-29 07:28 UTC, before reading the contribution's proofs)

Sources read for this page: C4.36 §5.1 (`offset-words/NOTES.md` lines 384-444), the Lean definitions of C4.50
(`narrow-words/`: `words`, `residue`, `fits`, `digit`, `hits`, `meets`, `clean`, `Tests`, `Windows`,
`unique_offset`, `completion`, `fibres`, `product_loss`), and the claim as the assignment restates it.

## The statement, in my words, with quantifiers

For all naturals p, R with 0 < p, 0 < R, gcd(p, R) = 1, b = pR, every n ≥ 0, all residues A, B (classes of words
of length n + 1 modulo R^(n+1): W_A = {x < b^(n+1) : x ≡ A mod R^(n+1)}, same for B), every finite alphabet S,
every finite F, every z < b with z ∈ S ∩ F: let H = #{(x, y) ∈ W_A × W_B : digit_n(x) = z; the 2(n + 1) digits
digit_0..n(x), digit_0..n(y) pairwise distinct and all in S; no digit_i(x), digit_i(y) with i < n in F}.
Let X = W_R(residue(A, z mod R)) (narrow prefixes of length n), Y = W_1(B mod R^n) (ordinary prefixes),
X', Y' the internally distinct prefixes with all n digits in S, a = |X'|·|Y'|, G = #{(u, v) ∈ X' × Y' : clean_F}.
Claims: H = Σ_{(u,v) ∈ G} #{d < b : d ∈ S, d ∉ digits(u) ∪ digits(v) ∪ {z}, u... v + b^n d ∈ W_B}; with bins
L ≤ #{d ∈ S, d < b, d ≡ s mod R} ≤ U for all s < R and L ≤ p: G·L ≤ H + G·(2n + 1), H ≤ G·U; under
Windows p R n k t: a·L ≤ H + (n² + 5n|F| + 2n + 1)·|X|·|Y|, H ≤ a·U; and the same with the slots exchanged.

## What would refute it

- A pair (u, v) ∈ G for which the number of admissible second last digits is below L − (2n + 1) (e.g. if the
  blocked set could have more than 2n + 1 letters in the bin, or if z were not counted as blocked).
- A mismatch of the bijection: the completion of v constrained modulo R^n instead of R^(n+1), so that the bin of
  the second last digit is not unique; or digit_n(x) = z not forcing u ∈ X (z mod R not the prescribed offset).
- `product_loss` instantiated with the narrow constant on the wrong side (C = 4 for X, D = 1 for Y gives
  n²·1 + n|F|·5, as claimed; swapping would give 4n² + 5n|F|).
- z ∉ F: then a prefix could contain z and the full word would repeat z; H would differ from the G-sum.

## Small exact tests

n = 0 (empty prefixes, X = W_R of length 0 is {0} or empty depending on the residue); R = 1 (every class is the
whole range); composite R (R = 4, 6); equal and unequal last offsets z mod R vs the second word's offset; S
without 0; |F| > n; an empty X' (a = 0, both sides zero); L < U; outside hypotheses gcd(p, R) > 1, z ∉ S,
z ∈ S ∖ F, Windows false (n = 0 always fails `enough`: 2R ≤ 1).

## Where I expect a proof of this shape to be weakest

1. The event: does it match the reference-side event of (5)? The record's (5) is a statement about the draw law
   at the last pair (density × reference probability × the draw's conditional (pλ)^(−1)). H counts full pairs
   with the second last letter required legal, so it carries a factor ≈ pλ for the second letter that the draw's
   conditional law removes; the count is a reference count, and the passage to (5) needs the density
   λ^(−2n)(1 + O(D + 1/p)), the offset mass, and the division of H by the number of legal second letters.
2. Scale of the loss: (n² + 5n|F| + 2n + 1)·|X|·|Y| against H ≈ λ^(2n+1)·p·|X||Y|: at n = 800 this needs
   p ≫ n²·λ^(−2n−1) ≈ 10^6·(4/3)^1601, i.e. p of order 10^206 or more for content.
3. `full_hit`'s "Windows at n with M = R^(n+1)" and z: the narrow class prescribed by z must be the one
   `residue p R n A (z % R)` produces; natural subtraction in `shift` is fine (C4.50 checked).
4. The second last digit in F is allowed; the record's "avoidance of a further fixed set" applies to the first n
   pairs only, so this matches; but the second last digit = z must be excluded by distinctness.
