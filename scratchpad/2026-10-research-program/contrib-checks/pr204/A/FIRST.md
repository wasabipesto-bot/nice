# PR 204, referee A: first reading of the statement

Slip: this note was written after a first pass through the whole of `NOTES.md` (one read call returned the file
whole), not before. What follows is the statement as I fix it before the line-by-line check.

**Statement (NOTES §1).** There is p₀ such that for every prime p ≥ p₀ and every integer R with gcd(R, p) = 1,
p⁶ ≤ R ≤ p⁷: with b = pR, L = ⌊(b+3)/5⌋, s = ⌊L/2⌋, at least p^(s−1)/(2·9^s) residues η mod p^s, p ∤ η, have the
property: with y = R^s·η, the s lowest base-b digits of y² and the s lowest of y³ (2s digits, zeros included) are
pairwise distinct and all nonzero. p₀ is not given; it does not depend on R.

**Dependence.** y² mod b^s and y³ mod b^s depend only on η mod p^s (y^k ≡ 0 mod R^s, y^k ≡ (R^s η)^k mod p^s; CRT).

**What refutes it.** One admissible (p, R) with p ≥ p₀ and fewer good classes: not testable (p₀ unknown, s ≈ b/10).
A step that fails: an error term that is O(1/p) or O(1) per level and is summed over s ≈ p⁸/10 levels; a test family
that is not closed (a drift that needs a test not in the family); a Fourier estimate whose frequency range or
coprimality hypothesis fails; a count over one class replaced for a count over all.

**Plausibility.** Random-digit model: P(2s distinct nonzero among b) ≈ exp(−0.0215 b) ≈ exp(−0.215 s); claimed
fraction 1/(2p·9^s) ≈ exp(−2.197 s): far below the model, so not implausible. Structure: per level p lifts, each
fixes one new letter in each word (the offset class mod R fixed by what is below, the letter in the class moved
bijectively); surviving fraction per level ≈ λ² (λ = available fraction ≥ 3/4): ∏ ≈ exp(−0.215 s) ≫ 9^(−s).

**Small exact tests possible.** CRT words and consistency; the line identity of §3.2; the offset/continuation and
narrow-class counts; the simple-root lemma; the initial-depth exclusion count 4l+3; constants (6/13, λ ≥ 3/4).
None of them reaches the asymptotic regime (the argument needs p far beyond any computable size).

**Expected weakest points.** (e) uniformity over s levels; (f) closure of the potential over all tests; (c) the
splitting cost (exponential in i) against the Fourier gain; the next-offset conditioning.
