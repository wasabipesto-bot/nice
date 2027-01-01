# pr342, referee A: first notes (written 2027-01-01 18:07 UTC, before any verdict)

Order of reading, honestly stated: the five Lean files were read in one pass with their proofs (the files are
short and statements and proofs sit together); the notes, the issue, the PR text, `check.py`, `reproduce.sh`,
C4.41 NOTES §5 (lines 265 to 326), the statements `wide_lower`, `rowsNeeded`, `threshold`, `increments`,
`share` (340) and `density`, `stride`, `wide`, `good`, `lowerCount`, `input_two`, `rectangle` (338), and the
definitions `UniformTransfer.C`, `startBase`, `Redraw.cost`, `Endpoint.normalizer`. No verdict written before
these notes.

## What the record says (C4.41 §5 (3) and (8)), with quantifiers

Fixed 0 < δ ≤ 1/4, p prime large, p^(7+δ) ≤ Q ≤ p^(15/2), p ∤ Q, b = pQ, 10 | b, s = b/10, B = b^s,
M = p^(2s), N = B/((b−1)M) real. (3): ε = 1/8 − 1/(8+δ) > 0; p ≤ b^(1/8−ε); N ≥ b^((3/4+ε)s) "eventually";
"one can fix" 0 < c < 1/4, γ > 0 with 100γ < min(c, 1−4c) and 1−c+6γ < 3/4+ε; T = ⌈100/γ⌉ fixed.
(8): from the lower count c_δ·N·(7s)_(2s)/b^(2s) of rows, L = ⌊c_δ N 4^(−s)⌋ > 0 "eventually".
The quantities the record leaves implicit: which c, γ; from which s "eventually"; where b − 1 is paid.

## What a finite statement must contain

(i) explicit c(δ), γ(δ) meeting both strict inequalities for every δ in the range; (ii) an explicit threshold in
s (or b) from which N ≥ b^((3/4+ε)s) ≥ b^((1−c+6γ)s), with the factor b − 1 paid (not dropped), and no stronger
condition on Q than p^(7+δ) ≤ Q; (iii) an explicit threshold from which ⌊αN/(8·4^s)⌋ ≥ 1, no asymptotic hidden;
(iv) the link: N here is literally `density b p s` of 338 and L literally `rowsNeeded` of 340.

## What would refute it; small exact tests

- Arithmetic: 100γ ≥ min(c, 1−4c) or 1−c+6γ ≥ 3/4+ε at some δ > 0 (test exactly at δ = 1, 1/64, tiny δ,
  large δ, the crossover of min(c, 2ε) at δ = 32).
- p ≤ b^(1/8−ε) from Q ≥ p^(7+δ): the equality family p = 10^r, Q = 10^(7r+m), δ = m/r is the boundary.
- N ≥ b^((3/4+ε)s) needs εs ≥ 1 (the b−1 payment): check at the depth threshold and test the δ = 0 control
  (p = 10, Q = 10^7) where the target must FAIL by the factor b − 1, and the p = 2, Q = 130, s = 26 control.
- Floor: z ≥ 1 ⇒ ⌊z⌋ ≥ z/2 at z just above/below integers.

## Where I expect weakness

- The link: whether `grid` is definitionally `density` (casts, natural subtraction) and `rows` is `rowsNeeded`.
- Whether the analytic hypotheses of the link can hold together, and whether they are what §5 (1), (2) deliver
  (the start at depth T against the discretisation cost O(b^T/N) when s is close to T).
- Degenerate admissible inputs (p = 1; δ large, no upper limit; α tiny) — wider than the record, not wrong.
- Whether `sizes` delivers the size hypotheses of C4.96/C4.97 with d = s (d ≤ b/10 holds with equality).
