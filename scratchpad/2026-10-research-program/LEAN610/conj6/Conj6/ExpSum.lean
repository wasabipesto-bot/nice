import WeylTop
import DigitSumCore.Dist

/-!
# `Conj6.ExpSum`: exponential sums with rational coefficients (BLUEPRINT-6 §4 D2, §5.6; replaces PROOF §3)

Milestone S1. Proved at S0 (copied from `scratch-6/Scratch6/{Defs2,Try1,Try2}.lean`): `int_of_dist_lt`,
`weyl3_eq`, `weyl2_eq`, `inv3`, `inv2`, `es_stage1`. The constants `2 ^ 80`, `2 ^ 68`, … are kept literal,
with `set_option linter.constructorNameAsVariable false in` and `set_option maxRecDepth 20000 in` before
each theorem that mentions them in ℝ (blueprint §5, conventions; Appendix A).
-/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Conj6

theorem sum_classes (F : ℕ → ℂ) (X Q : ℕ) (hQ : 0 < Q) :
    ∑ x ∈ range X, F x = ∑ r ∈ range Q, ∑ y ∈ range ((X + Q - 1 - r) / Q), F (Q * y + r) := sorry

theorem exists_class (F : ℕ → ℂ) (X Q : ℕ) (hQ : 0 < Q) (hQX : Q ≤ X) (δ : ℝ) (hδ : 0 < δ)
    (hS : δ * X ≤ ‖∑ x ∈ range X, F x‖) :
    ∃ r < Q, ∃ Y : ℕ, 1 ≤ Y ∧ (X : ℝ) ≤ 2 * Q * Y ∧ δ * Y ≤ ‖∑ y ∈ range Y, F (Q * y + r)‖ := sorry

theorem int_of_dist_lt (x : ℝ) (M : ℕ) (hM : 0 < M) (h : ∃ z : ℤ, x * M = z)
    (hd : distInt x < 1 / (M : ℝ)) : ∃ z : ℤ, x = z := by
  by_contra hnot
  exact absurd (DigitSum.distInt_rat_ge x M hM h hnot) (not_le.2 hd)

theorem weyl3_eq (γ : ℕ → ℝ) (X : ℕ) :
    weyl 3 γ X = ∑ x ∈ range X, ee (γ 0 + γ 1 * x + γ 2 * (x : ℝ) ^ 2 + γ 3 * (x : ℝ) ^ 3) := by
  unfold weyl
  refine Finset.sum_congr rfl (fun m _ => ?_)
  congr 1
  simp [Finset.sum_range_succ]

theorem weyl2_eq (γ : ℕ → ℝ) (X : ℕ) :
    weyl 2 γ X = ∑ x ∈ range X, ee (γ 0 + γ 1 * x + γ 2 * (x : ℝ) ^ 2) := by
  unfold weyl
  refine Finset.sum_congr rfl (fun m _ => ?_)
  congr 1
  simp [Finset.sum_range_succ]

set_option linter.constructorNameAsVariable false in
/-- `WeylTop.invTop` at `d = 3` with the exponents `(31, 10, 74, 26)` -/
theorem inv3 (γ : ℕ → ℝ) (M : ℕ) (hM : 1 ≤ M) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (h : δ * M ≤ ‖weyl 3 γ M‖) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ 31 * δ⁻¹ ^ 10 ∧
      distInt (Q * γ 3) ≤ 2 ^ 74 * δ⁻¹ ^ 26 * ((M : ℝ)⁻¹) ^ 3 := by
  have h3 := invTop 3 (by norm_num)
  have ht := expo_table
  have hA : expA 3 = 31 := by unfold expA; rw [ht.2.2.1]
  have hE : expE 3 = 10 := by unfold expE; rw [ht.2.2.1]
  have hC : expC 3 = 74 := by unfold expC; rw [ht.2.2.1]
  have hF : expF 3 = 26 := by unfold expF; rw [ht.2.2.1]
  rw [hA, hE, hC, hF] at h3
  exact h3 γ M hM δ hδ hδ1 h

