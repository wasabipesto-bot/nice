import R10Defs
import Tent

/-!
# Round 10, leg L5: X4 `sq_weight` and X5 `sq_mass` (`R10X4Sq`)

Text: `cofactor-four` (F) (7) and §3.1, `four-bridge` (FB) (1) and §3.

* §1 The Fejér kernel: `Σ_{|κ|<T} w_T(κ) e(κz) = D_T(z)` (from `Lumen.Fejer.tent_identity`), its shift, `0 ≤ D_T ≤ 1`,
  evenness and integer periodicity.
* §2 The two transforms in closed form: `c(u)·π(1 − 4u²) = 1 + e(−u)` for `sin(π·)`,
  `c(u)·4πu(1 − u²)·i = 1 − e(−u)` for `sin²(π·)`; hence `|c(u)| ≤ 1/u²` for `|u| ≥ 2` and summability.
* §3 Pointwise Fourier inversion of `f(t)e(yt)` on `[0, 1)` (Mathlib's `has_pointwise_sum_fourier_series_of_summable`).
* §4 X4: the expansion of `V(h)` (F (7)).
* §5 X5: the mass bound through the bijection `(l, u, k) ↦ (h, i) = (l + u + kb, u + k)` (F §3.1), stated for a general
  weight `φ` whose sums over `h + bℤ` are at most `κ` (`x5_gen`; X5 is `φ = F(·/b)`, `κ = 1`; FB (2) uses `κ = .854`).
-/

namespace F12S.R10

open Real Finset F12S Lumen.Address WeylTop

/-! ## 1. The Fejér kernel -/

lemma x4_eX (t : ℝ) : eX t = ee t := rfl

lemma x4_wT_nonneg (T : ℕ) (κ : ℤ) : 0 ≤ wT T κ := by
  unfold wT; positivity

lemma x4_wT_Ioo {T : ℕ} {κ : ℤ} (hκ : κ ∈ Finset.Ioo (-(T : ℤ)) T) :
    wT T κ = ((T : ℝ) - |(κ : ℝ)|) / (T : ℝ) ^ 2 := by
  unfold wT
  rw [Finset.mem_Ioo] at hκ
  have h1 : -(T : ℝ) < κ := by exact_mod_cast hκ.1
  have h2 : (κ : ℝ) < T := by exact_mod_cast hκ.2
  have h : |(κ : ℝ)| < T := abs_lt.mpr ⟨h1, h2⟩
  rw [max_eq_right (by linarith)]

lemma x4_Ioo (T : ℕ) : Finset.Ioo (-(T : ℤ)) T = Icc (1 - (T : ℤ)) ((T : ℤ) - 1) := by
  ext v; simp only [mem_Ioo, mem_Icc]; omega

lemma x4_sq_norm_sum (T : ℕ) (hT : 1 ≤ T) (z : ℝ) :
    ‖∑ i ∈ range T, ee (z * i)‖ ^ 2 = (T : ℝ) ^ 2 * DT T z := by
  have hT0 : (T : ℝ) ≠ 0 := by exact_mod_cast (show T ≠ 0 by omega)
  unfold DT
  split_ifs with hz
  · obtain ⟨n, hn⟩ := Real.sin_eq_zero_iff.mp hz
    have hzn : z = n := by
      apply mul_left_cancel₀ Real.pi_ne_zero
      rw [← hn]; ring
    have h1 : ∀ i : ℕ, ee (z * i) = 1 := by
      intro i
      rw [hzn, show (n : ℝ) * i = ((n * i : ℤ) : ℝ) by push_cast; ring]
      exact ee_intCast _
    simp only [h1, sum_const, card_range, nsmul_eq_mul, mul_one, Complex.norm_natCast]
  · have h := F12.norm_sum_ee_range T z hz
    simp_rw [mul_comm z]
    rw [h, div_pow, sq_abs, sq_abs, div_pow, mul_pow]
    field_simp

lemma x4_fejer (T : ℕ) (hT : 1 ≤ T) (z : ℝ) :
    ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * ee (z * κ) = (DT T z : ℂ) := by
  have hTc : (T : ℂ) ≠ 0 := by exact_mod_cast (show T ≠ 0 by omega)
  have hid := Lumen.Fejer.tent_identity T 0 (fun k : ℤ => ee (z * k))
  unfold Lumen.Fejer.tent at hid
  have e1 : ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * ee (z * κ) =
      ∑ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1),
        ((((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2 : ℝ) : ℂ) * ee (z * ((0 : ℤ) + k : ℤ)) := by
    rw [← x4_Ioo]
    refine sum_congr rfl (fun k hk => ?_)
    rw [x4_wT_Ioo hk, zero_add]
  have e2 : ∑ i ∈ range T, ∑ j ∈ range T, ee (z * (((0 : ℤ) + i - j : ℤ) : ℝ)) =
      ((‖∑ i ∈ range T, ee (z * i)‖ ^ 2 : ℝ) : ℂ) := by
    rw [← Complex.normSq_eq_norm_sq, ← Complex.mul_conj, map_sum, sum_mul_sum]
    refine sum_congr rfl (fun i _ => sum_congr rfl (fun j _ => ?_))
    rw [ee_mul_conj]; congr 1; push_cast; ring
  rw [e1, hid, e2, x4_sq_norm_sum T hT z]
  push_cast
  field_simp

lemma x4_DT_nonneg (T : ℕ) (z : ℝ) : 0 ≤ DT T z := by
  unfold DT; split_ifs <;> positivity

lemma x4_wT_sum (T : ℕ) (hT : 1 ≤ T) : ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, wT T κ = 1 := by
  have h := x4_fejer T hT 0
  have hD : DT T 0 = 1 := by unfold DT; simp
  have he : ee 0 = 1 := by simpa using ee_intCast 0
  simp only [zero_mul, he, mul_one, hD] at h
  exact_mod_cast h

lemma x4_DT_le_one (T : ℕ) (hT : 1 ≤ T) (z : ℝ) : DT T z ≤ 1 := by
  have h := x4_fejer T hT z
  have hn : ‖(DT T z : ℂ)‖ = DT T z := by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (x4_DT_nonneg T z)]
  rw [← hn, ← h]
  calc ‖∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * ee (z * κ)‖
      ≤ ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, ‖(wT T κ : ℂ) * ee (z * κ)‖ := norm_sum_le _ _
    _ = ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, wT T κ := by
        refine sum_congr rfl (fun κ _ => ?_)
        rw [norm_mul, norm_ee, mul_one, Complex.norm_real, Real.norm_eq_abs,
          abs_of_nonneg (x4_wT_nonneg T κ)]
    _ = 1 := x4_wT_sum T hT

lemma x4_DT_neg (T : ℕ) (z : ℝ) : DT T (-z) = DT T z := by
  unfold DT
  rw [show π * -z = -(π * z) by ring, show π * (T : ℝ) * -z = -(π * T * z) by ring, ]
  simp only [Real.sin_neg, neg_eq_zero, mul_neg, neg_div_neg_eq]

lemma x4_DT_add_int (T : ℕ) (hT : 1 ≤ T) (z : ℝ) (n : ℤ) : DT T (z + n) = DT T z := by
  have h1 := x4_fejer T hT (z + n)
  have h2 := x4_fejer T hT z
  have h3 : ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * ee ((z + n) * κ) =
      ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * ee (z * κ) := by
    refine sum_congr rfl (fun κ _ => ?_)
    rw [show (z + n) * (κ : ℝ) = z * κ + ((n * κ : ℤ) : ℝ) by push_cast; ring, ee_add, ee_intCast,
      mul_one]
  rw [h1, h2] at h3
  exact_mod_cast h3

lemma x4_fejer_shift (T : ℕ) (hT : 1 ≤ T) (a₀ : ℤ) (z : ℝ) :
    ∑ a ∈ Icc (a₀ - T + 1) (a₀ + T - 1), (wT T (a - a₀) : ℂ) * ee (z * a) =
      ee (z * a₀) * (DT T z : ℂ) := by
  rw [← x4_fejer T hT z, mul_sum]
  refine Finset.sum_nbij' (fun a => a - a₀) (fun κ => a₀ + κ) ?_ ?_ ?_ ?_ ?_
  · intro a ha; simp only [mem_Icc, mem_Ioo] at ha ⊢; omega
  · intro κ hκ; simp only [mem_Icc, mem_Ioo] at hκ ⊢; omega
  · intro a _; ring
  · intro κ _; ring
  · intro a _
    rw [show z * (a : ℝ) = z * a₀ + z * ((a - a₀ : ℤ) : ℝ) by push_cast; ring, ee_add]
    ring

/-! ## 2. The transforms in closed form -/

lemma x4_int_exp (α : ℂ) (hα : α ≠ 0) :
    (∫ t in (0 : ℝ)..1, Complex.exp (α * t)) * α = Complex.exp α - 1 := by
  rw [integral_exp_mul_complex hα, div_mul_cancel₀ _ hα]
  simp

lemma x4_ii (α : ℂ) : IntervalIntegrable (fun t : ℝ => Complex.exp (α * t)) MeasureTheory.volume 0 1 := by
  apply Continuous.intervalIntegrable; fun_prop

/-- `c(u)·π(1 − 4u²) = 1 + e(−u)` for `f = sin(π·)` -/
lemma x4_cSin_closed (u : ℝ) : cSin u * ((π * (1 - 4 * u ^ 2) : ℝ) : ℂ) = 1 + eX (-u) := by
  by_cases hu : u = 1 / 2 ∨ u = -1 / 2
  · have hE : eX (-u) = -1 := by
      unfold eX
      rcases hu with rfl | rfl
      · rw [show 2 * (π : ℂ) * Complex.I * ((-(1 / 2 : ℝ) : ℝ) : ℂ) = -(π * Complex.I) by push_cast; ring,
          Complex.exp_neg, Complex.exp_pi_mul_I]
        norm_num
      · rw [show 2 * (π : ℂ) * Complex.I * ((-(-1 / 2 : ℝ) : ℝ) : ℂ) = π * Complex.I by push_cast; ring,
          Complex.exp_pi_mul_I]
    have hz : π * (1 - 4 * u ^ 2) = 0 := by rcases hu with rfl | rfl <;> ring
    rw [hE, hz]; simp
  · push_neg at hu
    obtain ⟨hu1, hu2⟩ := hu
    set α₁ : ℂ := ((π * (1 - 2 * u) : ℝ) : ℂ) * Complex.I with hα₁
    set α₂ : ℂ := -(((π * (1 + 2 * u) : ℝ) : ℂ) * Complex.I) with hα₂
    have n₁ : α₁ ≠ 0 := mul_ne_zero (Complex.ofReal_ne_zero.mpr
      (mul_ne_zero Real.pi_ne_zero (by intro h; apply hu1; linarith))) Complex.I_ne_zero
    have n₂ : α₂ ≠ 0 := neg_ne_zero.mpr (mul_ne_zero (Complex.ofReal_ne_zero.mpr
      (mul_ne_zero Real.pi_ne_zero (by intro h; apply hu2; linarith))) Complex.I_ne_zero)
    have hpt : ∀ t : ℝ, (Real.sin (π * t) : ℂ) * eX (-u * t) =
        Complex.I / 2 * (Complex.exp (α₂ * t) - Complex.exp (α₁ * t)) := by
      intro t
      have e₂ : Complex.exp (α₂ * t) = Complex.exp (-((π * t : ℝ) : ℂ) * Complex.I) *
          Complex.exp (2 * π * Complex.I * ((-u * t : ℝ) : ℂ)) := by
        rw [← Complex.exp_add]; congr 1; rw [hα₂]; push_cast; ring
      have e₁ : Complex.exp (α₁ * t) = Complex.exp (((π * t : ℝ) : ℂ) * Complex.I) *
          Complex.exp (2 * π * Complex.I * ((-u * t : ℝ) : ℂ)) := by
        rw [← Complex.exp_add]; congr 1; rw [hα₁]; push_cast; ring
      rw [e₁, e₂, Complex.ofReal_sin, Complex.sin]
      unfold eX
      ring
    have hint : cSin u = Complex.I / 2 *
        ((∫ t in (0 : ℝ)..1, Complex.exp (α₂ * t)) - ∫ t in (0 : ℝ)..1, Complex.exp (α₁ * t)) := by
      unfold cSin
      rw [intervalIntegral.integral_congr (fun t _ => hpt t), intervalIntegral.integral_const_mul,
        intervalIntegral.integral_sub (x4_ii α₂) (x4_ii α₁)]
    have J₁ := x4_int_exp α₁ n₁
    have J₂ := x4_int_exp α₂ n₂
    have E₁ : Complex.exp α₁ = -eX (-u) := by
      unfold eX
      rw [show α₁ = π * Complex.I + 2 * π * Complex.I * ((-u : ℝ) : ℂ) by rw [hα₁]; push_cast; ring,
        Complex.exp_add, Complex.exp_pi_mul_I]
      ring
    have E₂ : Complex.exp α₂ = -eX (-u) := by
      unfold eX
      rw [show α₂ = -(π * Complex.I) + 2 * π * Complex.I * ((-u : ℝ) : ℂ) by rw [hα₂]; push_cast; ring,
        Complex.exp_add, Complex.exp_neg, Complex.exp_pi_mul_I]
      ring
    rw [E₁] at J₁
    rw [E₂] at J₂
    have J₁' : (∫ t in (0 : ℝ)..1, Complex.exp (α₁ * t)) * (((π * (1 - 2 * u) : ℝ) : ℂ) * Complex.I) =
        -eX (-u) - 1 := by rw [← hα₁]; exact J₁
    have J₂' : (∫ t in (0 : ℝ)..1, Complex.exp (α₂ * t)) * (-(((π * (1 + 2 * u) : ℝ) : ℂ) * Complex.I)) =
        -eX (-u) - 1 := by rw [← hα₂]; exact J₂
    rw [hint]
    push_cast at J₁' J₂' ⊢
    linear_combination (-(1 - 2 * (u : ℂ)) / 2) * J₂' + (-(1 + 2 * (u : ℂ)) / 2) * J₁'

/-- `c(u)·4πu(1 − u²)·i = 1 − e(−u)` for `f = sin²(π·)` -/
lemma x4_cSin2_closed (u : ℝ) :
    cSin2 u * ((4 * π * u * (1 - u ^ 2) : ℝ) : ℂ) * Complex.I = 1 - eX (-u) := by
  by_cases hu : u = 0 ∨ u = 1 ∨ u = -1
  · have hE : eX (-u) = 1 := by
      rw [x4_eX]
      rcases hu with rfl | rfl | rfl
      · simpa using ee_intCast 0
      · simpa using ee_intCast (-1)
      · simpa using ee_intCast 1
    have hz : 4 * π * u * (1 - u ^ 2) = 0 := by rcases hu with rfl | rfl | rfl <;> ring
    rw [hE, hz]; simp
  · push_neg at hu
    obtain ⟨hu0, hu1, hu2⟩ := hu
    set α₀ : ℂ := -(((2 * π * u : ℝ) : ℂ) * Complex.I) with hα₀
    set αp : ℂ := ((2 * π * (1 - u) : ℝ) : ℂ) * Complex.I with hαp
    set αm : ℂ := -(((2 * π * (1 + u) : ℝ) : ℂ) * Complex.I) with hαm
    have h2π : (2 * π : ℝ) ≠ 0 := mul_ne_zero two_ne_zero Real.pi_ne_zero
    have n₀ : α₀ ≠ 0 := neg_ne_zero.mpr (mul_ne_zero (Complex.ofReal_ne_zero.mpr
      (mul_ne_zero h2π hu0)) Complex.I_ne_zero)
    have np : αp ≠ 0 := mul_ne_zero (Complex.ofReal_ne_zero.mpr
      (mul_ne_zero h2π (sub_ne_zero.mpr (Ne.symm hu1)))) Complex.I_ne_zero
    have nm : αm ≠ 0 := neg_ne_zero.mpr (mul_ne_zero (Complex.ofReal_ne_zero.mpr
      (mul_ne_zero h2π (by intro h; apply hu2; linarith))) Complex.I_ne_zero)
    have hpt : ∀ t : ℝ, (Real.sin (π * t) ^ 2 : ℂ) * eX (-u * t) =
        1 / 2 * Complex.exp (α₀ * t) - 1 / 4 * Complex.exp (αp * t) - 1 / 4 * Complex.exp (αm * t) := by
      intro t
      have e₀ : Complex.exp (α₀ * t) = Complex.exp (2 * π * Complex.I * ((-u * t : ℝ) : ℂ)) := by
        congr 1; rw [hα₀]; push_cast; ring
      have ep : Complex.exp (αp * t) = Complex.exp (((π * t : ℝ) : ℂ) * Complex.I) ^ 2 *
          Complex.exp (2 * π * Complex.I * ((-u * t : ℝ) : ℂ)) := by
        rw [sq, ← Complex.exp_add, ← Complex.exp_add]; congr 1; rw [hαp]; push_cast; ring
      have em : Complex.exp (αm * t) = Complex.exp (-((π * t : ℝ) : ℂ) * Complex.I) ^ 2 *
          Complex.exp (2 * π * Complex.I * ((-u * t : ℝ) : ℂ)) := by
        rw [sq, ← Complex.exp_add, ← Complex.exp_add]; congr 1; rw [hαm]; push_cast; ring
      have h12 : Complex.exp (((π * t : ℝ) : ℂ) * Complex.I) *
          Complex.exp (-((π * t : ℝ) : ℂ) * Complex.I) = 1 := by
        rw [← Complex.exp_add, show ((π * t : ℝ) : ℂ) * Complex.I + -((π * t : ℝ) : ℂ) * Complex.I = 0 by ring,
          Complex.exp_zero]
      rw [e₀, ep, em, Complex.ofReal_sin, Complex.sin]
      unfold eX
      linear_combination ((Complex.exp (-((π * t : ℝ) : ℂ) * Complex.I) -
          Complex.exp (((π * t : ℝ) : ℂ) * Complex.I)) ^ 2 *
          Complex.exp (2 * π * Complex.I * ((-u * t : ℝ) : ℂ)) / 4) * Complex.I_sq +
        (Complex.exp (2 * π * Complex.I * ((-u * t : ℝ) : ℂ)) / 2) * h12
    have hint : cSin2 u = 1 / 2 * (∫ t in (0 : ℝ)..1, Complex.exp (α₀ * t)) -
        1 / 4 * (∫ t in (0 : ℝ)..1, Complex.exp (αp * t)) -
        1 / 4 * ∫ t in (0 : ℝ)..1, Complex.exp (αm * t) := by
      unfold cSin2
      rw [intervalIntegral.integral_congr (fun t _ => hpt t),
        intervalIntegral.integral_sub (((x4_ii α₀).const_mul _).sub ((x4_ii αp).const_mul _))
          ((x4_ii αm).const_mul _),
        intervalIntegral.integral_sub ((x4_ii α₀).const_mul _) ((x4_ii αp).const_mul _),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_const_mul]
    have J₀ := x4_int_exp α₀ n₀
    have Jp := x4_int_exp αp np
    have Jm := x4_int_exp αm nm
    have E₀ : Complex.exp α₀ = eX (-u) := by
      unfold eX; congr 1; rw [hα₀]; push_cast; ring
    have Ep : Complex.exp αp = eX (-u) := by
      unfold eX
      rw [show αp = 2 * π * Complex.I + 2 * π * Complex.I * ((-u : ℝ) : ℂ) by rw [hαp]; push_cast; ring,
        Complex.exp_add, Complex.exp_two_pi_mul_I, one_mul]
    have Em : Complex.exp αm = eX (-u) := by
      unfold eX
      rw [show αm = -(2 * π * Complex.I) + 2 * π * Complex.I * ((-u : ℝ) : ℂ) by rw [hαm]; push_cast; ring,
        Complex.exp_add, Complex.exp_neg, Complex.exp_two_pi_mul_I, inv_one, one_mul]
    rw [E₀] at J₀
    rw [Ep] at Jp
    rw [Em] at Jm
    have J₀' : (∫ t in (0 : ℝ)..1, Complex.exp (α₀ * t)) * (-(((2 * π * u : ℝ) : ℂ) * Complex.I)) =
        eX (-u) - 1 := by rw [← hα₀]; exact J₀
    have Jp' : (∫ t in (0 : ℝ)..1, Complex.exp (αp * t)) * (((2 * π * (1 - u) : ℝ) : ℂ) * Complex.I) =
        eX (-u) - 1 := by rw [← hαp]; exact Jp
    have Jm' : (∫ t in (0 : ℝ)..1, Complex.exp (αm * t)) * (-(((2 * π * (1 + u) : ℝ) : ℂ) * Complex.I)) =
        eX (-u) - 1 := by rw [← hαm]; exact Jm
    rw [hint]
    push_cast at J₀' Jp' Jm' ⊢
    linear_combination (-(1 - (u : ℂ) ^ 2)) * J₀' + (-(u : ℂ) * (1 + u) / 2) * Jp' +
      ((u : ℂ) * (1 - u) / 2) * Jm'

lemma x4_cSin_bound (u : ℝ) (hu : 2 ≤ |u|) : ‖cSin u‖ ≤ 1 / u ^ 2 := by
  have h := congrArg (‖·‖) (x4_cSin_closed u)
  simp only [norm_mul, Complex.norm_real, Real.norm_eq_abs] at h
  have hE : ‖1 + eX (-u)‖ ≤ 2 := (norm_add_le _ _).trans (by rw [norm_one, x4_eX, norm_ee]; norm_num)
  have hu2 : 4 ≤ u ^ 2 := by rw [← sq_abs]; nlinarith
  have hA : 2 * u ^ 2 ≤ |π * (1 - 4 * u ^ 2)| := by
    rw [abs_mul, abs_of_pos Real.pi_pos, abs_of_neg (by nlinarith : 1 - 4 * u ^ 2 < 0)]
    nlinarith [Real.pi_gt_three]
  have hm := mul_le_mul_of_nonneg_left hA (norm_nonneg (cSin u))
  rw [abs_mul] at hm
  rw [le_div_iff₀ (by positivity)]
  nlinarith

lemma x4_cSin2_bound (u : ℝ) (hu : 2 ≤ |u|) : ‖cSin2 u‖ ≤ 1 / u ^ 2 := by
  have h := congrArg (‖·‖) (x4_cSin2_closed u)
  simp only [norm_mul, Complex.norm_real, Complex.norm_I, mul_one, Real.norm_eq_abs] at h
  have hE : ‖1 - eX (-u)‖ ≤ 2 := (norm_sub_le _ _).trans (by rw [norm_one, x4_eX, norm_ee]; norm_num)
  have hu2 : 4 ≤ u ^ 2 := by rw [← sq_abs]; nlinarith
  have hA : 2 * u ^ 2 ≤ |4 * π * u * (1 - u ^ 2)| := by
    rw [abs_mul, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 4 * π),
      abs_of_neg (by nlinarith : 1 - u ^ 2 < 0)]
    have h1 : 24 ≤ 4 * π * |u| := by nlinarith [Real.pi_gt_three]
    have h2 : 0 ≤ u ^ 2 - 1 := by linarith
    nlinarith [mul_le_mul_of_nonneg_right h1 h2]
  have hm := mul_le_mul_of_nonneg_left hA (norm_nonneg (cSin2 u))
  rw [abs_mul, abs_mul, abs_mul] at hm
  rw [le_div_iff₀ (by positivity)]
  nlinarith

