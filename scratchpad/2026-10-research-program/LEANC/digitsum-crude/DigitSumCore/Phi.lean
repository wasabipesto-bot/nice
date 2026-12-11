import DigitSumCore.Dist
import DigitSumCore.Fourier

/-!
# The local factor `φ₁` (BLUEPRINT §2.7, §3.4; PROOF §3, D2)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- the local factor `φ₁(t) = (1/b) Σ_{a<b} e(−at)` -/
noncomputable def phi (b : ℕ) (t : ℝ) : ℂ := (b : ℂ)⁻¹ * ∑ a ∈ range b, ee (-(a : ℝ) * t)

theorem phi_add_int (b : ℕ) (t : ℝ) (z : ℤ) : phi b (t + z) = phi b t := sorry

theorem phi_neg (b : ℕ) (t : ℝ) : phi b (-t) = starRingEnd ℂ (phi b t) := sorry

theorem norm_phi_le_one {b : ℕ} (hb : 0 < b) (t : ℝ) : ‖phi b t‖ ≤ 1 := sorry

theorem phi_zero {b : ℕ} (hb : 0 < b) : phi b 0 = 1 := sorry

theorem norm_phi_le_inv {b : ℕ} {t : ℝ} (hb : 0 < b) (ht : 0 < distInt t) :
    ‖phi b t‖ ≤ 1 / (2 * b * distInt t) := sorry

/-- Lemma 3.3 -/
theorem norm_phi_sub_le (b : ℕ) (x y : ℝ) : ‖phi b x - phi b y‖ ≤ Real.pi * b * |x - y| := sorry

/-- Lemma 3.4 -/
theorem prod_phi_pow (b D k : ℕ) (y : ℝ) :
    ∏ i ∈ range k, phi b ((b : ℝ) ^ (D + i) * y) = phi (b ^ k) ((b : ℝ) ^ D * y) := sorry

/-- Lemma 3.5 (not in Mathlib) -/
theorem norm_prod_sub_prod_le (n : ℕ) (x y : ℕ → ℂ) (hx : ∀ i < n, ‖x i‖ ≤ 1)
    (hy : ∀ i < n, ‖y i‖ ≤ 1) :
    ‖∏ i ∈ range n, x i - ∏ i ∈ range n, y i‖ ≤ ∑ i ∈ range n, ‖x i - y i‖ := sorry

/-- D2.1 -/
theorem norm_phi_le_near {b : ℕ} {t : ℝ} (hb : 2 ≤ b) (ht : distInt t ≤ 1 / b) :
    ‖phi b t‖ ≤ 1 - ((b : ℝ) - 1) ^ 3 * distInt t ^ 2 / (2 * b) := sorry

/-- D2.2 (replaces Lemma 3.2): `ρ = 24/25` -/
theorem norm_phi_le_rho {b : ℕ} {t : ℝ} (hb : 10 ≤ b) (ht : 1 / (3 * (b : ℝ)) ≤ distInt t) :
    ‖phi b t‖ ≤ 24 / 25 := sorry

/-- D2.3 (replaces Lemma 6.2) -/
theorem tau_ineq {b : ℕ} (hb : 10 ≤ b) :
    1 / (3 * (b : ℝ)) ≤ 1 / ((b : ℝ) + 1) - 1 / (b : ℝ) ^ 3 - 1 / (2 * ((b : ℝ) - 1)) := by
  have h10 : (10 : ℝ) ≤ b := by exact_mod_cast hb
  obtain ⟨k, hk0, hk⟩ : ∃ k : ℝ, 0 ≤ k ∧ (b : ℝ) = 10 + k := ⟨b - 10, by linarith, by ring⟩
  rw [hk]
  have h1 : (0 : ℝ) < 10 + k := by linarith
  have h2 : (0 : ℝ) < 10 + k + 1 := by linarith
  have h3 : (0 : ℝ) < 10 + k - 1 := by linarith
  rw [div_le_iff₀ (by positivity)]
  have : 1 / (10 + k + 1) - 1 / (10 + k) ^ 3 - 1 / (2 * (10 + k - 1))
      = (2 * (10 + k) ^ 3 * (10 + k - 1) - 2 * (10 + k + 1) * (10 + k - 1)
          - (10 + k) ^ 3 * (10 + k + 1))
        / (2 * (10 + k + 1) * (10 + k) ^ 3 * (10 + k - 1)) := by
    field_simp
  rw [this, div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
  nlinarith [mul_nonneg hk0 hk0, mul_nonneg (mul_nonneg hk0 hk0) hk0,
    mul_nonneg (mul_nonneg hk0 hk0) (mul_nonneg hk0 hk0), pow_nonneg hk0 5, pow_nonneg hk0 6]

/-- N7: seventeen blocks halve (`(24/25)^17 ≤ 1/2`) -/
theorem rho_pow : ((24 : ℝ) / 25) ^ 17 ≤ 1 / 2 := by norm_num

end DigitSum
