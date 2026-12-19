# PR 100 (box-descent), referee B: statement before the proof (2026-12-19)

**Statement in my words.** For every integer m ≥ M = 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4), and every digit
1 ≤ x < m with g = gcd(m, x²) > 1, X = x³, d = gcd(m, X): IF J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉ (ends as defined in
[C12], XII15 §1) AND there exist integers Q, A, u with Q·X/g = m·A + u, gcd(A, Q) = 1, 1 ≤ Q ≤ 64, 1 ≤ |u| ≤ 300,
THEN (g, d, Q, t = |u|) lies in the table at the head of PROOF.md (row (g, d), t a positive multiple of the step,
t ≤ the listed bound at that Q; Q beyond the list length excluded), or (g, Q, t) = (4, 6, 12) (d = 4 or 8).

Note: for m > 2·64·300 the pair (Q, u) in (1) is unique for a digit (two pairs give Q₂u₁ = Q₁u₂ exactly, then
gcd(A, Q) = 1 forces Q₁ = Q₂), so "the quadruple of a digit" is well defined.

**What refutes it.** One m ≥ M (5 ∤ m, m ≢ 2 mod 4), one digit x satisfying (1) with (g, d, Q, t) outside the
table and J(x) or K(x) ≥ ⌈m/10⌉. Nothing about m < M refutes it, but long ends below M outside the table would
show the margin, not structure, does the work.

**Small exact tests.** (a) the identity U² = gB³ (U = X/g, B = x²/g) and the elimination F | L³t² + g n³Q²
on real digits; (b) the quadruples of all non-unit long ends in the complete data below 16,000,000; (c) exact
ends above M for digits built to satisfy (1) at triples just outside the table and at non-class triples inside.

**Where a proof of this shape is weakest.** The origin bound (2) replacing NB's (does the clipped inequality of
NB §4 use the origin estimate elsewhere?); the group ordering (circularity of "the preceding upper bound"); the
alias separation in §4 (a single large alias per block, uniformly in the block position); the residual equality
cases of §5 (parity sieve), where only margins, not structure, exclude the pair.