lemma x4_summ (c : ℝ → ℂ) (hc : ∀ u, 2 ≤ |u| → ‖c u‖ ≤ 1 / u ^ 2) (y : ℝ) :
    Summable (fun i : ℤ => ‖c ((i : ℝ) - y)‖) := by
  refine Summable.of_norm_bounded_eventually (g := fun i : ℤ => 1 / |(i : ℝ) + -y| ^ (2 : ℝ))
    ((Real.summable_one_div_int_add_rpow (-y) 2).mpr (by norm_num)) ?_
  rw [Filter.eventually_cofinite]
  refine (Set.finite_Icc (⌊y⌋ - 2) (⌈y⌉ + 2)).subset (fun i hi => ?_)
  by_contra hout
  apply hi
  have h2 : 2 ≤ |(i : ℝ) - y| := by
    rw [Set.mem_Icc, not_and_or, not_le, not_le] at hout
    rcases hout with h | h
    · have h' : ((i : ℤ) : ℝ) < ((⌊y⌋ - 2 : ℤ) : ℝ) := by exact_mod_cast h
      push_cast at h'
      have := Int.floor_le y
      rw [abs_sub_comm, le_abs]; left; linarith
    · have h' : ((⌈y⌉ + 2 : ℤ) : ℝ) < ((i : ℤ) : ℝ) := by exact_mod_cast h
      push_cast at h'
      have := Int.le_ceil y
      rw [le_abs]; left; linarith
  rw [norm_norm]
  refine (hc _ h2).trans (le_of_eq ?_)
  rw [Real.rpow_two, sq_abs, ← sub_eq_add_neg]