set_option linter.constructorNameAsVariable false in
/-- `WeylTop.invTop` at `d = 2` with the exponents `(6, 2, 16, 6)` -/
theorem inv2 (γ : ℕ → ℝ) (M : ℕ) (hM : 1 ≤ M) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (h : δ * M ≤ ‖weyl 2 γ M‖) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ 6 * δ⁻¹ ^ 2 ∧
      distInt (Q * γ 2) ≤ 2 ^ 16 * δ⁻¹ ^ 6 * ((M : ℝ)⁻¹) ^ 2 := by
  have h2 := invTop 2 (by norm_num)
  have ht := expo_table
  have hA : expA 2 = 6 := by unfold expA; rw [ht.2.1]
  have hE : expE 2 = 2 := by unfold expE; rw [ht.2.1]
  have hC : expC 2 = 16 := by unfold expC; rw [ht.2.1]
  have hF : expF 2 = 6 := by unfold expF; rw [ht.2.1]
  rw [hA, hE, hC, hF] at h2
  exact h2 γ M hM δ hδ hδ1 h

set_option linter.constructorNameAsVariable false in
set_option maxRecDepth 20000 in
/-- stage 1 of the chain: the cubic coefficient -/
theorem es_stage1 (γ : ℕ → ℝ) (X : ℕ) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hS : δ * X ≤ ‖∑ x ∈ range X, ee (γ 0 + γ 1 * x + γ 2 * (x : ℝ) ^ 2 + γ 3 * (x : ℝ) ^ 3)‖)
    (M₃ : ℕ) (hM₃ : 0 < M₃) (h3 : ∃ z : ℤ, γ 3 * M₃ = z)
    (hX3 : 2 ^ 80 * δ⁻¹ ^ 26 * M₃ < (X : ℝ) ^ 3) :
    ∃ Q₃ : ℕ, 1 ≤ Q₃ ∧ (Q₃ : ℝ) ≤ 2 ^ 31 * δ⁻¹ ^ 10 ∧ ∃ z : ℤ, (Q₃ : ℝ) * γ 3 = z := by
  have hM₃' : (0 : ℝ) < M₃ := by exact_mod_cast hM₃
  have hδi : (0 : ℝ) < δ⁻¹ := inv_pos.2 hδ
  have h0 : (0 : ℝ) ≤ 2 ^ 80 * δ⁻¹ ^ 26 * M₃ :=
    mul_nonneg (mul_nonneg (by norm_num) (pow_nonneg hδi.le 26)) hM₃'.le
  have hXpos : (0 : ℝ) < (X : ℝ) ^ 3 := lt_of_le_of_lt h0 hX3
  have hX1 : 1 ≤ X := by
    rcases Nat.eq_zero_or_pos X with h0 | h0
    · rw [h0] at hXpos; norm_num at hXpos
    · exact h0
  rw [← weyl3_eq] at hS
  obtain ⟨Q, hQ1, hQle, hQd⟩ := inv3 γ X hX1 δ hδ hδ1 hS
  refine ⟨Q, hQ1, hQle, ?_⟩
  obtain ⟨z, hz⟩ := h3
  apply int_of_dist_lt (Q * γ 3) M₃ hM₃ ⟨Q * z, by push_cast; rw [← hz]; ring⟩
  refine lt_of_le_of_lt hQd ?_
  rw [lt_div_iff₀ hM₃', inv_pow (X : ℝ) 3]
  have key : (2 : ℝ) ^ 74 * δ⁻¹ ^ 26 * M₃ < (X : ℝ) ^ 3 := by
    refine lt_of_le_of_lt ?_ hX3
    have : (2 : ℝ) ^ 74 ≤ 2 ^ 80 := by norm_num
    have hp : (0 : ℝ) ≤ δ⁻¹ ^ 26 * M₃ := by positivity
    nlinarith
  calc (2 : ℝ) ^ 74 * δ⁻¹ ^ 26 * ((X : ℝ) ^ 3)⁻¹ * M₃
      = (2 ^ 74 * δ⁻¹ ^ 26 * M₃) * ((X : ℝ) ^ 3)⁻¹ := by ring
    _ < (X : ℝ) ^ 3 * ((X : ℝ) ^ 3)⁻¹ := mul_lt_mul_of_pos_right key (inv_pos.2 hXpos)
    _ = 1 := mul_inv_cancel₀ hXpos.ne'

set_option linter.constructorNameAsVariable false in
set_option maxRecDepth 20000 in
/-- stage 2 of the chain: the quadratic coefficient, for one `Q₃` that clears the cubic one -/
theorem es_stage2 (γ : ℕ → ℝ) (X : ℕ) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hS : δ * X ≤ ‖∑ x ∈ range X, ee (γ 0 + γ 1 * x + γ 2 * (x : ℝ) ^ 2 + γ 3 * (x : ℝ) ^ 3)‖)
    (Q₃ : ℕ) (hQ₃ : 1 ≤ Q₃) (hQ₃le : (Q₃ : ℝ) ≤ 2 ^ 31 * δ⁻¹ ^ 10) (hz : ∃ z : ℤ, (Q₃ : ℝ) * γ 3 = z)
    (M₂ : ℕ) (hM₂ : 0 < M₂) (h2 : ∃ z : ℤ, (Q₃ : ℝ) ^ 2 * γ 2 * M₂ = z)
    (hX2 : 2 ^ 80 * δ⁻¹ ^ 26 * M₂ < (X : ℝ) ^ 2) :
    ∃ Q' : ℕ, 1 ≤ Q' ∧ (Q' : ℝ) ≤ 2 ^ 6 * δ⁻¹ ^ 2 ∧
      ∃ z : ℤ, (Q' : ℝ) * ((Q₃ : ℝ) ^ 2 * γ 2) = z := sorry

set_option linter.constructorNameAsVariable false in
set_option maxRecDepth 20000 in
/-- stage 3 of the chain: the linear coefficient -/
theorem es_stage3 (γ : ℕ → ℝ) (X : ℕ) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hS : δ * X ≤ ‖∑ x ∈ range X, ee (γ 0 + γ 1 * x + γ 2 * (x : ℝ) ^ 2 + γ 3 * (x : ℝ) ^ 3)‖)
    (Q : ℕ) (hQ : 1 ≤ Q) (hQle : (Q : ℝ) ≤ 2 ^ 68 * δ⁻¹ ^ 22)
    (hz3 : ∃ z : ℤ, (Q : ℝ) * γ 3 = z) (hz2 : ∃ z : ℤ, (Q : ℝ) * γ 2 = z)
    (M₁ : ℕ) (hM₁ : 0 < M₁) (h1 : ∃ z : ℤ, γ 1 * M₁ = z) (hX1 : 2 ^ 80 * δ⁻¹ ^ 26 * M₁ < (X : ℝ)) :
    ∃ z : ℤ, (Q : ℝ) * γ 1 = z := sorry

set_option linter.constructorNameAsVariable false in
set_option maxRecDepth 20000 in
/-- the chain cubic → quadratic → linear for rational coefficients (departure D2) -/
theorem es_chain (γ : ℕ → ℝ) (X : ℕ) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hS : δ * X ≤ ‖∑ x ∈ range X, ee (γ 0 + γ 1 * x + γ 2 * (x : ℝ) ^ 2 + γ 3 * (x : ℝ) ^ 3)‖)
    (M₃ M₂ : ℕ) (hM₃ : 0 < M₃) (hM₂ : 0 < M₂)
    (h3 : ∃ z : ℤ, γ 3 * M₃ = z) (hX3 : 2 ^ 80 * δ⁻¹ ^ 26 * M₃ < (X : ℝ) ^ 3)
    (h2 : ∀ Q₃ : ℕ, (∃ z : ℤ, (Q₃ : ℝ) * γ 3 = z) → ∃ z : ℤ, (Q₃ : ℝ) ^ 2 * γ 2 * M₂ = z)
    (hX2 : 2 ^ 80 * δ⁻¹ ^ 26 * M₂ < (X : ℝ) ^ 2) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ 68 * δ⁻¹ ^ 22 ∧ (∃ z : ℤ, (Q : ℝ) * γ 3 = z) ∧
      (∃ z : ℤ, (Q : ℝ) * γ 2 = z) ∧
      ∀ M₁ : ℕ, 0 < M₁ → (∃ z : ℤ, γ 1 * M₁ = z) → 2 ^ 80 * δ⁻¹ ^ 26 * M₁ < (X : ℝ) →
        ∃ z : ℤ, (Q : ℝ) * γ 1 = z := sorry

end Conj6
