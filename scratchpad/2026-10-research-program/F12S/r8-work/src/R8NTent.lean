import R8Defs
import R8SFcut
import R6Costs

/-!
# Round 8, track N, leg N1: group T (tents and aliases, SL (6)–(7))

Statements exactly as in `sketch/round8/R8Layer.lean` (namespace `F12S.R8`): `alias_sum`, `Ycoef_bounds`,
`Ycoef_hasSum`, `xw_evenW`, `yw_evenW`. Proofs: the transform of the squared tent (`tent2_ft`), Poisson summation
for `Ycoef_hasSum`, and for `alias_sum` the Fourier series of round 8's Lemma F (i) (`R8SFcut`) at radius `a/g`,
integrated against the tent (dominated convergence). Our own names: `tent2T`, `sincR_sq`, `sincR_neg`,
`tent2_cos_integral`, `tent2_ft`, `Ycoef_eq`, `Ycoef_nonneg`, `Ycoef_neg`, `Ycoef_summable`, `round_small`.
-/

namespace F12S.R8

open Real Finset F12S F12S.R6 WeylTop
open scoped FourierTransform

/-- the transform of the squared tent `(1 − |t|/A)₊²` at `ξ` -/
noncomputable def tent2T (A ξ : ℝ) : ℝ :=
  if ξ = 0 then 2 * A / 3 else (1 - sincR (2 * A * ξ)) / (π ^ 2 * A * ξ ^ 2)

theorem sincR_sq (x : ℝ) : sincR x ^ 2 = S.sinc2 x := by
  unfold sincR S.sinc2; split_ifs <;> ring

theorem sincR_neg (x : ℝ) : sincR (-x) = sincR x := by
  unfold sincR
  by_cases h : x = 0
  · simp [h]
  · rw [if_neg (neg_ne_zero.mpr h), if_neg h, mul_neg, Real.sin_neg, neg_div_neg_eq]

theorem Ycoef_eq (a : ℝ) (i : ℤ) : Ycoef a i = tent2T a i := by
  unfold Ycoef tent2T
  simp only [Int.cast_eq_zero]

theorem tent2T_neg (A ξ : ℝ) : tent2T A (-ξ) = tent2T A ξ := by
  unfold tent2T
  simp only [neg_eq_zero, mul_neg, sincR_neg, neg_sq]

/-! ## T2 -/

