import DigitSumCore.Uniform
import DigitSumExact.Defs

/-!
# The kernel 𝒟 and `U_N` as an integral (BLUEPRINT §3.16 `LLT.Kernel`, D8; PROOF Lemma 8.1 (a), (b))

`Defs` is imported for `cen` (c_N); BLUEPRINT §1.3 lists only `Core.Uniform`.

`U_eq_integral` is proved without any complex integral: `Dker_pow_mul_cos` is the pointwise identity
`𝒟(θ)^N cos(2πθ(z − c_N)) = Σ_y U_N(y) cos(2πθ(y − z))` (real part of `U_char`), and the integral of a
finite sum of cosines is computed term by term. D8 (the two bounds for log 𝒟) through Euler's product:
`Dker_tendsto`, `rho_le`, `rho_ge`.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- `𝒟(θ) = sin(πbθ)/(b·sin(πθ))`, `𝒟(0) = 1` -/
noncomputable def Dker (b : ℕ) (θ : ℝ) : ℝ :=
  if θ = 0 then 1 else Real.sin (Real.pi * b * θ) / (b * Real.sin (Real.pi * θ))

theorem ee_half_sub (t : ℝ) :
    ee (t / 2) - ee (-(t / 2)) = 2 * Complex.I * (Real.sin (Real.pi * t) : ℂ) := by
  unfold ee
  rw [Complex.ofReal_sin, Complex.sin]
  push_cast
  have h1 : 2 * (Real.pi : ℂ) * Complex.I * ((t : ℂ) / 2) = (Real.pi * t) * Complex.I := by ring
  have h2 : 2 * (Real.pi : ℂ) * Complex.I * (-((t : ℂ) / 2)) = -((Real.pi * t) * Complex.I) := by ring
  rw [h1, h2]
  have h3 : -((Real.pi : ℂ) * t) * Complex.I = -((Real.pi * t) * Complex.I) := by ring
  rw [h3]
  ring_nf; rw [Complex.I_sq]; ring

theorem ee_sub_one (t : ℝ) : ee t - 1 = ee (t / 2) * (2 * Complex.I * (Real.sin (Real.pi * t) : ℂ)) := by
  rw [← ee_half_sub, mul_sub, ← ee_add, ← ee_add]
  have : ee (t / 2 + -(t / 2)) = 1 := by simpa using ee_intCast 0
  rw [this]; congr 2; ring

theorem ee_natMul (n : ℕ) (t : ℝ) : ee (n * t) = ee t ^ n := by
  unfold ee; rw [← Complex.exp_nat_mul]; congr 1; push_cast; ring

theorem ee_ne_zero (t : ℝ) : ee t ≠ 0 := by
  unfold ee; exact Complex.exp_ne_zero _

theorem sin_pi_ne_zero {θ : ℝ} (h0 : θ ≠ 0) (h1 : |θ| < 1) : Real.sin (Real.pi * θ) ≠ 0 := by
  rcases lt_or_gt_of_ne h0 with h | h
  · have : 0 < Real.sin (Real.pi * -θ) :=
      Real.sin_pos_of_pos_of_lt_pi (by nlinarith [Real.pi_pos])
        (by have := abs_lt.mp h1; nlinarith [Real.pi_pos])
    rw [mul_neg, Real.sin_neg] at this; linarith
  · exact (Real.sin_pos_of_pos_of_lt_pi (by positivity)
      (by have := abs_lt.mp h1; nlinarith [Real.pi_pos])).ne'

