import DigitSumCore.Phi
import Conj10.Weyl2

/-!
# Ladder.Loc: the local factor of an arbitrary digit function (J1, generic part)

Skeleton S0 (BLUEPRINT-L §2.2, §6). Statements as in the blueprint; `sorry` where not yet proved.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10

namespace Ladder

/-- the local factor of a digit function `f`: `(1/b) Σ_{a<b} f(a) e(−at)` -/
noncomputable def lf (b : ℕ) (f : ℕ → ℂ) (t : ℝ) : ℂ :=
  (b : ℂ)⁻¹ * ∑ a ∈ range b, f a * ee (-(a : ℝ) * t)

/-- the mean of `f` over the digits -/
noncomputable def lmean (b : ℕ) (f : ℕ → ℂ) : ℂ := (b : ℂ)⁻¹ * ∑ a ∈ range b, f a

/-- what the comparison needs to know about a digit function `f` -/
structure Loc (b : ℕ) (f : ℕ → ℂ) (g : ℕ → ℝ) (G ρ : ℝ) : Prop where
  hf : ∀ a, ‖f a‖ ≤ 1
  g0 : ∀ a, 0 ≤ g a
  g1 : ∀ a, g a ≤ 1
  gG : ∑ a ∈ range b, g a ≤ G
  G1 : 1 ≤ G
  env : ∀ (a : ℕ) (t : ℝ) (z : ℤ), a < b → (a : ℝ) / b ≤ t - z → t - z < ((a : ℝ) + 1) / b →
    ‖lf b f t‖ ≤ g a ∧ ‖lmean b f * phi b t‖ ≤ g a
  ρ0 : 0 ≤ ρ
  rho : ∀ t : ℝ, 1 / ((b : ℝ) + 1) - 1 / (b : ℝ) ^ 3 ≤ distInt t →
    ‖lf b f t‖ ≤ ρ ∧ ‖lmean b f * phi b t‖ ≤ ρ

private theorem ee_zero₀ : ee 0 = 1 := by simpa using ee_intCast 0

theorem lf_zero (b : ℕ) (f : ℕ → ℂ) : lf b f 0 = lmean b f := by
  have key : ∀ a ∈ range b, f a * ee (-(a : ℝ) * 0) = f a := by
    intro a _; rw [mul_zero, ee_zero₀, mul_one]
  unfold lf lmean
  rw [Finset.sum_congr rfl key]

theorem lf_add_int (b : ℕ) (f : ℕ → ℂ) (t : ℝ) (z : ℤ) : lf b f (t + z) = lf b f t := by
  unfold lf
  have key : ∀ a ∈ range b, f a * ee (-(a : ℝ) * (t + z)) = f a * ee (-(a : ℝ) * t) := by
    intro a _
    rw [show -(a : ℝ) * (t + z) = -(a : ℝ) * t + ((-(a : ℤ) * z : ℤ) : ℝ) by push_cast; ring,
      ee_add, ee_intCast, mul_one]
  rw [Finset.sum_congr rfl key]

