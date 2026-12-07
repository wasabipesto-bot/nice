# C10S notes (2026-12-07 05:58 UTC)

**Proved** (PROOF.md §0): for b = 2ᵏ, k ≥ 36369, 4 ∤ k,
|P(Σ = b(b−1)/2)/((b−1)U_b(b(b−1)/2)) − 1| ≤ 1.2·10⁷/b; for every even b ≥ 64,
√(6/(πb))(1 − 1/b)(1 − 0.21/b) ≤ (b−1)U_b(centre) ≤ √(6/(πb))(1 + 0.21/b). Bonuses: (i) sup over the window of
|χ − χ_mod| ≤ C10's E_tot ≤ 376b^{−1.987}; (ii) off-centre, |s − centre| ≤ Cb^{3/2}, C ≤ √(ln b)/5: error
≤ 3.4·10⁴(C+1)/√b; (iii) remarks only.

**Against the sketch.** All as sketched. The envelope is not just "shifted": φ_θ and μφ₁ need one envelope g′
covering both (one cell of slack); G′ ≤ ln b + 4.31, below C10's G_b, so k₀, D, K₁, K₂ stay C10's. Lemma 6.2′
holds for any τ ≤ 1/(b+1) (sharp: r = 1/(b+1)); (τ) needs b ≥ 128 (fails at 64). The inversion uses a uniform
explicit local CLT (Lemma U: error 0.2001/N + exponentially small; true constant 0.15) for both averages, instead of
a separate shift lemma. The constant 1.2·10⁷ = 1.5E² comes from the arbitrary edge law.

**Less than sure, most doubtful first.**
1. 7.1′/7.2′ reuse C10 §7 "verbatim" with g′ for g; I re-derived but did not re-check every C10 exponent.
2. Lemma U step (b): the ζ-series bounds for log D (checked on grids, not symbolically).
3. (ii)'s bookkeeping with δ = 10^{−10940}-type slack (checked in floating point only).
4. The remark (iii) on non-power-of-two bases (K log₂ b) is unverified.