/-- 8.1 (a): `φ₁(−θ) = e(θ(b − 1)/2)·𝒟(θ)` for `|θ| ≤ 1/2` -/
theorem phi_eq_Dker {b : ℕ} (hb : 0 < b) {θ : ℝ} (hθ : |θ| ≤ 1 / 2) :
    phi b (-θ) = ee (θ * ((b : ℝ) - 1) / 2) * (Dker b θ : ℂ) := by
  by_cases h0 : θ = 0
  · subst h0; simp [Dker, phi_zero hb]; simpa using (ee_intCast 0).symm
  have hs : Real.sin (Real.pi * θ) ≠ 0 := sin_pi_ne_zero h0 (by linarith)
  have hS : ∑ a ∈ range b, ee (-(a : ℝ) * -θ) = ∑ a ∈ range b, ee θ ^ a := by
    refine sum_congr rfl fun a _ => ?_
    rw [← ee_natMul]; congr 1; ring
  have hg := geom_sum_mul (ee θ) b
  rw [← ee_natMul, ee_sub_one, ee_sub_one] at hg
  have hsplit : ee ((b : ℝ) * θ / 2) = ee (θ * ((b : ℝ) - 1) / 2) * ee (θ / 2) := by
    rw [← ee_add]; congr 1; ring
  rw [hsplit] at hg
  have key : (∑ a ∈ range b, ee θ ^ a) * (Real.sin (Real.pi * θ) : ℂ)
      = ee (θ * ((b : ℝ) - 1) / 2) * (Real.sin (Real.pi * b * θ) : ℂ) := by
    have hne : ee (θ / 2) * (2 * Complex.I) ≠ 0 :=
      mul_ne_zero (ee_ne_zero _) (by simp [Complex.I_ne_zero])
    have : Real.pi * (b * θ) = Real.pi * b * θ := by ring
    rw [this] at hg
    apply mul_left_cancel₀ hne
    linear_combination hg
  unfold phi
  rw [hS]; simp only [Dker, h0, ↓reduceIte]
  have hb' : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have hs' : (Real.sin (Real.pi * θ) : ℂ) ≠ 0 := by exact_mod_cast hs
  rw [Complex.ofReal_div, Complex.ofReal_mul, Complex.ofReal_natCast]
  have hS2 : ∑ a ∈ range b, ee θ ^ a = ee (θ * ((b : ℝ) - 1) / 2) * (Real.sin (Real.pi * b * θ) : ℂ)
      * (Real.sin (Real.pi * θ) : ℂ)⁻¹ := by
    rw [← key, mul_assoc, mul_inv_cancel₀ hs', mul_one]
  rw [hS2]; ring


theorem ee_re (t : ℝ) : (ee t).re = Real.cos (2 * Real.pi * t) := by
  rw [ee_eq, mul_comm, Complex.exp_ofReal_mul_I_re]

/-- the pointwise Fourier identity behind `U_eq_integral` -/
theorem Dker_pow_mul_cos {b : ℕ} (hb : 0 < b) (N : ℕ) {θ : ℝ} (hθ : |θ| ≤ 1 / 2) (z : ℝ) :
    Dker b θ ^ N * Real.cos (2 * Real.pi * θ * (z - cen b N))
      = ∑ y ∈ Icc 0 (N * ((b : ℤ) - 1)), U b N y * Real.cos (2 * Real.pi * θ * ((y : ℝ) - z)) := by
  have h := U_char hb N θ
  rw [phi_eq_Dker hb hθ, mul_pow, ← ee_natMul] at h
  have hc : (N : ℝ) * (θ * ((b : ℝ) - 1) / 2) = θ * cen b N := by unfold cen; ring
  rw [hc] at h
  have hC : ((Dker b θ ^ N : ℝ) : ℂ) * ee (-(θ * (z - cen b N)))
      = ∑ y ∈ Icc 0 (N * ((b : ℤ) - 1)), (U b N y : ℂ) * ee (θ * ((y : ℝ) - z)) := by
    have e1 : ee (-(θ * (z - cen b N))) = ee (-(θ * z)) * ee (θ * cen b N) := by
      rw [← ee_add]; congr 1; ring
    rw [e1]
    have e2 : ((Dker b θ ^ N : ℝ) : ℂ) * (ee (-(θ * z)) * ee (θ * cen b N))
        = ee (-(θ * z)) * (ee (θ * cen b N) * (Dker b θ : ℂ) ^ N) := by push_cast; ring
    rw [e2, h, Finset.mul_sum]
    refine sum_congr rfl fun y _ => ?_
    have e3 : ee (θ * ((y : ℝ) - z)) = ee (-(θ * z)) * ee (θ * y) := by
      rw [← ee_add]; congr 1; ring
    rw [e3]; ring
  have := congrArg Complex.re hC
  rw [Complex.re_ofReal_mul, ee_re, Complex.re_sum] at this
  simp only [Complex.re_ofReal_mul, ee_re] at this
  rw [show 2 * Real.pi * -(θ * (z - cen b N)) = -(2 * Real.pi * θ * (z - cen b N)) by ring,
    Real.cos_neg] at this
  rw [this]
  refine sum_congr rfl fun y _ => ?_
  congr 2; ring

theorem integral_cos_int (k : ℤ) :
    ∫ θ in (-1 / 2 : ℝ)..(1 / 2), Real.cos (2 * Real.pi * θ * k) = if k = 0 then 1 else 0 := by
  split_ifs with hk
  · subst hk; simp; norm_num
  · have hc : (2 * Real.pi * k : ℝ) ≠ 0 := by
      have : (k : ℝ) ≠ 0 := by exact_mod_cast hk
      positivity
    have e : (fun θ : ℝ => Real.cos (2 * Real.pi * θ * k)) = fun θ => Real.cos ((2 * Real.pi * k) * θ) := by
      funext θ; ring_nf
    rw [e, intervalIntegral.integral_comp_mul_left (fun t => Real.cos t) hc, integral_cos]
    have h1 : 2 * Real.pi * k * (1 / 2) = (k : ℝ) * Real.pi := by ring
    have h2 : 2 * Real.pi * k * (-1 / 2) = ((-k : ℤ) : ℝ) * Real.pi := by push_cast; ring
    rw [h1, h2, Real.sin_int_mul_pi, Real.sin_int_mul_pi]; simp

/-- 8.1 (a): `U_N(x) = ∫_{−1/2}^{1/2} 𝒟(θ)^N cos(2πθ(x − c_N)) dθ` -/
theorem U_eq_integral {b : ℕ} (hb : 2 ≤ b) (N : ℕ) (x : ℤ) :
    U b N x = ∫ θ in (-1 / 2 : ℝ)..(1 / 2),
      Dker b θ ^ N * Real.cos (2 * Real.pi * θ * ((x : ℝ) - cen b N)) := by
  have hb0 : 0 < b := by omega
  rw [intervalIntegral.integral_congr (g := fun θ => ∑ y ∈ Icc 0 (N * ((b : ℤ) - 1)),
      U b N y * Real.cos (2 * Real.pi * θ * ((y - x : ℤ) : ℝ))) ?_]
  · rw [intervalIntegral.integral_finsetSum (fun y _ => by
        exact (Continuous.intervalIntegrable (by fun_prop) _ _))]
    simp_rw [intervalIntegral.integral_const_mul, integral_cos_int, sub_eq_zero, mul_ite, mul_one,
      mul_zero]
    rw [Finset.sum_ite_eq']
    split_ifs with hx
    · rfl
    · by_contra hne
      exact hx (Finset.mem_Icc.mpr (U_support hne))
  · intro θ hθ
    have hθ' : |θ| ≤ 1 / 2 := by
      rw [Set.uIcc_of_le (by norm_num)] at hθ
      exact abs_le.mpr ⟨by linarith [hθ.1], hθ.2⟩
    simp only
    rw [Dker_pow_mul_cos hb0 N hθ' x]
    push_cast; rfl

open Filter Topology in
theorem tendsto_sum_inv_pow {p : ℕ} (hp : p ≠ 0) {s : ℝ} (h : HasSum (fun n : ℕ => 1 / (n : ℝ) ^ p) s) :
    Tendsto (fun n : ℕ => ∑ j ∈ range n, 1 / ((j : ℝ) + 1) ^ p) atTop (𝓝 s) := by
  refine (h.tendsto_sum_nat.comp (tendsto_add_atTop_nat 1)).congr fun n => ?_
  simp [Finset.sum_range_succ', hp]

theorem rho_le {u v : ℝ} (hv : 0 ≤ v) (hvu : v ≤ u) (hv1 : v < 1) :
    (1 - u) / (1 - v) ≤ Real.exp (-(u - v)) := by
  rw [div_le_iff₀ (by linarith)]
  have := Real.add_one_le_exp (-(u - v))
  nlinarith [mul_nonneg (sub_nonneg.mpr hvu) hv]

theorem one_sub_ge_exp {u : ℝ} (hu0 : 0 ≤ u) (hu : u ≤ 1 / 4) :
    Real.exp (-u - 2 / 3 * u ^ 2) ≤ 1 - u := by
  set t := u + 2 / 3 * u ^ 2 with ht
  have ht0 : 0 ≤ t := by positivity
  have hq := Real.quadratic_le_exp_of_nonneg ht0
  have hp : 0 ≤ 1 / 6 - u / 2 - 4 / 9 * u ^ 2 - 2 / 9 * u ^ 3 := by
    nlinarith [mul_nonneg hu0 hu0, mul_nonneg (mul_nonneg hu0 hu0) hu0]
  have h1 : 1 ≤ (1 - u) * (1 + t + t ^ 2 / 2) := by
    rw [ht]; nlinarith [mul_nonneg (sq_nonneg u) hp]
  have h2 : 1 ≤ (1 - u) * Real.exp t := le_trans h1 (by gcongr; linarith)
  have h3 : Real.exp (-u - 2 / 3 * u ^ 2) = Real.exp (-t) := by rw [ht]; ring_nf
  rw [h3]
  calc Real.exp (-t) ≤ Real.exp (-t) * ((1 - u) * Real.exp t) := by
        nlinarith [Real.exp_pos (-t)]
    _ = 1 - u := by
        rw [mul_comm (1 - u), ← mul_assoc, ← Real.exp_add]; simp

theorem rho_ge {u v : ℝ} (hv0 : 0 ≤ v) (hv1 : v < 1) (hu0 : 0 ≤ u) (hu : u ≤ 1 / 4) :
    Real.exp (-(u - v) - 2 / 3 * u ^ 2) ≤ (1 - u) / (1 - v) := by
  rw [le_div_iff₀ (by linarith)]
  have e : Real.exp (-(u - v) - 2 / 3 * u ^ 2) = Real.exp (-u - 2 / 3 * u ^ 2) * Real.exp v := by
    rw [← Real.exp_add]; ring_nf
  have hv : Real.exp v * (1 - v) ≤ 1 := by
    have := Real.add_one_le_exp (-v)
    have h2 : Real.exp v * Real.exp (-v) = 1 := by rw [← Real.exp_add]; simp
    nlinarith [Real.exp_pos v]
  rw [e, mul_assoc]
  calc Real.exp (-u - 2 / 3 * u ^ 2) * (Real.exp v * (1 - v)) ≤ Real.exp (-u - 2 / 3 * u ^ 2) * 1 :=
        mul_le_mul_of_nonneg_left hv (Real.exp_pos _).le
    _ ≤ 1 - u := by rw [mul_one]; exact one_sub_ge_exp hu0 hu

open Filter Topology in
theorem Dker_tendsto {b : ℕ} (hb : 2 ≤ b) {θ : ℝ} (h0 : θ ≠ 0) (h1 : |θ| < 1 / b) :
    Tendsto (fun n : ℕ => ∏ j ∈ range n,
      (1 - ((b : ℝ) * θ) ^ 2 / ((j : ℝ) + 1) ^ 2) / (1 - θ ^ 2 / ((j : ℝ) + 1) ^ 2))
      atTop (𝓝 (Dker b θ)) := by
  have hb0 : (0 : ℝ) < b := by have : (2 : ℝ) ≤ b := by exact_mod_cast hb
                               linarith
  have hθ1 : |θ| < 1 := lt_of_lt_of_le h1 (by rw [div_le_one hb0]; exact_mod_cast (by omega : 1 ≤ b))
  have hs := sin_pi_ne_zero h0 hθ1
  have hA := Real.tendsto_euler_sin_prod ((b : ℝ) * θ)
  have hB := (Real.tendsto_euler_sin_prod θ).const_mul (b : ℝ)
  have hne : (b : ℝ) * Real.sin (Real.pi * θ) ≠ 0 := mul_ne_zero hb0.ne' hs
  have hD : Dker b θ = Real.sin (Real.pi * ((b : ℝ) * θ)) / ((b : ℝ) * Real.sin (Real.pi * θ)) := by
    simp only [Dker, h0, ↓reduceIte]; ring_nf
  rw [hD]
  refine (hA.div hB hne).congr fun n => ?_
  simp only [Pi.div_apply]
  rw [Finset.prod_div_distrib]
  have hk : (b : ℝ) * (Real.pi * θ) ≠ 0 := mul_ne_zero hb0.ne' (mul_ne_zero Real.pi_ne_zero h0)
  rw [show Real.pi * ((b : ℝ) * θ) * ∏ j ∈ range n, (1 - ((b : ℝ) * θ) ^ 2 / ((j : ℝ) + 1) ^ 2)
      = ((b : ℝ) * (Real.pi * θ)) * ∏ j ∈ range n, (1 - ((b : ℝ) * θ) ^ 2 / ((j : ℝ) + 1) ^ 2) by ring,
    show (b : ℝ) * (Real.pi * θ * ∏ j ∈ range n, (1 - θ ^ 2 / ((j : ℝ) + 1) ^ 2))
      = ((b : ℝ) * (Real.pi * θ)) * ∏ j ∈ range n, (1 - θ ^ 2 / ((j : ℝ) + 1) ^ 2) by ring,
    mul_div_mul_left _ _ hk]

theorem Dker_pos {b : ℕ} (hb : 2 ≤ b) {θ : ℝ} (h0 : 0 < |θ|) (h1 : |θ| < 1 / b) : 0 < Dker b θ := by
  have hb0 : (0 : ℝ) < b := by have : (2 : ℝ) ≤ b := by exact_mod_cast hb
                               linarith
  have hθ0 : θ ≠ 0 := abs_pos.mp h0
  have hbθ : (b : ℝ) * |θ| < 1 := by rwa [lt_div_iff₀ hb0, mul_comm] at h1
  have hθ1 : |θ| < 1 := by
    have := mul_le_mul_of_nonneg_right (by exact_mod_cast hb : (2 : ℝ) ≤ b) (abs_nonneg θ)
    linarith
  simp only [Dker, hθ0, ↓reduceIte]
  rcases lt_or_gt_of_ne hθ0 with h | h
  · rw [abs_of_neg h] at hbθ hθ1
    have p1 : 0 < Real.sin (Real.pi * b * -θ) :=
      Real.sin_pos_of_pos_of_lt_pi (mul_pos (mul_pos Real.pi_pos hb0) (by linarith))
        (by nlinarith [Real.pi_pos])
    have p2 : 0 < Real.sin (Real.pi * -θ) :=
      Real.sin_pos_of_pos_of_lt_pi (mul_pos Real.pi_pos (by linarith)) (by nlinarith [Real.pi_pos])
    rw [mul_neg, Real.sin_neg] at p1 p2
    exact div_pos_of_neg_of_neg (by linarith) (by nlinarith)
  · rw [abs_of_pos h] at hbθ hθ1
    have p1 : 0 < Real.sin (Real.pi * b * θ) :=
      Real.sin_pos_of_pos_of_lt_pi (by positivity) (by nlinarith [Real.pi_pos])
    have p2 : 0 < Real.sin (Real.pi * θ) :=
      Real.sin_pos_of_pos_of_lt_pi (by positivity) (by nlinarith [Real.pi_pos])
    positivity

open Filter Topology in
/-- 8.1 (b), D8 (U): `0 < 𝒟(θ) ≤ exp(−(π²/6)(b² − 1)θ²)` for `0 < |θ| < 1/b` -/
theorem Dker_le {b : ℕ} (hb : 2 ≤ b) {θ : ℝ} (h0 : 0 < |θ|) (h1 : |θ| < 1 / b) :
    0 < Dker b θ ∧ Dker b θ ≤ Real.exp (-(Real.pi ^ 2 / 6) * ((b : ℝ) ^ 2 - 1) * θ ^ 2) := by
  refine ⟨Dker_pos hb h0 h1, ?_⟩
  have hb2 : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have hb0 : (0 : ℝ) < b := by linarith
  have hθ0 : θ ≠ 0 := abs_pos.mp h0
  have hbθ : ((b : ℝ) * θ) ^ 2 < 1 := by
    have : (b : ℝ) * |θ| < 1 := by rwa [lt_div_iff₀ hb0, mul_comm] at h1
    rw [mul_pow, ← sq_abs θ, ← mul_pow]; exact pow_lt_one₀ (by positivity) this (by norm_num)
  have hθ2 : θ ^ 2 ≤ ((b : ℝ) * θ) ^ 2 := by
    have : (1 : ℝ) ≤ (b : ℝ) ^ 2 := by nlinarith
    rw [mul_pow]; nlinarith [mul_le_mul_of_nonneg_right this (sq_nonneg θ)]
  have hlim : Tendsto (fun n : ℕ => Real.exp (-(((b : ℝ) ^ 2 - 1) * θ ^ 2) *
      ∑ j ∈ range n, 1 / ((j : ℝ) + 1) ^ 2)) atTop
      (𝓝 (Real.exp (-(((b : ℝ) ^ 2 - 1) * θ ^ 2) * (Real.pi ^ 2 / 6)))) :=
    (Real.continuous_exp.tendsto _).comp
      ((tendsto_sum_inv_pow two_ne_zero hasSum_zeta_two).const_mul _)
  have hfin : ∀ n : ℕ, ∏ j ∈ range n,
      (1 - ((b : ℝ) * θ) ^ 2 / ((j : ℝ) + 1) ^ 2) / (1 - θ ^ 2 / ((j : ℝ) + 1) ^ 2)
      ≤ Real.exp (-(((b : ℝ) ^ 2 - 1) * θ ^ 2) * ∑ j ∈ range n, 1 / ((j : ℝ) + 1) ^ 2) := by
    intro n
    rw [Finset.mul_sum, Real.exp_sum]
    refine Finset.prod_le_prod₀ (fun j _ => ?_) (fun j _ => ?_)
    · have hk : (1 : ℝ) ≤ ((j : ℝ) + 1) ^ 2 := by nlinarith [(j.cast_nonneg : (0 : ℝ) ≤ j)]
      apply div_nonneg
      · rw [sub_nonneg, div_le_one (by linarith)]; linarith
      · rw [sub_nonneg, div_le_one (by linarith)]; linarith
    · have hk : (1 : ℝ) ≤ ((j : ℝ) + 1) ^ 2 := by nlinarith [(j.cast_nonneg : (0 : ℝ) ≤ j)]
      have hk0 : (0 : ℝ) < ((j : ℝ) + 1) ^ 2 := by linarith
      refine le_trans (rho_le (by positivity) (div_le_div_of_nonneg_right hθ2 hk0.le)
        (by rw [div_lt_one hk0]; linarith)) (le_of_eq ?_)
      congr 1; field_simp
  have := le_of_tendsto_of_tendsto' (Dker_tendsto hb hθ0 h1) hlim hfin
  refine this.trans (le_of_eq ?_)
  congr 1; ring

open Filter Topology in
/-- 8.1 (b), D8 (L): `𝒟(θ) ≥ exp(−(π²/6)(b² − 1)θ² − (π⁴/135)(bθ)⁴)` for `|θ| ≤ 1/(2b)` -/
theorem Dker_ge {b : ℕ} (hb : 2 ≤ b) {θ : ℝ} (h1 : |θ| ≤ 1 / (2 * b)) :
    Real.exp (-(Real.pi ^ 2 / 6) * ((b : ℝ) ^ 2 - 1) * θ ^ 2 - (Real.pi ^ 4 / 135) * ((b : ℝ) * θ) ^ 4)
      ≤ Dker b θ := by
  have hb2 : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have hb0 : (0 : ℝ) < b := by linarith
  by_cases hθ0 : θ = 0
  · subst hθ0; simp [Dker]
  have h1' : |θ| < 1 / b := by
    refine lt_of_le_of_lt h1 ?_
    rw [div_lt_div_iff₀ (by positivity) hb0]; linarith
  have hbθ : ((b : ℝ) * θ) ^ 2 ≤ 1 / 4 := by
    have : (b : ℝ) * |θ| ≤ 1 / 2 := by
      rw [le_div_iff₀ (by positivity)] at h1; nlinarith
    rw [mul_pow, ← sq_abs θ, ← mul_pow]
    calc ((b : ℝ) * |θ|) ^ 2 ≤ (1 / 2) ^ 2 := pow_le_pow_left₀ (by positivity) this 2
      _ = 1 / 4 := by norm_num
  have hθ1 : θ ^ 2 < 1 := by
    have := mul_le_mul_of_nonneg_right hb2 (sq_nonneg θ)
    rw [mul_pow] at hbθ; nlinarith [sq_nonneg (b : ℝ)]
  have hlim : Tendsto (fun n : ℕ => Real.exp (-(((b : ℝ) ^ 2 - 1) * θ ^ 2) *
      ∑ j ∈ range n, 1 / ((j : ℝ) + 1) ^ 2 - 2 / 3 * ((b : ℝ) * θ) ^ 4 *
      ∑ j ∈ range n, 1 / ((j : ℝ) + 1) ^ 4)) atTop
      (𝓝 (Real.exp (-(((b : ℝ) ^ 2 - 1) * θ ^ 2) * (Real.pi ^ 2 / 6)
        - 2 / 3 * ((b : ℝ) * θ) ^ 4 * (Real.pi ^ 4 / 90)))) :=
    (Real.continuous_exp.tendsto _).comp
      (((tendsto_sum_inv_pow two_ne_zero hasSum_zeta_two).const_mul _).sub
        ((tendsto_sum_inv_pow four_ne_zero hasSum_zeta_four).const_mul _))
  have hfin : ∀ n : ℕ, Real.exp (-(((b : ℝ) ^ 2 - 1) * θ ^ 2) *
      ∑ j ∈ range n, 1 / ((j : ℝ) + 1) ^ 2 - 2 / 3 * ((b : ℝ) * θ) ^ 4 *
      ∑ j ∈ range n, 1 / ((j : ℝ) + 1) ^ 4) ≤ ∏ j ∈ range n,
      (1 - ((b : ℝ) * θ) ^ 2 / ((j : ℝ) + 1) ^ 2) / (1 - θ ^ 2 / ((j : ℝ) + 1) ^ 2) := by
    intro n
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib, Real.exp_sum]
    refine Finset.prod_le_prod₀ (fun j _ => (Real.exp_pos _).le) (fun j _ => ?_)
    have hk : (1 : ℝ) ≤ ((j : ℝ) + 1) ^ 2 := by nlinarith [(j.cast_nonneg : (0 : ℝ) ≤ j)]
    have hk0 : (0 : ℝ) < ((j : ℝ) + 1) ^ 2 := by linarith
    have hu : ((b : ℝ) * θ) ^ 2 / ((j : ℝ) + 1) ^ 2 ≤ 1 / 4 :=
      (div_le_self (by positivity) hk).trans hbθ
    refine le_trans (le_of_eq ?_) (rho_ge (by positivity) (by rw [div_lt_one hk0]; linarith)
      (by positivity) hu)
    congr 1; field_simp
  have := le_of_tendsto_of_tendsto' hlim (Dker_tendsto hb hθ0 h1') hfin
  refine le_trans (le_of_eq ?_) this
  congr 1; ring

end DigitSum