theorem norm_lf_le_one {b : ℕ} (hb : 0 < b) {f : ℕ → ℂ} (hf : ∀ a, ‖f a‖ ≤ 1) (t : ℝ) :
    ‖lf b f t‖ ≤ 1 := by
  unfold lf
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  rw [norm_mul, norm_inv, Complex.norm_natCast, inv_mul_le_iff₀ hb', mul_one]
  refine (norm_sum_le _ _).trans ?_
  calc ∑ a ∈ range b, ‖f a * ee (-(a : ℝ) * t)‖ ≤ ∑ _a ∈ range b, (1 : ℝ) :=
        Finset.sum_le_sum fun a _ => by rw [norm_mul, norm_ee, mul_one]; exact hf a
    _ = b := by simp

theorem norm_lmean_le_one {b : ℕ} (hb : 0 < b) {f : ℕ → ℂ} (hf : ∀ a, ‖f a‖ ≤ 1) :
    ‖lmean b f‖ ≤ 1 := by
  unfold lmean
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  rw [norm_mul, norm_inv, Complex.norm_natCast, inv_mul_le_iff₀ hb', mul_one]
  refine (norm_sum_le _ _).trans ?_
  calc ∑ a ∈ range b, ‖f a‖ ≤ ∑ _a ∈ range b, (1 : ℝ) := Finset.sum_le_sum fun a _ => hf a
    _ = b := by simp

theorem norm_lmean_phi_le_one {b : ℕ} (hb : 0 < b) {f : ℕ → ℂ} (hf : ∀ a, ‖f a‖ ≤ 1) (t : ℝ) :
    ‖lmean b f * phi b t‖ ≤ 1 := by
  rw [norm_mul]
  exact (mul_le_mul (norm_lmean_le_one hb hf) (norm_phi_le_one hb t) (norm_nonneg _)
    zero_le_one).trans (by norm_num)

theorem norm_lf_sub_lmean_le {b : ℕ} (hb : 0 < b) {f : ℕ → ℂ} (hf : ∀ a, ‖f a‖ ≤ 1) (t : ℝ) :
    ‖lf b f t - lmean b f‖ ≤ 2 * Real.pi * b * |t| := by
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  have e : lf b f t - lmean b f
      = (b : ℂ)⁻¹ * ∑ a ∈ range b, f a * (ee (-(a : ℝ) * t) - ee 0) := by
    have key : ∀ a ∈ range b, f a * (ee (-(a : ℝ) * t) - ee 0)
        = f a * ee (-(a : ℝ) * t) - f a := by
      intro a _; rw [ee_zero₀]; ring
    unfold lf lmean
    rw [Finset.sum_congr rfl key, Finset.sum_sub_distrib, mul_sub]
  rw [e, norm_mul, norm_inv, Complex.norm_natCast, inv_mul_le_iff₀ hb']
  refine (norm_sum_le _ _).trans ?_
  have hpi := Real.pi_pos
  calc ∑ a ∈ range b, ‖f a * (ee (-(a : ℝ) * t) - ee 0)‖
      ≤ ∑ _a ∈ range b, 2 * Real.pi * b * |t| := by
        refine Finset.sum_le_sum fun a ha => ?_
        have ha' : (a : ℝ) ≤ b := by exact_mod_cast (Finset.mem_range.1 ha).le
        rw [norm_mul]
        have h1 := norm_ee_sub_le (-(a : ℝ) * t) 0
        rw [sub_zero, abs_mul, abs_neg, Nat.abs_cast] at h1
        have h2 : (a : ℝ) * |t| ≤ b * |t| := mul_le_mul_of_nonneg_right ha' (abs_nonneg t)
        calc ‖f a‖ * ‖ee (-(a : ℝ) * t) - ee 0‖ ≤ 1 * (2 * Real.pi * ((a : ℝ) * |t|)) :=
              mul_le_mul (hf a) h1 (norm_nonneg _) zero_le_one
          _ ≤ 2 * Real.pi * b * |t| := by nlinarith
    _ = b * (2 * Real.pi * b * |t|) := by simp

/-- Lemma 3.3′ for any `f` -/
theorem norm_lf_sub_le {b : ℕ} (hb : 0 < b) {f : ℕ → ℂ} (hf : ∀ a, ‖f a‖ ≤ 1) (t : ℝ) :
    ‖lf b f t - lmean b f * phi b t‖ ≤ 3 * Real.pi * b * |t| := by
  have e : lf b f t - lmean b f * phi b t
      = (lf b f t - lmean b f) - lmean b f * (phi b t - phi b 0) := by
    rw [phi_zero hb]; ring
  rw [e]
  refine (norm_sub_le _ _).trans ?_
  have h1 := norm_lf_sub_lmean_le hb hf t
  have h2 : ‖lmean b f * (phi b t - phi b 0)‖ ≤ Real.pi * b * |t| := by
    rw [norm_mul]
    have h3 := norm_phi_sub_le b t 0
    rw [sub_zero] at h3
    calc ‖lmean b f‖ * ‖phi b t - phi b 0‖ ≤ 1 * (Real.pi * b * |t|) :=
          mul_le_mul (norm_lmean_le_one hb hf) h3 (norm_nonneg _) zero_le_one
      _ = _ := one_mul _
  linarith

end Ladder