/-! ## 3. Pointwise Fourier inversion -/

lemma x4_fourier (f : ℝ → ℝ) (hfc : Continuous f) (hf0 : f 0 = 0) (hf1 : f 1 = 0) (c : ℝ → ℂ)
    (hc : ∀ u, c u = ∫ t in (0 : ℝ)..1, (f t : ℂ) * eX (-u * t)) (y : ℝ)
    (hs : Summable (fun i : ℤ => ‖c ((i : ℝ) - y)‖)) (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t < 1) :
    HasSum (fun i : ℤ => c ((i : ℝ) - y) * ee ((i : ℝ) * t)) ((f t : ℂ) * ee (y * t)) := by
  have : Fact ((0 : ℝ) < 1) := ⟨one_pos⟩
  let G : ℝ → ℂ := fun t => (f t : ℂ) * ee (y * t)
  have hGc : Continuous G := by
    have : Continuous (fun t : ℝ => ee (y * t)) := by unfold ee; fun_prop
    exact (Complex.continuous_ofReal.comp hfc).mul this
  have hG01 : G 0 = G (0 + 1) := by simp [G, hf0, hf1]
  let g : C(AddCircle (1 : ℝ), ℂ) :=
    ⟨AddCircle.liftIco 1 0 G, AddCircle.liftIco_continuous hG01 hGc.continuousOn⟩
  have hcoef : ∀ i : ℤ, fourierCoeff g i = c ((i : ℝ) - y) := by
    intro i
    rw [show fourierCoeff g i = fourierCoeff (AddCircle.liftIco 1 0 G) i from rfl,
      fourierCoeff_liftIco_eq, fourierCoeffOn_eq_integral, hc]
    simp only [fourier_coe_apply, zero_add, sub_zero, div_one, one_smul, smul_eq_mul,
      Complex.ofReal_one]
    refine intervalIntegral.integral_congr (fun x _ => ?_)
    simp only [G, ee, eX]
    rw [mul_left_comm, ← Complex.exp_add]
    congr 1; congr 1; push_cast; ring
  have hsum : Summable (fourierCoeff g) := by
    rw [show fourierCoeff g = fun i : ℤ => c ((i : ℝ) - y) from funext hcoef]
    exact hs.of_norm
  have hp := has_pointwise_sum_fourier_series_of_summable hsum (t : AddCircle (1 : ℝ))
  have hgt : g (t : AddCircle (1 : ℝ)) = G t := by
    show AddCircle.liftIco 1 0 G (t : AddCircle (1 : ℝ)) = G t
    exact AddCircle.liftIco_coe_apply ⟨ht0, by linarith⟩
  rw [hgt] at hp
  have e1 : (fun i : ℤ => c ((i : ℝ) - y) * ee ((i : ℝ) * t)) =
      fun i => fourierCoeff g i • fourier i (t : AddCircle (1 : ℝ)) := by
    funext i
    rw [hcoef, fourier_coe_apply, smul_eq_mul]
    unfold ee
    congr 2; push_cast; ring
  rw [e1]
  exact hp

