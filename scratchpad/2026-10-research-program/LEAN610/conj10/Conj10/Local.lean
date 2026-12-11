import DigitSumCore.Envelope

/-!
# `Conj10.Local`: the local factor of the low-half indicator (BLUEPRINT-10 §6.4; PROOF §3; D4)

Milestone T3. Everything proved (S0: `philow_eq`, `g10_nonneg`, `g10_le_one`; T3: the rest).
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


private theorem ee_zero'' : ee 0 = 1 := by simpa using ee_intCast 0

private theorem philow_zero (b : ℕ) (t : ℝ) : philow b 0 t = phi b t := by
  unfold philow phi flow
  congr 1
  refine Finset.sum_congr rfl fun a _ => ?_
  split_ifs <;> simp [ee_zero'']

private theorem norm_one_sub_ee_le (u : ℝ) : ‖1 - ee u‖ ≤ 2 * Real.pi * |u| := by
  rw [norm_sub_rev, ee_eq]
  have := @Real.norm_exp_I_mul_ofReal_sub_one_le (2 * Real.pi * u)
  rw [Real.norm_eq_abs, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 * Real.pi)] at this
  exact this

private theorem cast_half {b : ℕ} (he : 2 ∣ b) : ((b / 2 : ℕ) : ℝ) = (b : ℝ) / 2 := by
  rw [Nat.cast_div he (by norm_num)]; norm_num

