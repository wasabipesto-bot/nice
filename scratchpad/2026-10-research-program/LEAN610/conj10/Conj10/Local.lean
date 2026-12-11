import DigitSumCore.Envelope

/-!
# `Conj10.Local`: the local factor of the low-half indicator (BLUEPRINT-10 §6.4; PROOF §3; D4)

Milestone T3. Proved: `philow_eq`, `g10_nonneg`, `g10_le_one` (S0, from the scratch package).
This module does not import `Conj10.Weyl2` (O4): `norm_philow_sub_le` proves its use of
`‖ee u - ee v‖ ≤ 2π|u - v|` directly.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum

namespace Conj10

/-- `f_θ(a) = e(θ·[a < b/2])` -/
noncomputable def flow (b : ℕ) (θ : ℝ) (a : ℕ) : ℂ := if a < b / 2 then ee θ else 1

/-- `μ(θ) = (1 + e(θ))/2` -/
noncomputable def mu (θ : ℝ) : ℂ := (1 + ee θ) / 2

/-- `φ_θ(t) = (1/b) Σ_{a<b} f_θ(a) e(−at)` -/
noncomputable def philow (b : ℕ) (θ t : ℝ) : ℂ :=
  (b : ℂ)⁻¹ * ∑ a ∈ range b, flow b θ a * ee (-(a : ℝ) * t)

/-- the one-digit envelope: the core's envelope in base `b/2` at the digit `⌊a/2⌋` -/
noncomputable def g10 (b a : ℕ) : ℝ := env (b / 2) 0 (a / 2)

/-- D4: `φ_θ(t) = φ₁^{(b/2)}(t)·(e(θ) + e(−(b/2)t))/2` -/
theorem philow_eq {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (θ t : ℝ) :
    philow b θ t = phi (b / 2) t * ((ee θ + ee (-((b / 2 : ℕ) : ℝ) * t)) / 2) := by
  obtain ⟨n, rfl⟩ := he
  have hn : 1 ≤ n := by omega
  have h2 : 2 * n / 2 = n := by omega
  rw [h2]
  unfold philow phi
  rw [two_mul, Finset.sum_range_add]
  have hA : ∑ a ∈ range n, flow (n + n) θ a * ee (-(a : ℝ) * t)
      = ee θ * ∑ a ∈ range n, ee (-(a : ℝ) * t) := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun a ha => ?_
    have : a < (n + n) / 2 := by have := Finset.mem_range.1 ha; omega
    simp [flow, this]
  have hB : ∑ a ∈ range n, flow (n + n) θ (n + a) * ee (-((n + a : ℕ) : ℝ) * t)
      = ee (-(n : ℝ) * t) * ∑ a ∈ range n, ee (-(a : ℝ) * t) := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun a ha => ?_
    have : ¬ (n + a < (n + n) / 2) := by omega
    simp only [flow, this, ite_false, one_mul]
    rw [← ee_add]; congr 1; push_cast; ring
  rw [hA, hB]
  have hnC : (n : ℂ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
  generalize (∑ a ∈ range n, ee (-(a : ℝ) * t)) = S
  generalize ee (-(n : ℝ) * t) = E
  generalize ee θ = Eθ
  push_cast
  field_simp
  ring


theorem phi_eq_half {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (t : ℝ) :
    phi b t = phi (b / 2) t * ((1 + ee (-((b / 2 : ℕ) : ℝ) * t)) / 2) := by
  sorry

/-- D4, the difference -/
theorem philow_sub_eq {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (θ t : ℝ) :
    philow b θ t - mu θ * phi b t
      = phi (b / 2) t * ((ee θ - 1) * (1 - ee (-((b / 2 : ℕ) : ℝ) * t)) / 4) := by
  sorry

theorem norm_mu_le (θ : ℝ) : ‖mu θ‖ ≤ 1 := by
  sorry

theorem norm_philow_le {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (θ t : ℝ) :
    ‖philow b θ t‖ ≤ ‖phi (b / 2) t‖ := by
  sorry

theorem norm_mu_phi_le {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (θ t : ℝ) :
    ‖mu θ * phi b t‖ ≤ ‖phi (b / 2) t‖ := by
  sorry

theorem norm_philow_le_one {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (θ t : ℝ) : ‖philow b θ t‖ ≤ 1 := by
  sorry

theorem norm_mu_phi_le_one {b : ℕ} (hb : 0 < b) (θ t : ℝ) : ‖mu θ * phi b t‖ ≤ 1 := by
  sorry

theorem philow_add_int (b : ℕ) (θ t : ℝ) (z : ℤ) : philow b θ (t + z) = philow b θ t := by
  sorry

/-- Lemma 3.3 in the form used -/
theorem norm_philow_sub_le {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (θ t : ℝ) :
    ‖philow b θ t - mu θ * phi b t‖ ≤ Real.pi * b * |t| := by
  sorry

/-- Lemma 3.1, envelope -/
theorem norm_phihalf_le_g {b a : ℕ} {t : ℝ} {z : ℤ} (he : 2 ∣ b) (hb : 4 ≤ b) (ha : a < b)
    (h1 : (a : ℝ) / b ≤ t - z) (h2 : t - z < ((a : ℝ) + 1) / b) :
    ‖phi (b / 2) t‖ ≤ g10 b a := by
  sorry

theorem g10_nonneg (b a : ℕ) : 0 ≤ g10 b a := env_nonneg _ _ _

theorem g10_le_one (b a : ℕ) : g10 b a ≤ 1 := env_le_one _ _ _

theorem sum_range_two_mul (f : ℕ → ℝ) (n : ℕ) :
    ∑ a ∈ range (2 * n), f (a / 2) = 2 * ∑ a ∈ range n, f a := by
  sorry

/-- Lemma 3.1, the sum of the envelope -/
theorem sum_g10_le {b : ℕ} (he : 2 ∣ b) (hb : 4 ≤ b) :
    ∑ a ∈ range b, g10 b a ≤ 2 * (Real.log b + 4) := by
  sorry

/-- Lemma 3.2 with `ρ = 24/25`, from the core in base `b/2` -/
theorem norm_phihalf_le_rho {b : ℕ} {t : ℝ} (he : 2 ∣ b) (hb : 20 ≤ b)
    (ht : 1 / ((b : ℝ) + 1) - 1 / (b : ℝ) ^ 3 ≤ distInt t) : ‖phi (b / 2) t‖ ≤ 24 / 25 := by
  sorry

end Conj10