/-! ## 4. X4 -/

theorem x4_vsum {m x : ℕ} (hm : 1 ≤ m) {ε A₀ ℓ : ℤ} {s : ℕ}
    (hprog : ∀ a : ℤ, square m x ε a ≡ A₀ + (ℓ + a * (s : ℤ)) % (m : ℤ) [ZMOD ((m : ℤ) + 1)])
    {T : ℕ} (hT : 1 ≤ T) (a₀ : ℤ) (h : ℤ) (f : ℝ → ℝ) (hfc : Continuous f) (hf0 : f 0 = 0)
    (hf1 : f 1 = 0) (c : ℝ → ℂ) (hc : ∀ u, c u = ∫ t in (0 : ℝ)..1, (f t : ℂ) * eX (-u * t))
    (hcs : ∀ y : ℝ, Summable (fun i : ℤ => ‖c ((i : ℝ) - y)‖)) :
    HasSum (fun i : ℤ => ∑ a ∈ Finset.Icc (a₀ - T + 1) (a₀ + T - 1), (wT T (a - a₀) : ℂ) *
        (ee (-(h : ℝ) * A₀ / ((m : ℝ) + 1)) * c ((i : ℝ) - h / ((m : ℝ) + 1)) *
          ee (((i : ℝ) - h) * ℓ / m)) * ee ((((i : ℝ) - h) * s / m) * a))
      (Vsq m x ε (Finset.Icc (a₀ - T + 1) (a₀ + T - 1))
        (fun a => wT T (a - a₀) * f ((((ℓ + a * (s : ℤ)) % (m : ℤ) : ℤ) : ℝ) / m)) h) := by
  have hm0 : (m : ℝ) ≠ 0 := by
    have : (0 : ℝ) < m := by exact_mod_cast hm
    exact this.ne'
  have hb0 : (m : ℝ) + 1 ≠ 0 := by positivity
  have hmz : (0 : ℤ) < m := by exact_mod_cast hm
  -- the expansion at one address
  have key : ∀ a : ℤ, HasSum (fun i : ℤ => (wT T (a - a₀) : ℂ) *
        (ee (-(h : ℝ) * A₀ / ((m : ℝ) + 1)) * c ((i : ℝ) - h / ((m : ℝ) + 1)) *
          ee (((i : ℝ) - h) * ℓ / m)) * ee ((((i : ℝ) - h) * s / m) * a))
      (((wT T (a - a₀) * f ((((ℓ + a * (s : ℤ)) % (m : ℤ) : ℤ) : ℝ) / m) : ℝ) : ℂ) *
        eX (-(h : ℝ) * (square m x ε a : ℝ) / ((m : ℝ) + 1))) := by
    intro a
    set L : ℤ := (ℓ + a * (s : ℤ)) % (m : ℤ) with hL
    have hL0 : 0 ≤ L := Int.emod_nonneg _ hmz.ne'
    have hL1 : L < m := Int.emod_lt_of_pos _ hmz
    have ht0 : 0 ≤ (L : ℝ) / m := div_nonneg (by exact_mod_cast hL0) (by positivity)
    have ht1 : (L : ℝ) / m < 1 := (div_lt_one (by positivity)).mpr (by exact_mod_cast hL1)
    have hF := x4_fourier f hfc hf0 hf1 c hc ((h : ℝ) / ((m : ℝ) + 1)) (hcs _) ((L : ℝ) / m) ht0 ht1
    obtain ⟨k, hk⟩ := (hprog a).dvd
    have hq : (L : ℝ) = ℓ + a * s - m * (((ℓ + a * (s : ℤ)) / (m : ℤ) : ℤ) : ℝ) := by
      have := Int.emod_def (ℓ + a * (s : ℤ)) (m : ℤ)
      rw [hL, this]; push_cast; ring
    have hsq : (square m x ε a : ℝ) = A₀ + L - ((m : ℝ) + 1) * k := by
      have := congrArg (fun z : ℤ => (z : ℝ)) hk
      push_cast at this; linarith
    have hF' := hF.mul_left ((wT T (a - a₀) : ℂ) * ee (-(h : ℝ) * A₀ / ((m : ℝ) + 1)) *
      ee (-(h : ℝ) * ((L : ℝ) / m)))
    convert hF' using 1
    · funext i
      have harg : (i : ℝ) * ((L : ℝ) / m) = (h : ℝ) * ((L : ℝ) / m) + (((i : ℝ) - h) * ℓ / m +
          ((i : ℝ) - h) * s / m * a + ((-(i - h) * ((ℓ + a * (s : ℤ)) / (m : ℤ)) : ℤ) : ℝ)) := by
        rw [hq]; push_cast; field_simp; ring
      have hinv : ee (-(h : ℝ) * ((L : ℝ) / m)) * ee ((h : ℝ) * ((L : ℝ) / m)) = 1 := by
        rw [← ee_add, show -(h : ℝ) * ((L : ℝ) / m) + (h : ℝ) * ((L : ℝ) / m) = ((0 : ℤ) : ℝ) by
          push_cast; ring, ee_intCast]
      rw [harg, ee_add, ee_add, ee_add, ee_intCast, mul_one]
      linear_combination (-((wT T (a - a₀) : ℂ) * ee (-(h : ℝ) * A₀ / ((m : ℝ) + 1)) *
        c ((i : ℝ) - h / ((m : ℝ) + 1)) * ee (((i : ℝ) - h) * ℓ / m) *
        ee (((i : ℝ) - h) * s / m * a))) * hinv
    · rw [x4_eX, hsq]
      have harg : -(h : ℝ) * ((A₀ : ℝ) + L - ((m : ℝ) + 1) * k) / ((m : ℝ) + 1) =
          -(h : ℝ) * A₀ / ((m : ℝ) + 1) + -(h : ℝ) * ((L : ℝ) / m) +
            (h : ℝ) / ((m : ℝ) + 1) * ((L : ℝ) / m) + ((h * k : ℤ) : ℝ) := by
        push_cast; field_simp; ring
      rw [harg, ee_add, ee_add, ee_add, ee_intCast, mul_one]
      push_cast; ring
  exact hasSum_sum (s := Finset.Icc (a₀ - T + 1) (a₀ + T - 1)) (fun a _ => key a)