theorem phi_eq_half {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (t : ℝ) :
    phi b t = phi (b / 2) t * ((1 + ee (-((b / 2 : ℕ) : ℝ) * t)) / 2) := by
  rw [← philow_zero, philow_eq he hb, ee_zero'']

/-- D4, the difference -/
theorem philow_sub_eq {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (θ t : ℝ) :
    philow b θ t - mu θ * phi b t
      = phi (b / 2) t * ((ee θ - 1) * (1 - ee (-((b / 2 : ℕ) : ℝ) * t)) / 4) := by
  rw [philow_eq he hb, phi_eq_half he hb]
  unfold mu
  ring

theorem norm_mu_le (θ : ℝ) : ‖mu θ‖ ≤ 1 := by
  unfold mu
  rw [norm_div, show ‖(2 : ℂ)‖ = 2 by norm_num, div_le_one (by norm_num)]
  refine (norm_add_le _ _).trans ?_
  simp [norm_ee]; norm_num

theorem norm_philow_le {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (θ t : ℝ) :
    ‖philow b θ t‖ ≤ ‖phi (b / 2) t‖ := by
  rw [philow_eq he hb, norm_mul]
  refine mul_le_of_le_one_right (norm_nonneg _) ?_
  rw [norm_div, show ‖(2 : ℂ)‖ = 2 by norm_num, div_le_one (by norm_num)]
  refine (norm_add_le _ _).trans ?_
  simp [norm_ee]; norm_num

theorem norm_mu_phi_le {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (θ t : ℝ) :
    ‖mu θ * phi b t‖ ≤ ‖phi (b / 2) t‖ := by
  rw [phi_eq_half he hb, norm_mul, norm_mul]
  have h1 := norm_mu_le θ
  have h2 : ‖(1 + ee (-((b / 2 : ℕ) : ℝ) * t)) / 2‖ ≤ 1 := norm_mu_le _
  have h3 := norm_nonneg (phi (b / 2) t)
  calc _ ≤ 1 * (‖phi (b / 2) t‖ * 1) := by gcongr
    _ = _ := by ring

theorem norm_philow_le_one {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (θ t : ℝ) : ‖philow b θ t‖ ≤ 1 := by
  exact (norm_philow_le he hb θ t).trans (norm_phi_le_one (by omega) t)

theorem norm_mu_phi_le_one {b : ℕ} (hb : 0 < b) (θ t : ℝ) : ‖mu θ * phi b t‖ ≤ 1 := by
  rw [norm_mul]
  exact (mul_le_mul (norm_mu_le θ) (norm_phi_le_one hb t) (norm_nonneg _) zero_le_one).trans
    (by norm_num)

theorem philow_add_int (b : ℕ) (θ t : ℝ) (z : ℤ) : philow b θ (t + z) = philow b θ t := by
  unfold philow
  have key : ∀ a ∈ range b, flow b θ a * ee (-(a : ℝ) * (t + z)) = flow b θ a * ee (-(a : ℝ) * t) := by
    intro a _
    rw [show -(a : ℝ) * (t + z) = -(a : ℝ) * t + ((-(a : ℤ) * z : ℤ) : ℝ) by push_cast; ring, ee_add,
      ee_intCast, mul_one]
  rw [Finset.sum_congr rfl key]

/-- Lemma 3.3 in the form used -/
theorem norm_philow_sub_le {b : ℕ} (he : 2 ∣ b) (hb : 2 ≤ b) (θ t : ℝ) :
    ‖philow b θ t - mu θ * phi b t‖ ≤ Real.pi * b * |t| := by
  rw [philow_sub_eq he hb, norm_mul, norm_div, norm_mul, show ‖(4 : ℂ)‖ = 4 by norm_num]
  have hb' : (((b / 2 : ℕ)) : ℝ) ≤ b := by exact_mod_cast Nat.div_le_self b 2
  have h1 : ‖phi (b / 2) t‖ ≤ 1 := norm_phi_le_one (by omega) t
  have h2 : ‖ee θ - 1‖ ≤ 2 := (norm_sub_le _ _).trans (by simp [norm_ee]; norm_num)
  have h3 : ‖1 - ee (-((b / 2 : ℕ) : ℝ) * t)‖ ≤ 2 * Real.pi * (((b / 2 : ℕ) : ℝ) * |t|) := by
    refine (norm_one_sub_ee_le _).trans (le_of_eq ?_)
    rw [abs_mul, abs_neg, Nat.abs_cast]
  have hpi := Real.pi_pos
  calc _ ≤ 1 * (2 * (2 * Real.pi * (((b / 2 : ℕ) : ℝ) * |t|)) / 4) := by gcongr
    _ = Real.pi * ((b / 2 : ℕ) : ℝ) * |t| := by ring
    _ ≤ Real.pi * b * |t| := by gcongr

/-- Lemma 3.1, envelope -/
theorem norm_phihalf_le_g {b a : ℕ} {t : ℝ} {z : ℤ} (he : 2 ∣ b) (hb : 4 ≤ b) (ha : a < b)
    (h1 : (a : ℝ) / b ≤ t - z) (h2 : t - z < ((a : ℝ) + 1) / b) :
    ‖phi (b / 2) t‖ ≤ g10 b a := by
  have hb2 : 2 ≤ b / 2 := by omega
  have ha2 : a / 2 < b / 2 := by omega
  have hbR := cast_half he
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  have hA1 : (2 : ℝ) * ((a / 2 : ℕ) : ℝ) ≤ a := by exact_mod_cast (by omega : 2 * (a / 2) ≤ a)
  have hA2 : (a : ℝ) + 1 ≤ 2 * ((a / 2 : ℕ) : ℝ) + 2 := by
    exact_mod_cast (by omega : a + 1 ≤ 2 * (a / 2) + 2)
  have key := norm_phi_le_env (b := b / 2) (a := a / 2) (t := t) (c := 0) (z := z) hb2 ha2 ?_ ?_
  · simpa [g10] using key
  · rw [hbR]
    refine le_trans (le_of_eq ?_) (le_trans (div_le_div_of_nonneg_right hA1 hbpos.le) h1)
    field_simp
  · rw [hbR]
    refine lt_of_lt_of_le h2 (le_trans (div_le_div_of_nonneg_right hA2 hbpos.le) (le_of_eq ?_))
    field_simp

theorem g10_nonneg (b a : ℕ) : 0 ≤ g10 b a := env_nonneg _ _ _

theorem g10_le_one (b a : ℕ) : g10 b a ≤ 1 := env_le_one _ _ _

theorem sum_range_two_mul (f : ℕ → ℝ) (n : ℕ) :
    ∑ a ∈ range (2 * n), f (a / 2) = 2 * ∑ a ∈ range n, f a := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [show 2 * (n + 1) = 2 * n + 1 + 1 by ring, Finset.sum_range_succ, Finset.sum_range_succ, ih,
      Finset.sum_range_succ]
    have h1 : (2 * n + 1) / 2 = n := by omega
    have h2 : (2 * n) / 2 = n := by omega
    rw [h1, h2]; ring

/-- Lemma 3.1, the sum of the envelope -/
theorem sum_g10_le {b : ℕ} (he : 2 ∣ b) (hb : 4 ≤ b) :
    ∑ a ∈ range b, g10 b a ≤ 2 * (Real.log b + 4) := by
  obtain ⟨n, rfl⟩ := he
  have hn : 2 * n / 2 = n := by omega
  unfold g10
  rw [hn, sum_range_two_mul (env n 0) n]
  have h := sum_env_le (b := n) (by omega) 0
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hl : Real.log n ≤ Real.log ((2 * n : ℕ) : ℝ) :=
    Real.log_le_log hn0 (by push_cast; linarith)
  linarith

/-- Lemma 3.2 with `ρ = 24/25`, from the core in base `b/2` -/
theorem norm_phihalf_le_rho {b : ℕ} {t : ℝ} (he : 2 ∣ b) (hb : 20 ≤ b)
    (ht : 1 / ((b : ℝ) + 1) - 1 / (b : ℝ) ^ 3 ≤ distInt t) : ‖phi (b / 2) t‖ ≤ 24 / 25 := by
  have hb10 : 10 ≤ b / 2 := by omega
  refine norm_phi_le_rho hb10 (le_trans ?_ ht)
  rw [cast_half he]
  have hb' : (20 : ℝ) ≤ b := by exact_mod_cast hb
  obtain ⟨k, hk0, hk⟩ : ∃ k : ℝ, 0 ≤ k ∧ (b : ℝ) = 20 + k := ⟨b - 20, by linarith, by ring⟩
  rw [hk, le_sub_iff_add_le, div_add_div _ _ (by positivity) (by positivity),
    div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [pow_nonneg hk0 2, pow_nonneg hk0 3, pow_nonneg hk0 4]

end Conj10
