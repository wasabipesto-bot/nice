import DigitSumCore.Compare
import DigitSumLow.Dyadic.Level

/-!
# `CoreHypD` and the big frequencies (BLUEPRINT-T §1.6 "Why the big half must be copied", §3.4;
stage S3, milestone D2)

`CoreHypD` is `CoreHyp` with `G := ln b + 4` (field `hG` and parameter `G` dropped) and `hsmall`
replaced by the dyadic shell bound. The theorems below are copies of `DigitSumCore/Compare` lines
51–61 and 278–700 (`chi_sub`, `mid_nonsmooth`, `mid_smooth`, `mid_none`, `mid_bound`, `big_sum`, the
private `prod_le_pow_of_blocks`) for a `CoreHypD`; their proofs use only the fields that `CoreHypD`
shares with `CoreHyp`. Names carry the suffix `_dy` (the originals are in scope).
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- `CoreHyp` with `G = ln b + 4` and the dyadic small-frequency hypothesis -/
structure CoreHypD (b w D a e c f a' κ₀ K₁ K₂ Lam T₀ : ℕ) (T : ℕ → ℕ) (Esmall : ℝ) : Prop where
  hb : 10 ≤ b
  hw : 2 * D ≤ w
  hT0 : 1 ≤ T₀
  hQ : QT b a e a' T₀ ≤ b ^ K₁
  hV : VT b c f κ₀ T₀ ≤ b ^ K₂
  hD : K₁ + K₂ + 2 ≤ D
  hLam : StabIndex b K₁ Lam
  hLamD : Lam ≤ D
  hp : pT b a e a' T₀ ≤ D
  hs : sT b c f κ₀ T₀ ≤ D
  hTmono : StrictMono T
  hT : T 0 = T₀
  hsmall : ∀ J : ℕ, ∑ j ∈ range J, massD b a e c f a' κ₀ (T (j + 1)) / (T j : ℝ) ≤ Esmall

variable {b w D d a e c f a' κ₀ K₁ K₂ Lam T₀ M : ℕ} {Esmall : ℝ} {T : ℕ → ℕ}
  {P : ℤ[X]} {m₁ : ℤ}

theorem chi_sub_dy (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall)
    (PD : PolyData b w d a' κ₀ P m₁ M) (θ : ℝ) :
    chi b w P m₁ M θ - ∑ J ∈ range (b - 1), chiJ b w D P m₁ M θ J
      = ∑ h ∈ range (b ^ w), Delta b w D θ h * Zc b w P m₁ M h := sorry

theorem mid_nonsmooth_dy (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall)
    (h : ℕ) (r : ℚ) (J : ℕ) (hr : r.den ≤ b ^ K₁)
    (hα : |(h : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w)
    (hns : ¬ BSmooth b (r - xJ b J)) :
    ‖∏ i ∈ Ico D (w - D), phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - (xJ b J : ℝ))‖
      ≤ (b : ℝ) ^ (K₁ + 1) / (2 * (b : ℝ) ^ (w - 2 * D)) := sorry

theorem mid_smooth_dy (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall)
    (h : ℕ) (r : ℚ) (J : ℕ) (θ : ℝ) (hr : r.den ≤ b ^ K₁)
    (hα : |(h : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w)
    (hs : BSmooth b (r - xJ b J)) :
    ‖∏ i ∈ Ico D (w - D), phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - θ)
      - ∏ i ∈ Ico D (w - D), (phi b ((xJ b J : ℝ) - θ)
          * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - (xJ b J : ℝ)))‖
      ≤ 2 * Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D := sorry

private theorem prod_le_pow_of_blocks (f : ℕ → ℝ) (ρ : ℝ) (D L : ℕ) (hf0 : ∀ i, 0 ≤ f i)
    (hf1 : ∀ i, f i ≤ 1) (nb : ℕ)
    (hgood : ∀ k < nb, ∃ i, D + k * L ≤ i ∧ i < D + k * L + L ∧ f i ≤ ρ) :
    ∏ i ∈ Ico D (D + nb * L), f i ≤ ρ ^ nb := sorry

theorem mid_none_dy (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall)
    (h : ℕ) (r : ℚ) (θ : ℝ) (hr : r.den ≤ b ^ K₁)
    (hα : |(h : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w)
    (hnone : ∀ J < b - 1, ¬ BSmooth b (r - xJ b J)) :
    ‖∏ i ∈ Ico D (w - D), phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - θ)‖
      ≤ (24 / 25 : ℝ) ^ ((w - 2 * D) / (K₁ + 2)) := sorry

theorem mid_bound_dy (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall)
    (PD : PolyData b w d a' κ₀ P m₁ M) (θ : ℝ) (h : ℕ) (hh : h < b ^ w)
    (hZ : 1 / (T₀ : ℝ) ≤ ‖Zc b w P m₁ M h‖) :
    ‖∏ i ∈ Ico D (w - D), phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - θ)
      - ∑ J ∈ range (b - 1), ∏ i ∈ Ico D (w - D), (phi b ((xJ b J : ℝ) - θ)
          * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - (xJ b J : ℝ)))‖
      ≤ 2 * Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D
        + (24 / 25 : ℝ) ^ ((w - 2 * D) / (K₁ + 2))
        + (b : ℝ) ^ (K₁ + 2) / (b : ℝ) ^ (w - 2 * D) := sorry

theorem big_sum_dy (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall)
    (PD : PolyData b w d a' κ₀ P m₁ M) (θ : ℝ) :
    ∑ h ∈ (range (b ^ w)).filter (fun h => 1 / (T₀ : ℝ) ≤ ‖Zc b w P m₁ M h‖),
        ‖Delta b w D θ h‖ * ‖Zc b w P m₁ M h‖
      ≤ Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ (Real.log b + 4) := sorry

end DigitSum
