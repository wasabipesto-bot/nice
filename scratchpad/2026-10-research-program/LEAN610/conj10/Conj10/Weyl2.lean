import WeylTop
import DigitSumCore.Dist
import DigitSumCore.Fourier

/-!
# `Conj10.Weyl2`: the two top coefficients of a cubic Weyl sum (BLUEPRINT-10 §6.3; PROOF §4; D3)

Milestone T1. Proved: `abel_bound`, `periodic_fourier` (S0, from the scratch package).
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum

namespace Conj10

/-- the conclusion of the two-coefficient inverse theorem (degree 3) with exponents `(a, e, c, f)` -/
def InvTwo (a e c f : ℕ) : Prop :=
  ∀ (γ : ℕ → ℝ) (M : ℕ), 1 ≤ M → ∀ δ : ℝ, 0 < δ → δ ≤ 1 → δ * M ≤ ‖weyl 3 γ M‖ →
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ a * δ⁻¹ ^ e ∧
      distInt (Q * γ 3) ≤ 2 ^ c * δ⁻¹ ^ f * ((M : ℝ)⁻¹) ^ 3 ∧
      distInt (Q * γ 2) ≤ 2 ^ c * δ⁻¹ ^ f * ((M : ℝ)⁻¹) ^ 2

/-- restated from the core's private lemma in `Phi.lean` (O4) -/
theorem norm_ee_sub_le (u v : ℝ) : ‖ee u - ee v‖ ≤ 2 * Real.pi * |u - v| := by
  sorry

theorem distInt_nat_mul_le (n : ℕ) (x : ℝ) : distInt (n * x) ≤ n * distInt x := by
  sorry

/-- Abel summation (Lemma 4.3) -/
theorem abel_bound (x y : ℕ → ℂ) (n : ℕ) (X V : ℝ) (hX : ∀ U ≤ n, ‖∑ u ∈ range U, x u‖ ≤ X)
    (hy : ∀ u, ‖y u‖ ≤ 1) (hV : ∑ u ∈ range (n - 1), ‖y (u + 1) - y u‖ ≤ V) :
    ‖∑ u ∈ range n, y u * x u‖ ≤ X * (1 + V) := by
  have hX0 : 0 ≤ X := by simpa using hX 0 (Nat.zero_le n)
  have h := Finset.sum_range_by_parts y x n
  simp only [smul_eq_mul] at h
  rw [h]
  have h1 : ‖y (n - 1) * ∑ i ∈ range n, x i‖ ≤ X := by
    rw [norm_mul]
    calc ‖y (n - 1)‖ * ‖∑ i ∈ range n, x i‖ ≤ 1 * X :=
          mul_le_mul (hy _) (hX n le_rfl) (norm_nonneg _) zero_le_one
      _ = X := one_mul X
  have h2 : ‖∑ i ∈ range (n - 1), (y (i + 1) - y i) * ∑ j ∈ range (i + 1), x j‖ ≤ X * V := by
    calc ‖∑ i ∈ range (n - 1), (y (i + 1) - y i) * ∑ j ∈ range (i + 1), x j‖
        ≤ ∑ i ∈ range (n - 1), ‖(y (i + 1) - y i) * ∑ j ∈ range (i + 1), x j‖ := norm_sum_le _ _
      _ ≤ ∑ i ∈ range (n - 1), ‖y (i + 1) - y i‖ * X := by
          refine Finset.sum_le_sum fun i hi => ?_
          rw [norm_mul]
          exact mul_le_mul_of_nonneg_left
            (hX (i + 1) (by have := Finset.mem_range.1 hi; omega)) (norm_nonneg _)
      _ = (∑ i ∈ range (n - 1), ‖y (i + 1) - y i‖) * X := by rw [Finset.sum_mul]
      _ ≤ V * X := mul_le_mul_of_nonneg_right hV hX0
      _ = X * V := mul_comm _ _
  calc ‖y (n - 1) * ∑ i ∈ range n, x i
        - ∑ i ∈ range (n - 1), (y (i + 1) - y i) * ∑ j ∈ range (i + 1), x j‖
      ≤ ‖y (n - 1) * ∑ i ∈ range n, x i‖
        + ‖∑ i ∈ range (n - 1), (y (i + 1) - y i) * ∑ j ∈ range (i + 1), x j‖ := norm_sub_le _ _
    _ ≤ X + X * V := add_le_add h1 h2
    _ = X * (1 + V) := by ring