theorem x4_weight_gen {m x : ℕ} (hm : 1 ≤ m) {ε A₀ ℓ : ℤ} {s : ℕ}
    (hprog : ∀ a : ℤ, square m x ε a ≡ A₀ + (ℓ + a * (s : ℤ)) % (m : ℤ) [ZMOD ((m : ℤ) + 1)])
    {T : ℕ} (hT : 1 ≤ T) (a₀ : ℤ) (h : ℤ) (f : ℝ → ℝ) (hfc : Continuous f) (hf0 : f 0 = 0)
    (hf1 : f 1 = 0) (c : ℝ → ℂ) (hc : ∀ u, c u = ∫ t in (0 : ℝ)..1, (f t : ℂ) * eX (-u * t))
    (hcs : ∀ y : ℝ, Summable (fun i : ℤ => ‖c ((i : ℝ) - y)‖)) :
    ‖Vsq m x ε (Finset.Icc (a₀ - T + 1) (a₀ + T - 1))
        (fun a => wT T (a - a₀) * f ((((ℓ + a * (s : ℤ)) % (m : ℤ) : ℤ) : ℝ) / m)) h‖ ≤
      ∑' i : ℤ, ‖c ((i : ℝ) - h / ((m : ℝ) + 1))‖ * DT T (((h : ℝ) - i) * s / m) := by
  have hV : HasSum (fun i : ℤ => (ee (-(h : ℝ) * A₀ / ((m : ℝ) + 1)) *
        c ((i : ℝ) - h / ((m : ℝ) + 1)) * ee (((i : ℝ) - h) * ℓ / m)) *
        (ee ((((i : ℝ) - h) * s / m) * a₀) * (DT T (((i : ℝ) - h) * s / m) : ℂ)))
      (Vsq m x ε (Finset.Icc (a₀ - T + 1) (a₀ + T - 1))
        (fun a => wT T (a - a₀) * f ((((ℓ + a * (s : ℤ)) % (m : ℤ) : ℤ) : ℝ) / m)) h) := by
    have hs := x4_vsum hm hprog hT a₀ h f hfc hf0 hf1 c hc hcs
    convert hs using 1
    funext i
    rw [← x4_fejer_shift T hT a₀, mul_sum]
    exact sum_congr rfl (fun a _ => by ring)
  have hn : ∀ i : ℤ, ‖(ee (-(h : ℝ) * A₀ / ((m : ℝ) + 1)) * c ((i : ℝ) - h / ((m : ℝ) + 1)) *
        ee (((i : ℝ) - h) * ℓ / m)) *
        (ee ((((i : ℝ) - h) * s / m) * a₀) * (DT T (((i : ℝ) - h) * s / m) : ℂ))‖ =
      ‖c ((i : ℝ) - h / ((m : ℝ) + 1))‖ * DT T (((h : ℝ) - i) * s / m) := by
    intro i
    simp only [norm_mul, norm_ee, one_mul, mul_one, Complex.norm_real, Real.norm_eq_abs]
    rw [abs_of_nonneg (x4_DT_nonneg _ _), show ((i : ℝ) - h) * s / m = -(((h : ℝ) - i) * s / m) by ring,
      x4_DT_neg]
  have hs2 : Summable (fun i : ℤ => ‖c ((i : ℝ) - h / ((m : ℝ) + 1))‖ * DT T (((h : ℝ) - i) * s / m)) :=
    Summable.of_nonneg_of_le (fun i => mul_nonneg (norm_nonneg _) (x4_DT_nonneg _ _))
      (fun i => mul_le_of_le_one_right (norm_nonneg _) (x4_DT_le_one T hT _)) (hcs _)
  rw [← hV.tsum_eq]
  calc _ ≤ _ := norm_tsum_le_tsum_norm (hs2.congr (fun i => (hn i).symm))
    _ = _ := tsum_congr hn

/-- X4 `sq_weight` (F (7), FB (1)) -/
theorem sq_weight {m x : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) {ε : ℤ} (hε : ε = 1 ∨ ε = -1)
    {A₀ ℓ : ℤ} (hprog : ∀ a : ℤ, square m x ε a ≡ A₀ + (ℓ + a * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) [ZMOD ((m : ℤ) + 1)])
    {T : ℕ} (hT : 1 ≤ T) (a₀ : ℤ) (sq : Bool) (h : ℤ) :
    let s : ℕ := x ^ 2 % m
    let f : ℝ → ℝ := fun t => if sq then Real.sin (π * t) ^ 2 else Real.sin (π * t)
    let c : ℝ → ℂ := if sq then cSin2 else cSin
    let S : Finset ℤ := Finset.Icc (a₀ - T + 1) (a₀ + T - 1)
    let v : ℤ → ℝ := fun a => wT T (a - a₀) * f ((((ℓ + a * s) % (m : ℤ) : ℤ) : ℝ) / m)
    ‖Vsq m x ε S v h‖ ≤ ∑' i : ℤ, ‖c ((i : ℝ) - h / ((m : ℝ) + 1))‖ * DT T (((h : ℝ) - i) * s / m) := by
  have hm1 : 1 ≤ m := by omega
  cases sq
  · exact x4_weight_gen hm1 hprog hT a₀ h (fun t => Real.sin (π * t)) (by fun_prop) (by simp)
      (by simp) cSin (fun u => rfl) (x4_summ cSin x4_cSin_bound)
  · exact x4_weight_gen hm1 hprog hT a₀ h (fun t => Real.sin (π * t) ^ 2) (by fun_prop) (by simp)
      (by simp) cSin2
      (fun u => by
        rw [cSin2]
        exact intervalIntegral.integral_congr (fun t _ => by push_cast; ring))
      (x4_summ cSin2 x4_cSin2_bound)

