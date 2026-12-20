# PR 114, referee A: before reading the proof

Written after reading only the head of `half-353/PROOF.md` and C10 §0–§1 (definitions).

**Statement in my words.** For every integer k with k ≥ 353 and k ≢ 0 (mod 4), put b = 2^k. Let
I_b = {n ≥ 0 : ℓ_b(n²) + ℓ_b(n³) = b}, A_b = {n ∈ I_b : (b−1) | n² + n³}. Let S(n) = number of base-b digits of
n² and of n³ (ordinary words, leading digit included, multiplicity counted) that are < b/2. Then
#{n ∈ A_b : S(n) = b/2} ≥ 0.79·|A_b|/√b. Stronger claim made: the same inequality holds inside every residue
class r mod b−1 that A_b selects (every class with (b−1) | r² + r³ and nonempty intersection with I_b).

**What would refute it.** An explicit k ≥ 353 (4 ∤ k) where the proportion is below 0.79/√b — not computable
directly (b ≥ 2^353). In practice a refutation is: a numerical margin of the proof that fails at k = 353 (or at
some k between 353 and the old cutoff 36369), or an inequality claimed monotone in k that is not, or a constant
taken from C10 that C10 proves only for k ≥ 720 or k ≥ 36369 (C10 §0 states its error bound E_tot for k ≥ 720 and
"(B2) of §9"!). Note: P(S_mod = b/2) ≈ √(2/(πb)) = 0.7979/√b, so 0.79 leaves only ≈ 1 % relative room for all
errors at k = 353 — every error term must be ≤ ~0.0098·√(2/π)/√b relative to the main term... i.e. absolute
error ≲ 0.0079/√b ≈ 2^{-176.5}·0.0079.

**Small exact cases.** None of the theorem at k ≥ 353. Testable: the Fourier envelope (two-digit) at small k
against the exact Fourier factor; elementary inverse estimates on small instances; the shifted-binomial bounds of
C10 §8 at k = 353 exactly (binomial at b = 2^353 is too big to sum directly, but the bounds are closed-form).

**Expected weak points.** (a) Constants inherited from C10 that are only shown for large k (k ≥ 720 in C10 §0);
(b) the margin: with an error budget of about 1 % of the main term, the arc-mass bound with D = 4096 kept edge
positions and the shifted binomial shift (C10: b − 2820 with 705 = ?) must be recomputed; the shift term
16·705²/(b − 2820) is negligible at b = 2^353, fine; (c) "monotone in k" claims for quantities like
(log b)^A·b^{−θ} which decrease only beyond some k; (d) uniformity across residue classes (class sizes M,
n₁ < 4bM).