/-- a `Q`-periodic function is a combination of `Q` additive characters with coefficients `≤ 1` -/
theorem periodic_fourier (Q : ℕ) (hQ : 0 < Q) (f : ℕ → ℂ) (hper : ∀ m, f m = f (m % Q))
    (hf : ∀ m, ‖f m‖ ≤ 1) :
    ∃ c : ℕ → ℂ, (∀ l, ‖c l‖ ≤ 1) ∧
      ∀ m : ℕ, f m = ∑ l ∈ range Q, c l * ee ((l : ℝ) * m / Q) := by
  have hQC : (Q : ℂ) ≠ 0 := by exact_mod_cast hQ.ne'
  have hQR : (0 : ℝ) < Q := by exact_mod_cast hQ
  refine ⟨fun l => (Q : ℂ)⁻¹ * ∑ v ∈ range Q, f v * ee (-((l : ℝ) * v / Q)), fun l => ?_, fun m => ?_⟩
  · rw [norm_mul, norm_inv, Complex.norm_natCast]
    have hs : ‖∑ v ∈ range Q, f v * ee (-((l : ℝ) * v / Q))‖ ≤ Q := by
      calc ‖∑ v ∈ range Q, f v * ee (-((l : ℝ) * v / Q))‖
          ≤ ∑ v ∈ range Q, ‖f v * ee (-((l : ℝ) * v / Q))‖ := norm_sum_le _ _
        _ ≤ ∑ v ∈ range Q, (1 : ℝ) := Finset.sum_le_sum fun v _ => by
            rw [norm_mul, norm_ee, mul_one]; exact hf v
        _ = Q := by simp
    calc (Q : ℝ)⁻¹ * ‖∑ v ∈ range Q, f v * ee (-((l : ℝ) * v / Q))‖ ≤ (Q : ℝ)⁻¹ * Q :=
          mul_le_mul_of_nonneg_left hs (inv_nonneg.2 hQR.le)
      _ = 1 := inv_mul_cancel₀ hQR.ne'
  · have key : ∀ v ∈ range Q, ∑ l ∈ range Q, ee (-((l : ℝ) * v / Q)) * ee ((l : ℝ) * m / Q)
        = if v = m % Q then (Q : ℂ) else 0 := by
      intro v hv
      have hv' := Finset.mem_range.1 hv
      have h1 : ∀ l ∈ range Q, ee (-((l : ℝ) * v / Q)) * ee ((l : ℝ) * m / Q)
          = ee ((l : ℝ) * (((m : ℤ) - (v : ℤ) : ℤ) : ℝ) / Q) := by
        intro l _
        rw [← ee_add]; congr 1; push_cast; ring
      rw [Finset.sum_congr rfl h1, sum_ee_div Q hQ ((m : ℤ) - v)]
      have hiff : ((Q : ℤ) ∣ (m : ℤ) - v) ↔ v = m % Q := by
        constructor
        · intro h
          have h2 : v % Q = m % Q := Nat.modEq_iff_dvd.2 h
          rw [Nat.mod_eq_of_lt hv'] at h2; exact h2
        · intro h
          have h2 : v ≡ m [MOD Q] := by
            show v % Q = m % Q
            rw [h, Nat.mod_mod]
          exact Nat.modEq_iff_dvd.1 h2
      simp only [hiff]
    symm
    calc ∑ l ∈ range Q, ((Q : ℂ)⁻¹ * ∑ v ∈ range Q, f v * ee (-((l : ℝ) * v / Q)))
            * ee ((l : ℝ) * m / Q)
        = (Q : ℂ)⁻¹ * ∑ l ∈ range Q, ∑ v ∈ range Q,
            f v * (ee (-((l : ℝ) * v / Q)) * ee ((l : ℝ) * m / Q)) := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun l _ => ?_
          rw [mul_assoc, Finset.sum_mul]
          congr 1
          refine Finset.sum_congr rfl fun v _ => ?_
          ring
      _ = (Q : ℂ)⁻¹ * ∑ v ∈ range Q, f v *
            ∑ l ∈ range Q, (ee (-((l : ℝ) * v / Q)) * ee ((l : ℝ) * m / Q)) := by
          rw [Finset.sum_comm]
          congr 1
          refine Finset.sum_congr rfl fun v _ => ?_
          rw [Finset.mul_sum]
      _ = (Q : ℂ)⁻¹ * ∑ v ∈ range Q, f v * (if v = m % Q then (Q : ℂ) else 0) := by
          congr 1
          refine Finset.sum_congr rfl fun v hv => ?_
          rw [key v hv]
      _ = (Q : ℂ)⁻¹ * (f (m % Q) * Q) := by
          rw [Finset.sum_eq_single (m % Q)]
          · simp
          · intro v _ hne; simp [hne]
          · intro h; exact absurd (Finset.mem_range.2 (Nat.mod_lt m hQ)) h
      _ = f (m % Q) := by field_simp
      _ = f m := (hper m).symm

theorem weyl_three_eq (γ : ℕ → ℝ) (M : ℕ) :
    weyl 3 γ M
      = ∑ m ∈ range M, ee (γ 0 + γ 1 * m + γ 2 * (m : ℝ) ^ 2 + γ 3 * (m : ℝ) ^ 3) := by
  sorry

theorem weyl_two_eq (γ : ℕ → ℝ) (c₁ : ℝ) (U : ℕ) :
    weyl 2 (fun i => if i = 1 then c₁ else γ i) U
      = ∑ m ∈ range U, ee (γ 0 + c₁ * m + γ 2 * (m : ℝ) ^ 2) := by
  sorry

theorem cube_mod_periodic (z : ℤ) (Q m : ℕ) (hQ : 0 < Q) :
    ee ((z : ℝ) * (m : ℝ) ^ 3 / Q) = ee ((z : ℝ) * ((m % Q : ℕ) : ℝ) ^ 3 / Q) := by
  sorry

/-- D3, Steps 2 and 3 -/
theorem strip_cubic (γ : ℕ → ℝ) (M Q₃ : ℕ) (hM : 1 ≤ M) (hQ : 1 ≤ Q₃) :
    ∃ l U : ℕ, l < Q₃ ∧ U ≤ M ∧
      ‖weyl 3 γ M‖ ≤ Q₃ * (1 + 2 * Real.pi * distInt (Q₃ * γ 3) * (M : ℝ) ^ 3) *
        ‖∑ m ∈ range U, ee (γ 0 + (γ 1 + (l : ℝ) / Q₃) * m + γ 2 * (m : ℝ) ^ 2)‖ := by
  sorry

/-- D3, Step 4 in the form used: a large partial quadratic sum controls `γ₂` -/
theorem quad_top (γ₀ γ₁ γ₂ : ℝ) (U M : ℕ) (hU : U ≤ M) (Y : ℝ)
    (hY : (M : ℝ) ≤ Y * ‖∑ m ∈ range U, ee (γ₀ + γ₁ * m + γ₂ * (m : ℝ) ^ 2)‖) (hM : 1 ≤ M) :
    ∃ Q₂ : ℕ, 1 ≤ Q₂ ∧ (Q₂ : ℝ) ≤ 2 ^ 6 * Y ^ 2 ∧
      distInt (Q₂ * γ₂) ≤ 2 ^ 16 * Y ^ 6 * ((M : ℝ)⁻¹) ^ 2 := by
  sorry

/-- the two-coefficient inverse theorem for cubic Weyl sums (D3) -/
theorem invTwo : InvTwo 257 84 707 232 := by
  sorry

end Conj10