theorem Ycoef_bounds {a : ℝ} (ha : 0 < a) (ha2 : a ≤ 1 / 2) {i : ℤ} (hi : i ≠ 0) :
    0 ≤ Ycoef a i ∧ Ycoef a i ≤ 1 / (2 * π ^ 2 * a ^ 2 * (i : ℝ) ^ 2) := by
  have hi' : (i : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hi
  have hx : 2 * a * (i : ℝ) ≠ 0 := mul_ne_zero (mul_ne_zero two_ne_zero ha.ne') hi'
  have hpx : π * (2 * a * (i : ℝ)) ≠ 0 := mul_ne_zero pi_ne_zero hx
  have hD : 0 < π ^ 2 * a * (i : ℝ) ^ 2 := by
    have := pow_pos pi_pos 2
    have h2 : 0 < (i : ℝ) ^ 2 := lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 hi'))
    positivity
  unfold Ycoef
  rw [if_neg hi]
  unfold sincR
  rw [if_neg hx]
  set s := Real.sin (π * (2 * a * (i : ℝ))) / (π * (2 * a * (i : ℝ))) with hs
  have hpos : 0 < |π * (2 * a * (i : ℝ))| := abs_pos.mpr hpx
  have habs : |s| ≤ 1 := by
    rw [hs, abs_div, div_le_one hpos]
    exact Real.abs_sin_le_abs
  have hsin : |Real.sin (π * (2 * a * (i : ℝ)))| ≤ π * |(i : ℝ)| * (1 - 2 * a) := by
    rw [show π * (2 * a * (i : ℝ)) = (i : ℝ) * π - π * (i : ℝ) * (1 - 2 * a) by ring, Real.sin_sub,
      Real.sin_int_mul_pi, zero_mul, zero_sub, abs_neg, abs_mul]
    calc |Real.cos ((i : ℝ) * π)| * |Real.sin (π * (i : ℝ) * (1 - 2 * a))|
        ≤ 1 * |π * (i : ℝ) * (1 - 2 * a)| :=
          mul_le_mul (Real.abs_cos_le_one _) Real.abs_sin_le_abs (abs_nonneg _) zero_le_one
      _ = π * |(i : ℝ)| * (1 - 2 * a) := by
          rw [one_mul, abs_mul, abs_mul, abs_of_pos pi_pos, abs_of_nonneg (by linarith : (0 : ℝ) ≤ 1 - 2 * a)]
  have hs2 : |s| * (2 * a) ≤ 1 - 2 * a := by
    have e : |π * (2 * a * (i : ℝ))| = π * |(i : ℝ)| * (2 * a) := by
      rw [abs_mul, abs_mul, abs_of_pos pi_pos, abs_of_pos (by linarith : (0 : ℝ) < 2 * a)]; ring
    have hpi : 0 < π * |(i : ℝ)| := mul_pos pi_pos (abs_pos.mpr hi')
    rw [hs, abs_div, e]
    rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
    calc |Real.sin (π * (2 * a * (i : ℝ)))| * (2 * a) ≤ π * |(i : ℝ)| * (1 - 2 * a) * (2 * a) :=
          mul_le_mul_of_nonneg_right hsin (by linarith)
      _ = (1 - 2 * a) * (π * |(i : ℝ)| * (2 * a)) := by ring
  have hneg : -s * (2 * a) ≤ 1 - 2 * a :=
    le_trans (mul_le_mul_of_nonneg_right (neg_le_abs s) (by linarith)) hs2
  constructor
  · apply div_nonneg _ hD.le
    linarith [le_abs_self s]
  · rw [div_le_div_iff₀ hD (by positivity)]
    nlinarith [mul_le_mul_of_nonneg_left hneg hD.le]

theorem Ycoef_nonneg {a : ℝ} (ha : 0 < a) (ha2 : a ≤ 1 / 2) (i : ℤ) : 0 ≤ Ycoef a i := by
  by_cases hi : i = 0
  · unfold Ycoef; rw [if_pos hi]; positivity
  · exact (Ycoef_bounds ha ha2 hi).1

theorem Ycoef_neg (a : ℝ) (i : ℤ) : Ycoef a (-i) = Ycoef a i := by
  rw [Ycoef_eq, Ycoef_eq, Int.cast_neg, tent2T_neg]

theorem Ycoef_summable {a : ℝ} (ha : 0 < a) (ha2 : a ≤ 1 / 2) : Summable (Ycoef a) := by
  have hg : Summable (fun n : ℤ => (1 / (2 * π ^ 2 * a ^ 2)) * (1 / (n : ℝ) ^ 2)) :=
    (Real.summable_one_div_int_pow.mpr (by norm_num)).mul_left _
  refine Summable.of_norm_bounded_eventually hg ?_
  filter_upwards [(Set.finite_singleton (0 : ℤ)).compl_mem_cofinite] with n hn
  simp only [Set.mem_compl_iff, Set.mem_singleton_iff] at hn
  rw [Real.norm_eq_abs, abs_of_nonneg (Ycoef_nonneg ha ha2 n)]
  have hb := (Ycoef_bounds ha ha2 hn).2
  have hn' : (n : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hn
  have hπ : π ≠ 0 := pi_ne_zero
  have ha' : a ≠ 0 := ha.ne'
  calc Ycoef a n ≤ 1 / (2 * π ^ 2 * a ^ 2 * (n : ℝ) ^ 2) := hb
    _ = _ := by field_simp

/-! ## The squared tent -/

theorem tent2_cos_integral {A : ℝ} (hA : 0 < A) (ξ : ℝ) :
    ∫ v in (0 : ℝ)..A, 2 * (1 - v / A) ^ 2 * Real.cos (2 * π * ξ * v) = tent2T A ξ := by
  have hA' : A ≠ 0 := hA.ne'
  have h1 : ∀ v : ℝ, HasDerivAt (fun v : ℝ => 1 - v / A) (-(1 / A)) v := by
    intro v
    have := ((hasDerivAt_id' v).div_const A).const_sub 1
    exact this.congr_deriv (by ring)
  by_cases hξ : ξ = 0
  · subst hξ
    simp only [mul_zero, zero_mul, Real.cos_zero, mul_one, tent2T, ↓reduceIte]
    have hd : ∀ v ∈ Set.uIcc (0 : ℝ) A,
        HasDerivAt (fun v : ℝ => -(2 * A / 3) * (1 - v / A) ^ 3) (2 * (1 - v / A) ^ 2) v := by
      intro v _
      have h := ((h1 v).pow 3).const_mul (-(2 * A / 3))
      refine h.congr_deriv ?_
      rw [show (3 : ℕ) - 1 = 2 from rfl]
      push_cast
      field_simp
      try ring
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd
      (by apply Continuous.intervalIntegrable; fun_prop)]
    simp only [div_self hA', sub_self, zero_div, sub_zero]
    ring
  · have hπ : π ≠ 0 := pi_ne_zero
    have hd : ∀ v ∈ Set.uIcc (0 : ℝ) A, HasDerivAt
        (fun v : ℝ => 2 * ((1 - v / A) ^ 2 * Real.sin (2 * π * ξ * v) / (2 * π * ξ) -
          2 * (1 - v / A) * Real.cos (2 * π * ξ * v) / (A * (2 * π * ξ) ^ 2) -
          2 * Real.sin (2 * π * ξ * v) / (A ^ 2 * (2 * π * ξ) ^ 3)))
        (2 * (1 - v / A) ^ 2 * Real.cos (2 * π * ξ * v)) v := by
      intro v _
      have hlin : HasDerivAt (fun v : ℝ => 2 * π * ξ * v) (2 * π * ξ * 1) v :=
        (hasDerivAt_id' v).const_mul (2 * π * ξ)
      have hq := (h1 v).pow 2
      have t1 := (hq.mul hlin.sin).div_const (2 * π * ξ)
      have t2 := (((h1 v).const_mul 2).mul hlin.cos).div_const (A * (2 * π * ξ) ^ 2)
      have t3 := (hlin.sin.const_mul 2).div_const (A ^ 2 * (2 * π * ξ) ^ 3)
      have h := ((t1.sub t2).sub t3).const_mul 2
      refine h.congr_deriv ?_
      rw [show (2 : ℕ) - 1 = 1 from rfl, pow_one]
      simp only [Pi.pow_apply, Pi.mul_apply]
      push_cast
      field_simp
      ring
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd
      (by apply Continuous.intervalIntegrable; fun_prop)]
    have hx : 2 * A * ξ ≠ 0 := mul_ne_zero (mul_ne_zero two_ne_zero hA') hξ
    simp only [tent2T, if_neg hξ, sincR, if_neg hx, div_self hA', sub_self, mul_zero, Real.sin_zero,
      Real.cos_zero, zero_div, sub_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
      zero_mul, one_pow, one_mul, mul_one]
    rw [show 2 * π * ξ * A = π * (2 * A * ξ) by ring]
    field_simp
    ring

theorem tent2_ft {A : ℝ} (hA : 0 < A) (ξ : ℝ) :
    ∫ v in (-A)..A, ((((1 - |v| / A) ^ 2 : ℝ)) : ℂ) * ee (ξ * v) = ((tent2T A ξ : ℝ) : ℂ) := by
  have hint : ∀ a b : ℝ, IntervalIntegrable (fun v : ℝ => ((((1 - |v| / A) ^ 2 : ℝ)) : ℂ) * ee (ξ * v))
      MeasureTheory.volume a b := by
    intro a b; apply Continuous.intervalIntegrable; unfold ee; fun_prop
  have hint' : ∀ a b : ℝ, IntervalIntegrable
      (fun v : ℝ => ((((1 - |v| / A) ^ 2 : ℝ)) : ℂ) * ee (-(ξ * v))) MeasureTheory.volume a b := by
    intro a b; apply Continuous.intervalIntegrable; unfold ee; fun_prop
  rw [← intervalIntegral.integral_add_adjacent_intervals (hint (-A) 0) (hint 0 A)]
  have hneg : ∫ v in (-A)..0, ((((1 - |v| / A) ^ 2 : ℝ)) : ℂ) * ee (ξ * v) =
      ∫ v in (0 : ℝ)..A, ((((1 - |v| / A) ^ 2 : ℝ)) : ℂ) * ee (-(ξ * v)) := by
    have h := intervalIntegral.integral_comp_neg (a := 0) (b := A)
      (f := fun v : ℝ => ((((1 - |v| / A) ^ 2 : ℝ)) : ℂ) * ee (ξ * v))
    simp only [neg_zero, abs_neg, mul_neg] at h
    exact h.symm
  rw [hneg, ← intervalIntegral.integral_add (hint' _ _) (hint _ _)]
  have e : Set.EqOn (fun v : ℝ => ((((1 - |v| / A) ^ 2 : ℝ)) : ℂ) * ee (-(ξ * v)) +
      ((((1 - |v| / A) ^ 2 : ℝ)) : ℂ) * ee (ξ * v))
      (fun v : ℝ => ((2 * (1 - v / A) ^ 2 * Real.cos (2 * π * ξ * v) : ℝ) : ℂ)) (Set.uIcc 0 A) := by
    intro v hv
    have hv0 : 0 ≤ v := by rw [Set.uIcc_of_le hA.le] at hv; exact hv.1
    simp only []
    rw [abs_of_nonneg hv0, show 2 * π * ξ * v = 2 * π * (ξ * v) by ring]
    simp only [Complex.ofReal_mul, Complex.ofReal_ofNat]
    rw [cos_ee]
    ring
  rw [intervalIntegral.integral_congr e, intervalIntegral.integral_ofReal, tent2_cos_integral hA]

/-! ## T3: `Σ Y_i = 1` by Poisson summation -/

/-- the squared tent on ℝ -/
noncomputable def tent2C (a : ℝ) (t : ℝ) : ℂ := (((max 0 (1 - |t| / a)) ^ 2 : ℝ) : ℂ)

theorem tent2C_out {a : ℝ} (ha : 0 < a) {t : ℝ} (ht : a ≤ |t|) : tent2C a t = 0 := by
  unfold tent2C
  rw [max_eq_left (by rw [sub_nonpos, le_div_iff₀ ha]; linarith)]
  simp

theorem tent2C_ft {a : ℝ} (ha : 0 < a) (w : ℝ) : 𝓕 (tent2C a) w = ((tent2T a w : ℝ) : ℂ) := by
  rw [Real.fourier_real_eq_integral_exp_smul]
  have hz : ∀ v, v ∉ Set.Ioc (-a) a →
      Complex.exp (↑(-2 * π * v * w) * Complex.I) • tent2C a v = 0 := by
    intro v hv
    rw [tent2C_out ha, smul_zero]
    simp only [Set.mem_Ioc, not_and_or, not_lt, not_le] at hv
    rw [le_abs]
    rcases hv with h | h
    · right; linarith
    · left; linarith
  rw [← MeasureTheory.setIntegral_eq_integral_of_forall_compl_eq_zero hz,
    ← intervalIntegral.integral_of_le (by linarith)]
  rw [← tent2T_neg, ← tent2_ft ha (-w)]
  apply intervalIntegral.integral_congr
  intro v hv
  rw [Set.uIcc_of_le (by linarith)] at hv
  have hv' : |v| ≤ a := abs_le.mpr hv
  simp only [tent2C, smul_eq_mul]
  rw [max_eq_right (by rw [sub_nonneg, div_le_one ha]; exact hv')]
  unfold ee
  rw [mul_comm]
  congr 2
  push_cast
  ring

theorem Ycoef_hasSum {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2) : HasSum (Ycoef a) 1 := by
  have hY := Ycoef_summable ha ha2.le
  have hS : Summable fun n : ℤ => 𝓕 (tent2C a) n :=
    (Complex.summable_ofReal.mpr hY).congr (fun n => by rw [tent2C_ft ha, Ycoef_eq])
  have hcont : Continuous (tent2C a) := by
    have h1 : Continuous (fun t : ℝ => max 0 (1 - |t| / a)) :=
      continuous_const.max (continuous_const.sub (continuous_abs.div_const _))
    exact Complex.continuous_ofReal.comp (h1.pow 2)
  have hO : Asymptotics.IsBigO (Filter.cocompact ℝ) (tent2C a) (fun x : ℝ => |x| ^ (-(2 : ℝ))) := by
    have hev : tent2C a =ᶠ[Filter.cocompact ℝ] (fun _ => (0 : ℂ)) := by
      filter_upwards [(isCompact_Icc (a := -a) (b := a)).compl_mem_cocompact] with x hx
      apply tent2C_out ha
      simp only [Set.mem_compl_iff, Set.mem_Icc, not_and_or, not_le] at hx
      rw [le_abs]
      rcases hx with h | h
      · right; linarith
      · left; linarith
    exact hev.trans_isBigO (Asymptotics.isBigO_zero _ _)
  have hP := Real.tsum_eq_tsum_fourier_of_rpow_decay_of_summable hcont (b := 2) (by norm_num) hO hS 0
  have hL : ∑' n : ℤ, tent2C a (0 + n) = 1 := by
    rw [tsum_eq_single 0]
    · simp [tent2C]
    · intro n hn
      apply tent2C_out ha
      have : (1 : ℝ) ≤ |(n : ℝ)| := by
        rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hn
      rw [zero_add]; linarith
  have hR : ∑' n : ℤ, 𝓕 (tent2C a) n * fourier n ((0 : ℝ) : UnitAddCircle) =
      ((∑' n : ℤ, Ycoef a n : ℝ) : ℂ) := by
    rw [Complex.ofReal_tsum]
    apply tsum_congr
    intro n
    rw [S.fourier_ee, mul_zero, tent2C_ft ha, ← Ycoef_eq]
    unfold ee
    simp
  rw [hL, hR] at hP
  have h1 : ∑' n : ℤ, Ycoef a n = 1 := by exact_mod_cast hP.symm
  rw [← h1]
  exact hY.hasSum

/-! ## T4, T5 -/

theorem xw_evenW {w h : ℝ} (hh : 0 < h) : EvenW (fun j => |coef w h j|) :=
  ⟨fun _ => abs_nonneg _, fun n => by simp only [coef_neg], coef_summable hh, sqrt_coef_summable hh⟩

theorem yw_evenW {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2) : EvenW (Ycoef a) := by
  refine ⟨Ycoef_nonneg ha ha2.le, Ycoef_neg a, Ycoef_summable ha ha2.le, ?_⟩
  have hs : Summable (fun j : ℤ => 1 / (2 * π ^ 2 * a ^ 2) * |(j : ℝ)| ^ (-(3 / 2 : ℝ))) :=
    (summable_abs_int_rpow (by norm_num : (1 : ℝ) < 3 / 2)).mul_left _
  refine Summable.of_nonneg_of_le
    (fun j => mul_nonneg (Real.sqrt_nonneg _) (Ycoef_nonneg ha ha2.le j)) (fun j => ?_) hs
  by_cases hj : j = 0
  · subst hj; simp
  have hj' : (0 : ℝ) < |(j : ℝ)| := abs_pos.mpr (Int.cast_ne_zero.mpr hj)
  have hc := (Ycoef_bounds ha ha2.le hj).2
  have e : |(j : ℝ)| ^ (-(3 / 2 : ℝ)) = Real.sqrt |(j : ℝ)| / (j : ℝ) ^ 2 := by
    rw [show (-(3 / 2 : ℝ)) = (1 / 2 : ℝ) - 2 by norm_num, Real.rpow_sub hj', Real.sqrt_eq_rpow,
      show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, Real.rpow_natCast, sq_abs]
  rw [e]
  have hπ : π ≠ 0 := pi_ne_zero
  have ha' : a ≠ 0 := ha.ne'
  calc Real.sqrt |(j : ℝ)| * Ycoef a j ≤ Real.sqrt |(j : ℝ)| * (1 / (2 * π ^ 2 * a ^ 2 * (j : ℝ) ^ 2)) :=
        mul_le_mul_of_nonneg_left hc (Real.sqrt_nonneg _)
    _ = 1 / (2 * π ^ 2 * a ^ 2) * (Real.sqrt |(j : ℝ)| / (j : ℝ) ^ 2) := by
        field_simp

/-! ## T1: the alias sum -/

theorem round_small {v : ℝ} (hv : |v| < 1 / 2) : round v = 0 := by
  rw [round_eq, Int.floor_eq_iff]
  have := abs_lt.mp hv
  constructor <;> push_cast <;> linarith

theorem alias_sum (g : ℕ) (hg : 1 ≤ g) {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2) (β : ℝ) (i : ℤ) :
    HasSum (fun s : ℤ => Hs a (β + s / g) * Hs a (i - β - s / g) / g) (Ycoef a i) := by
  have hg0 : (0 : ℝ) < g := by exact_mod_cast hg
  have hg1 : (1 : ℝ) ≤ g := by exact_mod_cast hg
  have hg' : (g : ℝ) ≠ 0 := hg0.ne'
  set A : ℝ := a / g with hAdef
  have hA : 0 < A := div_pos ha hg0
  have hAa : A ≤ a := div_le_self ha.le hg1
  have hA2 : A < 1 / 2 := lt_of_le_of_lt hAa ha2
  have hgA : (g : ℝ) * A = a := by rw [hAdef]; field_simp
  set l1 : ℝ := -((g : ℝ) * β) with hl1
  set l2 : ℝ := (g : ℝ) * i - (g : ℝ) * β with hl2
  -- the two factors as rescaled Lemma F coefficients
  have f1 : ∀ s : ℤ, Hs a (β + s / g) = g * (A * S.sinc2 (A * (s - l1))) := by
    intro s
    unfold Hs
    rw [sincR_sq, show A * ((s : ℝ) - l1) = a * (β + s / g) by rw [hl1, hAdef]; field_simp; ring,
      ← mul_assoc, hgA]
  have f2 : ∀ s : ℤ, Hs a (i - β - s / g) = g * (A * S.sinc2 (A * (s - l2))) := by
    intro s
    unfold Hs
    rw [sincR_sq, show A * ((s : ℝ) - l2) = -(a * (i - β - s / g)) by rw [hl2, hAdef]; field_simp; ring,
      S.sinc2_neg, ← mul_assoc, hgA]
  -- the second coefficient as an integral
  have c2int : ∀ s : ℤ, ((A * S.sinc2 (A * (s - l2)) : ℝ) : ℂ) =
      ∫ v in (-A)..A, (((1 - |v| / A : ℝ)) : ℂ) * ee ((s - l2) * v) := by
    intro s; rw [S.tent_ft hA]
  -- dominated convergence
  set F : ℤ → ℝ → ℂ := fun s v => ((A * S.sinc2 (A * (s - l1)) : ℝ) : ℂ) * ee (s * v) *
    ((((1 - |v| / A : ℝ)) : ℂ) * ee (-l2 * v)) with hF
  set f : ℝ → ℂ := fun v => ((S.cutL A v : ℝ) : ℂ) * ee (l1 * (v - round v)) *
    ((((1 - |v| / A : ℝ)) : ℂ) * ee (-l2 * v)) with hf
  have hDC : HasSum (fun s => ∫ v in (-A)..A, F s v) (∫ v in (-A)..A, f v) := by
    refine intervalIntegral.hasSum_integral_of_dominated_convergence
      (fun s _ => A * S.sinc2 (A * (s - l1))) ?_ ?_ ?_ ?_ ?_
    · intro s
      apply Continuous.aestronglyMeasurable
      simp only [hF]; unfold ee; fun_prop
    · intro s
      refine Filter.Eventually.of_forall (fun v hv => ?_)
      have hv' : |v| ≤ A := by
        rw [Set.uIoc_of_le (by linarith)] at hv
        exact abs_le.mpr ⟨hv.1.le, hv.2⟩
      have h0 : 0 ≤ 1 - |v| / A := by rw [sub_nonneg, div_le_one hA]; exact hv'
      have h1 : 1 - |v| / A ≤ 1 := by
        have := div_nonneg (abs_nonneg v) hA.le; linarith
      simp only [hF]
      rw [norm_mul, norm_mul, norm_mul, norm_ee, norm_ee, Complex.norm_real, Complex.norm_real,
        Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg h0,
        abs_of_nonneg (mul_nonneg hA.le (S.sinc2_nonneg _))]
      have := mul_nonneg hA.le (S.sinc2_nonneg (A * ((s : ℝ) - l1)))
      nlinarith
    · exact Filter.Eventually.of_forall (fun v _ => S.coef_summable hA l1)
    · exact intervalIntegrable_const
    · exact Filter.Eventually.of_forall (fun v _ => (S.lemmaF_i hA hA2 l1 v).mul_right _)
  -- the terms
  have hFs : ∀ s : ℤ, ∫ v in (-A)..A, F s v =
      (((A * S.sinc2 (A * (s - l1))) * (A * S.sinc2 (A * (s - l2))) : ℝ) : ℂ) := by
    intro s
    rw [Complex.ofReal_mul, c2int s, ← intervalIntegral.integral_const_mul]
    apply intervalIntegral.integral_congr
    intro v _
    simp only [hF]
    rw [show ((s : ℝ) - l2) * v = s * v + -l2 * v by ring, ee_add]
    ring
  -- the limit
  have hfv : ∫ v in (-A)..A, f v = ((tent2T A ((g : ℝ) * i) : ℝ) : ℂ) := by
    rw [← tent2T_neg, ← tent2_ft hA]
    apply intervalIntegral.integral_congr
    intro v hv
    rw [Set.uIcc_of_le (by linarith)] at hv
    have hv' : |v| ≤ A := abs_le.mpr hv
    have h0 : 0 ≤ 1 - |v| / A := by rw [sub_nonneg, div_le_one hA]; exact hv'
    have hr : round v = 0 := round_small (by linarith)
    have hc : S.cutL A v = 1 - |v| / A := by
      unfold S.cutL distInt
      rw [hr, Int.cast_zero, sub_zero, max_eq_right h0]
    simp only [hf]
    rw [hc, hr, Int.cast_zero, sub_zero,
      show -((g : ℝ) * i) * v = l1 * v + -l2 * v by rw [hl1, hl2]; ring, ee_add]
    push_cast
    ring
  rw [funext hFs, hfv] at hDC
  have hR := (Complex.hasSum_ofReal.mp hDC).mul_left (g : ℝ)
  have e1 : (fun s : ℤ => Hs a (β + s / g) * Hs a (i - β - s / g) / g) =
      (fun s : ℤ => (g : ℝ) * ((A * S.sinc2 (A * (s - l1))) * (A * S.sinc2 (A * (s - l2))))) := by
    funext s
    rw [f1, f2]
    field_simp
  have e2 : Ycoef a i = (g : ℝ) * tent2T A ((g : ℝ) * i) := by
    rw [Ycoef_eq]
    unfold tent2T
    by_cases hi : i = 0
    · subst hi
      simp only [Int.cast_zero, mul_zero, ↓reduceIte]
      rw [← hgA]; ring
    · have hi' : (i : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hi
      rw [if_neg hi', if_neg (mul_ne_zero hg' hi'),
        show 2 * A * ((g : ℝ) * i) = 2 * a * i by rw [← hgA]; ring, ← hgA]
      have hA' : A ≠ 0 := hA.ne'
      have hπ : π ≠ 0 := pi_ne_zero
      field_simp
  rw [e1, e2]
  exact hR

end F12S.R8
