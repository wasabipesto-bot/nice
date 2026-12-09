# Notes on PROOF-PRIMES.md (2026-12-09 06:03 UTC)

**Proved.** Theorem S₃ (with (ii), (iii)) and Corollary S₃ for every prime power b = pʲ ≥ B₀ = 2^{15598.648…}
(the least B ≥ 2 with 1164 ln(ln B + 4) ≤ ln B), same parameters and constants. Changes: W_low(A, b) := 2D +
(K₁ + 2)⌈c₁ log₂ b⌉; G := ln b + 4; "dyadic" → "denominator a power of p" (Lemma 6.3ᵖ, (c) now for all i ≥ 0);
odd-b envelope count G_* = 3 + H_{(b−3)/2} ≤ ln b + 3.31; |φ₁| ≤ 0.8287 for ‖t‖ ≥ 1/(3b), any b ≥ 64, proved directly.

**Corollary F** (fixed base, A = max(1, log_b w)) stands: S3 never uses A bounded.
Correction: FB's parenthetical for W_low(1, b) ≤ w < b needs λ = 1874(C + 1)/√w ≤ 10⁻³ added (fails at
w = W_low(1, B₀): λ = 0.074). Also "least real B₀" must read "least B₀ ≥ 2".

**Less than sure, most doubtful first.**
1. What is cited from S3/C10/C10S unchanged was audited for base-dependence only, not re-proved (e.g. Proposition
   4.5's constants, which no check reaches).
2. The audit "no other use of b = 2ᵏ" rests on one reading of S3 §§0–9 and the cited C10/C10S lemmas.
3. Parameter checks [§P, §F] are float evaluations on grids; the proofs are symbolic (§2.5, §4).
4. Sampling (b = 67, 125, 127; TV halves from w = 30 to 120) is far below B₀: sanity only.

No tool call was declined.