/-- the expansion as an identity, for a general `f` -/
theorem x4_expand_gen {m x : ℕ} (hm : 1 ≤ m) {ε A₀ ℓ : ℤ} {s : ℕ}
    (hprog : ∀ a : ℤ, square m x ε a ≡ A₀ + (ℓ + a * (s : ℤ)) % (m : ℤ) [ZMOD ((m : ℤ) + 1)])
    {T : ℕ} (hT : 1 ≤ T) (a₀ : ℤ) (h : ℤ) (f : ℝ → ℝ) (hfc : Continuous f) (hf0 : f 0 = 0)
    (hf1 : f 1 = 0) (c : ℝ → ℂ) (hc : ∀ u, c u = ∫ t in (0 : ℝ)..1, (f t : ℂ) * eX (-u * t))
    (hcs : ∀ y : ℝ, Summable (fun i : ℤ => ‖c ((i : ℝ) - y)‖)) :
    HasSum (fun i : ℤ => c ((i : ℝ) - h / ((m : ℝ) + 1)) *
        ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX (((i - h : ℤ) : ℝ) * ((ℓ + (a₀ + κ) * s : ℤ) : ℝ) / m))
      (eX ((h : ℝ) * A₀ / ((m : ℝ) + 1)) * Vsq m x ε (Finset.Icc (a₀ - T + 1) (a₀ + T - 1))
        (fun a => wT T (a - a₀) * f ((((ℓ + a * (s : ℤ)) % (m : ℤ) : ℤ) : ℝ) / m)) h) := by
  have hs := (x4_vsum hm hprog hT a₀ h f hfc hf0 hf1 c hc hcs).mul_left (ee ((h : ℝ) * A₀ / ((m : ℝ) + 1)))
  have hE : ee ((h : ℝ) * A₀ / ((m : ℝ) + 1)) * ee (-(h : ℝ) * A₀ / ((m : ℝ) + 1)) = 1 := by
    rw [← ee_add, show (h : ℝ) * A₀ / ((m : ℝ) + 1) + -(h : ℝ) * A₀ / ((m : ℝ) + 1) = ((0 : ℤ) : ℝ) by
      push_cast; ring, ee_intCast]
  rw [x4_eX]
  convert hs using 1
  funext i
  rw [mul_sum, mul_sum]
  refine Finset.sum_nbij' (fun κ => a₀ + κ) (fun a => a - a₀) ?_ ?_ ?_ ?_ ?_
  · intro κ hκ; simp only [mem_Icc, mem_Ioo] at hκ ⊢; omega
  · intro a ha; simp only [mem_Icc, mem_Ioo] at ha ⊢; omega
  · intro κ _; ring
  · intro a _; ring
  · intro κ _
    rw [show a₀ + κ - a₀ = κ by ring]
    have hz : eX (((i - h : ℤ) : ℝ) * ((ℓ + (a₀ + κ) * s : ℤ) : ℝ) / m) =
        ee (((i : ℝ) - h) * ℓ / m) * ee ((((i : ℝ) - h) * s / m) * ((a₀ + κ : ℤ) : ℝ)) := by
      rw [x4_eX, ← ee_add]; congr 1; push_cast; ring
    rw [hz]
    linear_combination (-(c ((i : ℝ) - h / ((m : ℝ) + 1)) * (wT T κ : ℂ) * ee (((i : ℝ) - h) * ℓ / m) *
      ee ((((i : ℝ) - h) * s / m) * ((a₀ + κ : ℤ) : ℝ)))) * hE

/-- X4b `sq_expand` (Amendment 1; F (7), FB (1), as an identity) -/
theorem sq_expand {m x : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) {ε : ℤ} (hε : ε = 1 ∨ ε = -1)
    {A₀ ℓ : ℤ} (hprog : ∀ a : ℤ, square m x ε a ≡ A₀ + (ℓ + a * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) [ZMOD ((m : ℤ) + 1)])
    {T : ℕ} (hT : 1 ≤ T) (a₀ : ℤ) (sq : Bool) (h : ℤ) :
    let s : ℕ := x ^ 2 % m
    let f : ℝ → ℝ := fun t => if sq then Real.sin (π * t) ^ 2 else Real.sin (π * t)
    let c : ℝ → ℂ := if sq then cSin2 else cSin
    let S : Finset ℤ := Finset.Icc (a₀ - T + 1) (a₀ + T - 1)
    let v : ℤ → ℝ := fun a => wT T (a - a₀) * f ((((ℓ + a * s) % (m : ℤ) : ℤ) : ℝ) / m)
    HasSum (fun i : ℤ => c ((i : ℝ) - h / ((m : ℝ) + 1)) *
        ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX (((i - h : ℤ) : ℝ) * ((ℓ + (a₀ + κ) * s : ℤ) : ℝ) / m))
      (eX ((h : ℝ) * A₀ / ((m : ℝ) + 1)) * Vsq m x ε S v h) := by
  have hm1 : 1 ≤ m := by omega
  cases sq
  · exact x4_expand_gen hm1 hprog hT a₀ h (fun t => Real.sin (π * t)) (by fun_prop) (by simp)
      (by simp) cSin (fun u => rfl) (x4_summ cSin x4_cSin_bound)
  · exact x4_expand_gen hm1 hprog hT a₀ h (fun t => Real.sin (π * t) ^ 2) (by fun_prop) (by simp)
      (by simp) cSin2
      (fun u => by
        rw [cSin2]
        exact intervalIntegral.integral_congr (fun t _ => by push_cast; ring))
      (x4_summ cSin2 x4_cSin2_bound)

/-! ## 5. X5 -/

lemma x5_F_zero (u : ℝ) (hu : 2 ≤ |u|) : Fmin u = 0 := by
  unfold Fmin
  split_ifs with h
  · have h2 : |u| = 2 := le_antisymm h hu
    rw [h2, mul_comm, Real.sin_two_pi]; ring
  · rfl

lemma x5_F_nonneg (u : ℝ) : 0 ≤ Fmin u := by
  unfold Fmin
  split_ifs with h
  · have hs : Real.sin (π * |u|) = -Real.sin (π * (2 - |u|)) := by
      rw [show π * (2 - |u|) = 2 * π - π * |u| by ring, Real.sin_two_pi_sub, neg_neg]
    have hle : Real.sin (π * (2 - |u|)) ≤ π * (2 - |u|) :=
      Real.sin_le (mul_nonneg Real.pi_pos.le (by linarith))
    have h3 : -(2 - |u|) ≤ Real.sin (π * |u|) / π := by
      rw [hs, le_div_iff₀ Real.pi_pos]; nlinarith
    apply div_nonneg _ (by norm_num)
    linarith
  · exact le_refl 0

lemma x5_F_vals (v : ℝ) (h0 : 0 ≤ v) (h1 : v < 1) :
    Fmin (v - 2) = (v - Real.sin (π * v) / π) / 4 ∧
    Fmin (v - 1) = (1 + v + Real.sin (π * v) / π) / 4 ∧
    Fmin v = (2 - v + Real.sin (π * v) / π) / 4 ∧
    Fmin (v + 1) = (1 - v - Real.sin (π * v) / π) / 4 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold Fmin
    rw [abs_of_nonpos (by linarith), if_pos (by linarith),
      show π * -(v - 2) = 2 * π - π * v by ring, Real.sin_two_pi_sub]
    ring
  · unfold Fmin
    rw [abs_of_nonpos (by linarith), if_pos (by linarith),
      show π * -(v - 1) = π - π * v by ring, Real.sin_pi_sub]
    ring
  · unfold Fmin
    rw [abs_of_nonneg h0, if_pos (by linarith)]
  · unfold Fmin
    rw [abs_of_nonneg (by linarith), if_pos (by linarith),
      show π * (v + 1) = π * v + π by ring, Real.sin_add_pi]
    ring

/-- `Σ_k F(t + k) = 1` -/
lemma x5_F_sum (t : ℝ) : Summable (fun k : ℤ => Fmin (t + k)) ∧ ∑' k : ℤ, Fmin (t + k) = 1 := by
  have hf0 : 0 ≤ t - ⌊t⌋ := by have := Int.floor_le t; linarith
  have hf1 : t - ⌊t⌋ < 1 := by have := Int.lt_floor_add_one t; linarith
  have hz : ∀ k : ℤ, k ∉ ({-⌊t⌋ - 2, -⌊t⌋ - 1, -⌊t⌋, -⌊t⌋ + 1} : Finset ℤ) → Fmin (t + k) = 0 := by
    intro k hk
    apply x5_F_zero
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hk
    have : k ≤ -⌊t⌋ - 3 ∨ -⌊t⌋ + 2 ≤ k := by omega
    rcases this with h | h
    · have h' : (k : ℝ) ≤ -⌊t⌋ - 3 := by exact_mod_cast h
      rw [abs_of_neg (by linarith)]; linarith
    · have h' : (-⌊t⌋ + 2 : ℝ) ≤ k := by exact_mod_cast h
      rw [abs_of_pos (by linarith)]; linarith
  refine ⟨summable_of_ne_finset_zero hz, ?_⟩
  rw [tsum_eq_sum hz]
  rw [Finset.sum_insert (by simp only [Finset.mem_insert, Finset.mem_singleton]; omega),
    Finset.sum_insert (by simp only [Finset.mem_insert, Finset.mem_singleton]; omega),
    Finset.sum_insert (by simp only [Finset.mem_singleton]; omega), Finset.sum_singleton]
  obtain ⟨e1, e2, e3, e4⟩ := x5_F_vals (t - ⌊t⌋) hf0 hf1
  rw [show t + ((-⌊t⌋ - 2 : ℤ) : ℝ) = t - ⌊t⌋ - 2 by push_cast; ring,
    show t + ((-⌊t⌋ - 1 : ℤ) : ℝ) = t - ⌊t⌋ - 1 by push_cast; ring,
    show t + ((-⌊t⌋ : ℤ) : ℝ) = t - ⌊t⌋ by push_cast; ring,
    show t + ((-⌊t⌋ + 1 : ℤ) : ℝ) = t - ⌊t⌋ + 1 by push_cast; ring, e1, e2, e3, e4]
  ring

