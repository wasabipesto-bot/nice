import DigitSumExact.Threshold
import DigitSumExact.Lambda
import DigitSumCore.Generic

/-!
# The standing inequalities and the generic hypotheses for the written parameters

BLUEPRINT §3.16 `Params`, §6.1; PROOF Lemma 7.4 (c) items 1–8, Proposition 7.5 (the small sums, D4).
Throughout `p := params d b a' κ₀ A` and `(a, e, c, f) := (expA d, expE d, expC d, expF d)`;
`T₀ = b^{m₀}`.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- `E_small` of the exact package: `6.82·b·G^{3+2a'+κ₀}·b^{−2m₀/3}`, `G = ln b + 4` (D4) -/
noncomputable def Esm (d b a' κ₀ : ℕ) (A : ℝ) : ℝ :=
  6.82 * b * (Real.log b + 4) ^ (3 + 2 * a' + κ₀) *
    (b : ℝ) ^ (-(2 * ((params d b a' κ₀ A).m₀ : ℝ)) / 3)

section items

variable {d b a' κ₀ : ℕ} {A : ℝ}

/-- Lemma 7.4 (c) 1: `Q_{T₀} ≤ b^{K₁}`, `V_{T₀} ≤ b^{K₂}` -/
theorem item1 (hd : 2 ≤ d) (hb : B0 d ≤ b) (hκ : 1 ≤ κ₀ ∧ κ₀ ≤ gE d) (hA : 1 ≤ A) :
    QT b (expA d) (expE d) a' (b ^ (params d b a' κ₀ A).m₀) ≤ b ^ (params d b a' κ₀ A).K₁ ∧
    VT b (expC d) (expF d) κ₀ (b ^ (params d b a' κ₀ A).m₀) ≤ b ^ (params d b a' κ₀ A).K₂ := sorry

/-- Lemma 7.4 (c) 2: `p₀ = 2K₁ − 1`, `s₀ ≤ K₂`, `p₀ + s₀ ≤ g·m₀ + 2a' + κ₀ + 2` -/
theorem item2 (hd : 2 ≤ d) (hb : B0 d ≤ b) (hκ : 1 ≤ κ₀ ∧ κ₀ ≤ gE d) (hA : 1 ≤ A) :
    pT b (expA d) (expE d) a' (b ^ (params d b a' κ₀ A).m₀) = 2 * (params d b a' κ₀ A).K₁ - 1 ∧
    sT b (expC d) (expF d) κ₀ (b ^ (params d b a' κ₀ A).m₀) ≤ (params d b a' κ₀ A).K₂ ∧
    pT b (expA d) (expE d) a' (b ^ (params d b a' κ₀ A).m₀)
        + sT b (expC d) (expF d) κ₀ (b ^ (params d b a' κ₀ A).m₀)
      ≤ gE d * (params d b a' κ₀ A).m₀ + 2 * a' + κ₀ + 2 := sorry

/-- Lemma 7.4 (c) 3: `p_T + s_T ≤ 3 + 2a' + κ₀ + g·log_b T` for every `T ≥ 1` -/
theorem item3 (hd : 2 ≤ d) (hb : B0 d ≤ b) (T : ℕ) (hT : 1 ≤ T) :
    ((pT b (expA d) (expE d) a' T + sT b (expC d) (expF d) κ₀ T : ℕ) : ℝ)
      ≤ 3 + 2 * a' + κ₀ + gE d * Real.logb b T := sorry

/-- Lemma 7.4 (c) 4: `p₀ ≤ D`, `s₀ ≤ D`, `p₀ + s₀ ≤ 2D ≤ w` -/
theorem item4 {w : ℕ} (hd : 2 ≤ d) (hb : B0 d ≤ b) (hκ : 1 ≤ κ₀ ∧ κ₀ ≤ gE d) (hA : 1 ≤ A)
    (hw : (params d b a' κ₀ A).Wlow ≤ w) :
    pT b (expA d) (expE d) a' (b ^ (params d b a' κ₀ A).m₀) ≤ (params d b a' κ₀ A).D ∧
    sT b (expC d) (expF d) κ₀ (b ^ (params d b a' κ₀ A).m₀) ≤ (params d b a' κ₀ A).D ∧
    pT b (expA d) (expE d) a' (b ^ (params d b a' κ₀ A).m₀)
        + sT b (expC d) (expF d) κ₀ (b ^ (params d b a' κ₀ A).m₀) ≤ 2 * (params d b a' κ₀ A).D ∧
    2 * (params d b a' κ₀ A).D ≤ w := sorry

/-- Lemma 7.4 (c) 5: `D ≥ K₁ + K₂ + 2`, `D ≥ K₂ + 4`, `D ≥ K₁ + 1`, `D ≥ ⌈λ_b K₁⌉` -/
theorem item5 (hd : 2 ≤ d) (hb : B0 d ≤ b) (hκ : 1 ≤ κ₀ ∧ κ₀ ≤ gE d) (hA : 1 ≤ A) :
    (params d b a' κ₀ A).K₁ + (params d b a' κ₀ A).K₂ + 2 ≤ (params d b a' κ₀ A).D ∧
    (params d b a' κ₀ A).K₂ + 4 ≤ (params d b a' κ₀ A).D ∧
    (params d b a' κ₀ A).K₁ + 1 ≤ (params d b a' κ₀ A).D ∧
    ⌈lam b * (params d b a' κ₀ A).K₁⌉₊ ≤ (params d b a' κ₀ A).D := sorry

/-- Lemma 7.4 (c) 6: `D − K₂ ≥ A + Y + log_b(2π)` -/
theorem item6 (hd : 2 ≤ d) (hb : B0 d ≤ b) (hκ : 1 ≤ κ₀ ∧ κ₀ ≤ gE d) (hA : 1 ≤ A) :
    A + (params d b a' κ₀ A).Y + Real.logb b (2 * Real.pi)
      ≤ ((params d b a' κ₀ A).D : ℝ) - (params d b a' κ₀ A).K₂ := sorry

/-- Lemma 7.4 (c) 7: `2m₀/3 ≥ 1.2A + (2a' + κ₀)/(3g) + 8/3` -/
theorem item7 (hd : 2 ≤ d) (hb : B0 d ≤ b) (hκ : 1 ≤ κ₀ ∧ κ₀ ≤ gE d) (hA : 1 ≤ A) :
    1.2 * A + (2 * a' + κ₀ : ℝ) / (3 * gE d) + 8 / 3 ≤ 2 * ((params d b a' κ₀ A).m₀ : ℝ) / 3 := sorry

/-- Lemma 7.4 (c) 8: `M' = w − 2D ≥ (K₁ + 2)⌈c_ρL⌉`, `⌊M'/(K₁ + 2)⌋ ≥ ⌈c_ρL⌉`, `M' ≥ K₁ + 2 + Y`,
`M' ≥ 64` -/
theorem item8 {w : ℕ} (hd : 2 ≤ d) (hb : B0 d ≤ b) (hκ : 1 ≤ κ₀ ∧ κ₀ ≤ gE d) (hA : 1 ≤ A)
    (hw : (params d b a' κ₀ A).Wlow ≤ w) :
    ((params d b a' κ₀ A).K₁ + 2) * ⌈(params d b a' κ₀ A).cρ * Real.logb 2 b⌉₊
        ≤ w - 2 * (params d b a' κ₀ A).D ∧
    ⌈(params d b a' κ₀ A).cρ * Real.logb 2 b⌉₊
        ≤ (w - 2 * (params d b a' κ₀ A).D) / ((params d b a' κ₀ A).K₁ + 2) ∧
    ((params d b a' κ₀ A).K₁ : ℝ) + 2 + (params d b a' κ₀ A).Y
        ≤ ((w - 2 * (params d b a' κ₀ A).D : ℕ) : ℝ) ∧
    64 ≤ w - 2 * (params d b a' κ₀ A).D := sorry

end items

/-- §6.1: the generic hypotheses hold for the written parameters, with `Λ = ⌈λ_b K₁⌉`,
`T₀ = b^{m₀}`, `T_j = b^{m₀}·2^j`, `G = ln b + 4`, `E_small = Esm` -/
theorem exact_coreHyp {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ}
    (h : HypB d b a' κ₀ w M A P m₁) :
    CoreHyp b w (params d b a' κ₀ A).D (expA d) (expE d) (expC d) (expF d) a' κ₀
      (params d b a' κ₀ A).K₁ (params d b a' κ₀ A).K₂ ⌈lam b * (params d b a' κ₀ A).K₁⌉₊
      (b ^ (params d b a' κ₀ A).m₀) (Real.log b + 4)
      (fun j => b ^ (params d b a' κ₀ A).m₀ * 2 ^ j) (Esm d b a' κ₀ A) := sorry

end DigitSum