lemma x5_toNat_lt {m : ℕ} (hm : 0 < m) (n : ℤ) : (n % (m : ℤ)).toNat < m := by
  have h1 := Int.emod_nonneg n (by omega : (m : ℤ) ≠ 0)
  have h2 := Int.emod_lt_of_pos n (by omega : (0 : ℤ) < m)
  omega

/-- `(l, u, k) ↦ (l + u + kb, u + k)`, `b = m + 1` -/
def x5_equiv (m : ℕ) (hm : 0 < m) : Fin m × ℤ × ℤ ≃ ℤ × ℤ where
  toFun q := (((q.1 : ℕ) : ℤ) + q.2.1 + q.2.2 * ((m : ℤ) + 1), q.2.1 + q.2.2)
  invFun p := (⟨((p.1 - p.2) % (m : ℤ)).toNat, x5_toNat_lt hm _⟩,
    (p.2 - (p.1 - p.2) / (m : ℤ), (p.1 - p.2) / (m : ℤ)))
  left_inv := by
    rintro ⟨l, u, k⟩
    have hl := l.isLt
    have key : (((l : ℕ) : ℤ) + u + k * ((m : ℤ) + 1)) - (u + k) = ((l : ℕ) : ℤ) + k * m := by ring
    have hmod : (((l : ℕ) : ℤ) + k * m) % (m : ℤ) = ((l : ℕ) : ℤ) := by
      rw [Int.add_mul_emod_self_right, Int.emod_eq_of_lt (by omega) (by omega)]
    have hdiv : (((l : ℕ) : ℤ) + k * m) / (m : ℤ) = k := by
      rw [Int.add_mul_ediv_right _ _ (by omega), Int.ediv_eq_zero_of_lt (by omega) (by omega), zero_add]
    refine Prod.ext (Fin.ext ?_) (Prod.ext ?_ ?_)
    · show ((((l : ℕ) : ℤ) + u + k * ((m : ℤ) + 1) - (u + k)) % (m : ℤ)).toNat = (l : ℕ)
      rw [key, hmod]; simp
    · show (u + k) - (((l : ℕ) : ℤ) + u + k * ((m : ℤ) + 1) - (u + k)) / (m : ℤ) = u
      rw [key, hdiv]; ring
    · show (((l : ℕ) : ℤ) + u + k * ((m : ℤ) + 1) - (u + k)) / (m : ℤ) = k
      rw [key, hdiv]
  right_inv := by
    rintro ⟨h, i⟩
    have h1 := Int.emod_def (h - i) (m : ℤ)
    have h2 : 0 ≤ (h - i) % (m : ℤ) := Int.emod_nonneg _ (by omega)
    refine Prod.ext ?_ ?_
    · show ((((h - i) % (m : ℤ)).toNat : ℕ) : ℤ) + (i - (h - i) / (m : ℤ)) +
          (h - i) / (m : ℤ) * ((m : ℤ) + 1) = h
      rw [Int.toNat_of_nonneg h2]
      linear_combination h1
    · show (i - (h - i) / (m : ℤ)) + (h - i) / (m : ℤ) = i
      ring

lemma x5_equiv_apply (m : ℕ) (hm : 0 < m) (l : Fin m) (u k : ℤ) :
    x5_equiv m hm (l, u, k) = (((l : ℕ) : ℤ) + u + k * ((m : ℤ) + 1), u + k) := rfl

/-- orthogonality: `Σ_{l<m} D_T(ls/m) = m/T` -/
lemma x5_orth {m T s : ℕ} (hm : 0 < m) (hT : 1 ≤ T) (hTm : T ≤ m) (hs : Nat.Coprime s m) :
    ∑ l ∈ range m, DT T ((l : ℝ) * s / m) = m / T := by
  have hcop : IsCoprime (m : ℤ) (s : ℤ) := Nat.isCoprime_iff_coprime.mpr hs.symm
  have key : ((∑ l ∈ range m, DT T ((l : ℝ) * s / m) : ℝ) : ℂ) = ((m / T : ℝ) : ℂ) := by
    push_cast
    simp_rw [← x4_fejer T hT]
    rw [Finset.sum_comm]
    have h1 : ∀ κ ∈ Finset.Ioo (-(T : ℤ)) T, ∑ l ∈ range m, (wT T κ : ℂ) * ee ((l : ℝ) * s / m * κ) =
        if κ = 0 then (m : ℂ) / T else 0 := by
      intro κ hκ
      rw [← mul_sum]
      have hsum : ∑ l ∈ range m, ee ((l : ℝ) * s / m * κ) = ∑ l ∈ range m, ee (((κ * s : ℤ) : ℝ) * l / m) :=
        sum_congr rfl (fun l _ => by congr 1; push_cast; ring)
      have hF := F12.sum_ee_full_period hm (κ * s)
      rw [hsum, hF]
      by_cases hk : κ = 0
      · rw [if_pos hk, if_pos (by rw [hk, zero_mul]; exact dvd_zero _)]
        have hw : wT T κ = 1 / T := by
          unfold wT
          have hT0 : (T : ℝ) ≠ 0 := by exact_mod_cast (show T ≠ 0 by omega)
          rw [hk]
          simp only [Int.cast_zero, abs_zero, sub_zero]
          rw [max_eq_right (Nat.cast_nonneg T)]
          field_simp
        rw [hw]; push_cast; ring
      · rw [if_neg hk, if_neg, mul_zero]
        intro hd
        apply hk
        have hd' : (m : ℤ) ∣ κ := hcop.dvd_of_dvd_mul_right hd
        rw [Finset.mem_Ioo] at hκ
        exact Int.eq_zero_of_abs_lt_dvd hd' (abs_lt.mpr ⟨by omega, by omega⟩)
    rw [sum_congr rfl h1, Finset.sum_ite_eq', if_pos (by rw [Finset.mem_Ioo]; omega)]
  exact_mod_cast key

/-- X5 for a general weight `φ` with `Σ_k φ(y + kb) ≤ κ` -/
theorem x5_gen {m T s : ℕ} (hm : 2 ≤ m) (hT : 1 ≤ T) (hTm : T ≤ m) (hs : Nat.Coprime s m) (c : ℝ → ℂ)
    (L : ℝ)
    (hL : ∀ t : ℝ, Summable (fun u : ℤ => ‖c ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - t))‖) ∧
      ∑' u : ℤ, ‖c ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - t))‖ ≤ L)
    (φ : ℤ → ℝ) (hφ : ∀ h, 0 ≤ φ h) (κ : ℝ)
    (hκ : ∀ y : ℤ, Summable (fun k : ℤ => φ (y + k * ((m : ℤ) + 1))) ∧
      ∑' k : ℤ, φ (y + k * ((m : ℤ) + 1)) ≤ κ) :
    ∑' h : ℤ, φ h * ∑' i : ℤ, ‖c ((i : ℝ) - h / ((m : ℝ) + 1))‖ * DT T (((h : ℝ) - i) * s / m) ≤
      κ * L * m / T := by
  have hm0 : 0 < m := by omega
  have hmr : (m : ℝ) ≠ 0 := by exact_mod_cast hm0.ne'
  have hb0 : (m : ℝ) + 1 ≠ 0 := by positivity
  have hκ0 : 0 ≤ κ := le_trans (tsum_nonneg (fun k => hφ _)) (hκ 0).2
  have hL0 : 0 ≤ L := le_trans (tsum_nonneg (fun u => norm_nonneg _)) (hL 0).2
  set N : ℤ × ℤ → ℝ := fun p => φ p.1 * (‖c ((p.2 : ℝ) - p.1 / ((m : ℝ) + 1))‖ *
    DT T (((p.1 : ℝ) - p.2) * s / m)) with hN
  have hNdef : ∀ h i : ℤ, N (h, i) = φ h * (‖c ((i : ℝ) - h / ((m : ℝ) + 1))‖ *
      DT T (((h : ℝ) - i) * s / m)) := fun h i => rfl
  have hN0 : ∀ p, 0 ≤ N p := fun p =>
    mul_nonneg (hφ _) (mul_nonneg (norm_nonneg _) (x4_DT_nonneg _ _))
  have hNe : ∀ (l : Fin m) (u k : ℤ), N (x5_equiv m hm0 (l, u, k)) =
      DT T (((l : ℕ) : ℝ) * s / m) * (‖c ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - ((l : ℕ) : ℝ) / m))‖ *
        φ (((l : ℕ) : ℤ) + u + k * ((m : ℤ) + 1))) := by
    intro l u k
    rw [x5_equiv_apply, hNdef]
    have h1 : (((u + k : ℤ)) : ℝ) - ((((l : ℕ) : ℤ) + u + k * ((m : ℤ) + 1) : ℤ) : ℝ) / ((m : ℝ) + 1) =
        (m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - ((l : ℕ) : ℝ) / m) := by
      push_cast; field_simp; ring
    have h2 : (((((l : ℕ) : ℤ) + u + k * ((m : ℤ) + 1) : ℤ) : ℝ) - ((u + k : ℤ) : ℝ)) * s / m =
        ((l : ℕ) : ℝ) * s / m + ((k * s : ℤ) : ℝ) := by
      push_cast; field_simp; ring
    rw [h1, h2, x4_DT_add_int T hT]
    ring
  have hE : ∑' p, ENNReal.ofReal (N p) ≤ ENNReal.ofReal (κ * L * m / T) := by
    rw [← (x5_equiv m hm0).tsum_eq, ENNReal.tsum_prod', tsum_fintype]
    calc ∑ l : Fin m, ∑' uk : ℤ × ℤ, ENNReal.ofReal (N (x5_equiv m hm0 (l, uk)))
        ≤ ∑ l : Fin m, ENNReal.ofReal (DT T (((l : ℕ) : ℝ) * s / m) * (L * κ)) := by
          refine Finset.sum_le_sum (fun l _ => ?_)
          rw [ENNReal.tsum_prod']
          have hD := x4_DT_nonneg T (((l : ℕ) : ℝ) * s / m)
          calc ∑' u : ℤ, ∑' k : ℤ, ENNReal.ofReal (N (x5_equiv m hm0 (l, u, k)))
              = ∑' u : ℤ, ∑' k : ℤ, ENNReal.ofReal (DT T (((l : ℕ) : ℝ) * s / m)) *
                  (ENNReal.ofReal ‖c ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - ((l : ℕ) : ℝ) / m))‖ *
                    ENNReal.ofReal (φ (((l : ℕ) : ℤ) + u + k * ((m : ℤ) + 1)))) := by
                refine tsum_congr (fun u => tsum_congr (fun k => ?_))
                rw [hNe, ENNReal.ofReal_mul hD, ENNReal.ofReal_mul (norm_nonneg _)]
            _ = ENNReal.ofReal (DT T (((l : ℕ) : ℝ) * s / m)) * ∑' u : ℤ,
                  ENNReal.ofReal ‖c ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - ((l : ℕ) : ℝ) / m))‖ *
                    ∑' k : ℤ, ENNReal.ofReal (φ (((l : ℕ) : ℤ) + u + k * ((m : ℤ) + 1))) := by
                rw [← ENNReal.tsum_mul_left]
                refine tsum_congr (fun u => ?_)
                rw [ENNReal.tsum_mul_left, ENNReal.tsum_mul_left]
            _ ≤ ENNReal.ofReal (DT T (((l : ℕ) : ℝ) * s / m)) * ∑' u : ℤ,
                  ENNReal.ofReal ‖c ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - ((l : ℕ) : ℝ) / m))‖ *
                    ENNReal.ofReal κ := by
                refine mul_le_mul' le_rfl (ENNReal.tsum_le_tsum (fun u => mul_le_mul' le_rfl ?_))
                rw [← ENNReal.ofReal_tsum_of_nonneg (fun k => hφ _) (hκ _).1]
                exact ENNReal.ofReal_le_ofReal (hκ _).2
            _ = ENNReal.ofReal (DT T (((l : ℕ) : ℝ) * s / m)) * (ENNReal.ofReal (∑' u : ℤ,
                  ‖c ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - ((l : ℕ) : ℝ) / m))‖) * ENNReal.ofReal κ) := by
                rw [ENNReal.tsum_mul_right, ENNReal.ofReal_tsum_of_nonneg (fun u => norm_nonneg _) (hL _).1]
            _ ≤ ENNReal.ofReal (DT T (((l : ℕ) : ℝ) * s / m)) * (ENNReal.ofReal L * ENNReal.ofReal κ) := by
                exact mul_le_mul' le_rfl (mul_le_mul' (ENNReal.ofReal_le_ofReal (hL _).2) le_rfl)
            _ = ENNReal.ofReal (DT T (((l : ℕ) : ℝ) * s / m) * (L * κ)) := by
                rw [ENNReal.ofReal_mul hD, ENNReal.ofReal_mul hL0]
      _ = ENNReal.ofReal (κ * L * m / T) := by
          rw [← ENNReal.ofReal_sum_of_nonneg (fun l _ => mul_nonneg (x4_DT_nonneg _ _)
            (mul_nonneg hL0 hκ0))]
          congr 1
          rw [← Finset.sum_mul, Fin.sum_univ_eq_sum_range (fun l => DT T ((l : ℝ) * s / m)) m,
            x5_orth hm0 hT hTm hs]
          ring
  have hne : ∑' p, ENNReal.ofReal (N p) ≠ ⊤ := ne_top_of_le_ne_top ENNReal.ofReal_ne_top hE
  have hsN : Summable N :=
    (ENNReal.summable_toReal hne).congr (fun p => ENNReal.toReal_ofReal (hN0 p))
  have hle : ∑' p, N p ≤ κ * L * m / T := by
    have h1 : ∑' p, N p = (∑' p, ENNReal.ofReal (N p)).toReal := by
      rw [ENNReal.tsum_toReal_eq (fun _ => ENNReal.ofReal_ne_top)]
      exact tsum_congr (fun p => (ENNReal.toReal_ofReal (hN0 p)).symm)
    rw [h1]
    have h2 := ENNReal.toReal_mono ENNReal.ofReal_ne_top hE
    rwa [ENNReal.toReal_ofReal (by positivity)] at h2
  calc ∑' h : ℤ, φ h * ∑' i : ℤ, ‖c ((i : ℝ) - h / ((m : ℝ) + 1))‖ * DT T (((h : ℝ) - i) * s / m)
      = ∑' h : ℤ, ∑' i : ℤ, N (h, i) := by
        refine tsum_congr (fun h => ?_)
        rw [← tsum_mul_left]
    _ = ∑' p, N p := (hsN.tsum_prod' (fun h => hsN.prod_factor h)).symm
    _ ≤ _ := hle

/-- X5 `sq_mass` (F §3.1, FB §3) -/
theorem sq_mass {m T s : ℕ} (hm : 2 ≤ m) (hT : 1 ≤ T) (hTm : T ≤ m) (hs : Nat.Coprime s m) (c : ℝ → ℂ) (L : ℝ)
    (hL : ∀ t : ℝ, Summable (fun u : ℤ => ‖c ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - t))‖) ∧
      ∑' u : ℤ, ‖c ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - t))‖ ≤ L) :
    ∑' h : ℤ, Fmin ((h : ℝ) / ((m : ℝ) + 1)) *
      ∑' i : ℤ, ‖c ((i : ℝ) - h / ((m : ℝ) + 1))‖ * DT T (((h : ℝ) - i) * s / m) ≤ L * m / T := by
  have hb0 : (m : ℝ) + 1 ≠ 0 := by positivity
  have h := x5_gen hm hT hTm hs c L hL (fun h : ℤ => Fmin ((h : ℝ) / ((m : ℝ) + 1)))
    (fun h => x5_F_nonneg _) 1 (by
      intro y
      have e : ∀ k : ℤ, Fmin ((((y + k * ((m : ℤ) + 1)) : ℤ) : ℝ) / ((m : ℝ) + 1)) =
          Fmin ((y : ℝ) / ((m : ℝ) + 1) + k) := by
        intro k; congr 1; push_cast; field_simp
      simp only [e]
      exact ⟨(x5_F_sum _).1, (x5_F_sum _).2.le⟩)
  rw [one_mul] at h
  exact h

end F12S.R10
