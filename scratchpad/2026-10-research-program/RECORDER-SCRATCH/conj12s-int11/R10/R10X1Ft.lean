import R10Defs

/-!
# Round 10, leg L2, part 1 (`R10X1Ft`): the transform of XII5's minorant and its Poisson periodisation

XII5 Lemma 3 (ii): the Fourier transform of `Fmin` is `x1_I z = ∫₀² Fmin(v)·2cos(2πvz) dv`, which equals
`(1 − cos 4πz)π²/(2ω²(π² − ω²))` (`ω = 2πz`) for `|z| > 1/2` and `0` at `|z| = 1/2`; so it is `≤ 0` for
`|z| ≥ 1/2` and `O(z⁻²)`. Poisson summation (Mathlib) then gives the periodisation of XII5 §2:
`Σ_{|h|<2b} F(h/b)e(hθ) = Σ_n b·x1_I(b(n − θ))`, hence `≤ 0` (real part) when every `|b(n − θ)| ≥ 1/2`.
-/

namespace F12S.R10

open Real Finset MeasureTheory Filter
open scoped FourierTransform


lemma x1_Fmin_neg (t : ℝ) : Fmin (-t) = Fmin t := by
  unfold Fmin; rw [abs_neg]

lemma x1_sin_pi_two : Real.sin (π * 2) = 0 := by
  rw [mul_comm]; exact Real.sin_two_pi

lemma x1_Fmin_out {t : ℝ} (ht : 2 ≤ |t|) : Fmin t = 0 := by
  unfold Fmin
  split_ifs with h
  · have h2 : |t| = 2 := le_antisymm h ht
    rw [h2, x1_sin_pi_two]; ring
  · rfl

lemma x1_Fmin_of_le {t : ℝ} (h0 : 0 ≤ t) (h2 : t ≤ 2) :
    Fmin t = (2 - t + Real.sin (π * t) / π) / 4 := by
  unfold Fmin; rw [abs_of_nonneg h0, if_pos h2]

lemma x1_Fmin_cont : Continuous Fmin := by
  have he : Fmin = fun t => if |t| ≤ 2 then (2 - |t| + Real.sin (π * |t|) / π) / 4 else 0 := rfl
  rw [he]
  refine Continuous.if_le ?_ continuous_const continuous_abs continuous_const ?_
  · fun_prop
  · intro t ht; rw [ht, x1_sin_pi_two]; ring

/-- the cosine integral: the Fourier transform of `Fmin` -/
noncomputable def x1_I (z : ℝ) : ℝ :=
  ∫ v in (0:ℝ)..2, (2 - v + Real.sin (π * v) / π) / 4 * (2 * Real.cos (2 * π * v * z))

lemma x1_exp_pair (a : ℝ) :
    Complex.exp (↑(-a) * Complex.I) + Complex.exp (↑a * Complex.I) = ((2 * Real.cos a : ℝ) : ℂ) := by
  rw [Complex.exp_mul_I, Complex.exp_mul_I]
  simp only [Complex.ofReal_neg, Complex.ofReal_mul, Complex.ofReal_cos, Complex.ofReal_ofNat,
    Complex.cos_neg, Complex.sin_neg]
  ring

lemma x1_ft (z : ℝ) : 𝓕 (fun t : ℝ => (Fmin t : ℂ)) z = (x1_I z : ℂ) := by
  rw [Real.fourier_real_eq_integral_exp_smul]
  set G : ℝ → ℂ := fun v => Complex.exp (↑(-2 * π * v * z) * Complex.I) • (Fmin v : ℂ) with hG
  show ∫ v, G v = _
  have hGc : Continuous G := by
    have := x1_Fmin_cont
    simp only [hG]; fun_prop
  have h1 : ∫ v, G v = ∫ v in (-2:ℝ)..2, G v := by
    rw [intervalIntegral.integral_of_le (by norm_num)]
    refine (setIntegral_eq_integral_of_forall_compl_eq_zero ?_).symm
    intro v hv
    have hv' : 2 ≤ |v| := by
      simp only [Set.mem_Ioc, not_and_or, not_lt, not_le] at hv
      rcases hv with hv | hv
      · rw [le_abs']; left; linarith
      · rw [le_abs']; right; linarith
    simp only [hG, x1_Fmin_out hv', Complex.ofReal_zero, smul_zero]
  have h2 : ∫ v in (-2:ℝ)..2, G v = (∫ v in (-2:ℝ)..0, G v) + ∫ v in (0:ℝ)..2, G v :=
    by rw [intervalIntegral.integral_add_adjacent_intervals (hGc.intervalIntegrable (μ := volume) (-2) 0)
      (hGc.intervalIntegrable (μ := volume) 0 2)]
  have h3 : ∫ v in (-2:ℝ)..0, G v = ∫ v in (0:ℝ)..2, G (-v) := by
    rw [intervalIntegral.integral_comp_neg]; norm_num
  have h4 : (∫ v in (0:ℝ)..2, G (-v)) + ∫ v in (0:ℝ)..2, G v = ∫ v in (0:ℝ)..2, (G (-v) + G v) :=
    (intervalIntegral.integral_add ((hGc.comp continuous_neg).intervalIntegrable (μ := volume) 0 2)
      (hGc.intervalIntegrable (μ := volume) 0 2)).symm
  have h5 : ∫ v in (0:ℝ)..2, (G (-v) + G v) = ∫ v in (0:ℝ)..2,
      (((2 - v + Real.sin (π * v) / π) / 4 * (2 * Real.cos (2 * π * v * z)) : ℝ) : ℂ) := by
    refine intervalIntegral.integral_congr ?_
    intro v hv
    rw [Set.uIcc_of_le (by norm_num : (0:ℝ) ≤ 2)] at hv
    simp only [hG, x1_Fmin_neg, x1_Fmin_of_le hv.1 hv.2, smul_eq_mul]
    rw [← add_mul]
    have e1 : (-2 * π * -v * z) = 2 * π * v * z := by ring
    have e2 : (-2 * π * v * z) = -(2 * π * v * z) := by ring
    rw [e1, e2, add_comm, x1_exp_pair]
    push_cast; ring
  rw [h1, h2, h3, h4, h5, intervalIntegral.integral_ofReal]
  rfl

lemma x1_I_neg (z : ℝ) : x1_I (-z) = x1_I z := by
  unfold x1_I
  refine intervalIntegral.integral_congr (fun v _ => ?_)
  rw [show 2 * π * v * -z = -(2 * π * v * z) by ring, Real.cos_neg]

lemma x1_I_closed {z : ℝ} (hz : 1 / 2 < |z|) :
    x1_I z = (1 - Real.cos (2 * (2 * π * z))) * π ^ 2 /
      (2 * (2 * π * z) ^ 2 * (π ^ 2 - (2 * π * z) ^ 2)) := by
  have hpi := Real.pi_pos
  have hz2 : 1 / 4 < z ^ 2 := by nlinarith [sq_abs z, abs_nonneg z]
  set ω := 2 * π * z with hω
  have hω2 : π ^ 2 < ω ^ 2 := by
    have : ω ^ 2 = 4 * π ^ 2 * z ^ 2 := by rw [hω]; ring
    rw [this]; nlinarith [pow_pos hpi 2]
  have hω0 : ω ≠ 0 := by intro h; rw [h] at hω2; nlinarith [pow_pos hpi 2]
  have hp1 : π + ω ≠ 0 := by
    intro h; have : ω = -π := by linarith
    rw [this] at hω2; nlinarith
  have hp2 : π - ω ≠ 0 := by
    intro h; have : ω = π := by linarith
    rw [this] at hω2; nlinarith
  have hp3 : π ^ 2 - ω ^ 2 ≠ 0 := by intro h; nlinarith
  have hpi0 : π ≠ 0 := hpi.ne'
  have hint : x1_I z = ∫ v in (0:ℝ)..2, ((2 - v) * Real.cos (ω * v) / 2 +
      (Real.sin ((π + ω) * v) + Real.sin ((π - ω) * v)) / (4 * π)) := by
    unfold x1_I
    refine intervalIntegral.integral_congr (fun v _ => ?_)
    rw [show 2 * π * v * z = ω * v by rw [hω]; ring, show (π + ω) * v = π * v + ω * v by ring,
      show (π - ω) * v = π * v - ω * v by ring, Real.sin_add, Real.sin_sub]
    field_simp; ring
  rw [hint]
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun v => (1 / 2) * ((2 - v) * Real.sin (ω * v) / ω - Real.cos (ω * v) / ω ^ 2) -
      (1 / (4 * π)) * (Real.cos ((π + ω) * v) / (π + ω) + Real.cos ((π - ω) * v) / (π - ω)))]
  · have c1 : Real.cos ((π + ω) * 2) = Real.cos (2 * ω) := by
      rw [show (π + ω) * 2 = 2 * ω + 2 * π by ring, Real.cos_add_two_pi]
    have c2 : Real.cos ((π - ω) * 2) = Real.cos (2 * ω) := by
      rw [show (π - ω) * 2 = -(2 * ω) + 2 * π by ring, Real.cos_add_two_pi, Real.cos_neg]
    have c3 : Real.cos (ω * 2) = Real.cos (2 * ω) := by rw [mul_comm]
    simp only [c1, c2, c3, mul_zero, Real.cos_zero, Real.sin_zero]
    field_simp
    ring
  · intro v _
    have hs1 : HasDerivAt (fun v => Real.sin (ω * v)) (Real.cos (ω * v) * ω) v := by
      simpa using ((hasDerivAt_id v).const_mul ω).sin
    have hc1 : HasDerivAt (fun v => Real.cos (ω * v)) (-Real.sin (ω * v) * ω) v := by
      simpa using ((hasDerivAt_id v).const_mul ω).cos
    have hc2 : HasDerivAt (fun v => Real.cos ((π + ω) * v)) (-Real.sin ((π + ω) * v) * (π + ω)) v := by
      simpa using ((hasDerivAt_id v).const_mul (π + ω)).cos
    have hc3 : HasDerivAt (fun v => Real.cos ((π - ω) * v)) (-Real.sin ((π - ω) * v) * (π - ω)) v := by
      simpa using ((hasDerivAt_id v).const_mul (π - ω)).cos
    have hl : HasDerivAt (fun v : ℝ => 2 - v) (-1) v := by
      simpa using (hasDerivAt_id v).const_sub 2
    have h := ((((hl.mul hs1).div_const ω).sub (hc1.div_const (ω ^ 2))).const_mul (1 / 2)).sub
      (((hc2.div_const (π + ω)).add (hc3.div_const (π - ω))).const_mul (1 / (4 * π)))
    convert h using 1
    field_simp
    ring
  · apply Continuous.intervalIntegrable
    fun_prop

lemma x1_I_half : x1_I (1 / 2) = 0 := by
  have hpi := Real.pi_pos
  have hpi0 : π ≠ 0 := hpi.ne'
  have hint : x1_I (1 / 2) = ∫ v in (0:ℝ)..2, ((2 - v) * Real.cos (π * v) / 2 +
      Real.sin ((2 * π) * v) / (4 * π)) := by
    unfold x1_I
    refine intervalIntegral.integral_congr (fun v _ => ?_)
    rw [show 2 * π * v * (1 / 2) = π * v by ring, show (2 * π) * v = 2 * (π * v) by ring,
      Real.sin_two_mul]
    field_simp; ring
  rw [hint]
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun v => (1 / 2) * ((2 - v) * Real.sin (π * v) / π - Real.cos (π * v) / π ^ 2) -
      Real.cos ((2 * π) * v) / (8 * π ^ 2))]
  · have c1 : Real.cos (π * 2) = 1 := by rw [mul_comm]; exact Real.cos_two_pi
    have c2 : Real.cos ((2 * π) * 2) = 1 := by
      rw [show (2 * π) * 2 = 2 * π + 2 * π by ring, Real.cos_add_two_pi, Real.cos_two_pi]
    simp only [c1, c2, x1_sin_pi_two, mul_zero, Real.cos_zero, Real.sin_zero]
    field_simp
    ring
  · intro v _
    have hs1 : HasDerivAt (fun v => Real.sin (π * v)) (Real.cos (π * v) * π) v := by
      simpa using ((hasDerivAt_id v).const_mul π).sin
    have hc1 : HasDerivAt (fun v => Real.cos (π * v)) (-Real.sin (π * v) * π) v := by
      simpa using ((hasDerivAt_id v).const_mul π).cos
    have hc2 : HasDerivAt (fun v => Real.cos ((2 * π) * v)) (-Real.sin ((2 * π) * v) * (2 * π)) v := by
      simpa using ((hasDerivAt_id v).const_mul (2 * π)).cos
    have hl : HasDerivAt (fun v : ℝ => 2 - v) (-1) v := by
      simpa using (hasDerivAt_id v).const_sub 2
    have h := ((((hl.mul hs1).div_const π).sub (hc1.div_const (π ^ 2))).const_mul (1 / 2)).sub
      (hc2.div_const (8 * π ^ 2))
    convert h using 1
    field_simp
    ring
  · apply Continuous.intervalIntegrable
    fun_prop

lemma x1_I_nonpos {z : ℝ} (hz : 1 / 2 ≤ |z|) : x1_I z ≤ 0 := by
  rcases eq_or_lt_of_le hz with h | h
  · rcases (abs_eq (by norm_num : (0:ℝ) ≤ 1 / 2)).mp h.symm with h' | h'
    · rw [h', x1_I_half]
    · rw [h', x1_I_neg, x1_I_half]
  · rw [x1_I_closed h]
    have hpi := Real.pi_pos
    have hz2 : 1 / 4 < z ^ 2 := by nlinarith [sq_abs z, abs_nonneg z]
    have hnum : 0 ≤ (1 - Real.cos (2 * (2 * π * z))) * π ^ 2 := by
      have := Real.cos_le_one (2 * (2 * π * z)); positivity
    have hden : 2 * (2 * π * z) ^ 2 * (π ^ 2 - (2 * π * z) ^ 2) < 0 := by
      have h1 : 0 < 2 * (2 * π * z) ^ 2 := by
        have : z ≠ 0 := by intro h0; rw [h0] at hz2; norm_num at hz2
        positivity
      have h2 : π ^ 2 - (2 * π * z) ^ 2 < 0 := by nlinarith [pow_pos hpi 2]
      nlinarith
    rw [div_eq_mul_inv]
    have hinv := inv_lt_zero.mpr hden
    nlinarith

lemma x1_I_bound {z : ℝ} (hz : 1 ≤ |z|) : |x1_I z| ≤ 1 / z ^ 2 := by
  have hle := x1_I_nonpos (by linarith : 1 / 2 ≤ |z|)
  rw [abs_of_nonpos hle, x1_I_closed (by linarith), ← div_neg]
  have hpi := Real.pi_pos
  have hpi3 := Real.pi_gt_three
  have hz2 : 1 ≤ z ^ 2 := by nlinarith [sq_abs z, abs_nonneg z]
  have hden : 0 < -(2 * (2 * π * z) ^ 2 * (π ^ 2 - (2 * π * z) ^ 2)) := by
    have : -(2 * (2 * π * z) ^ 2 * (π ^ 2 - (2 * π * z) ^ 2)) =
        2 * π ^ 2 * z ^ 2 * (4 * π ^ 2 * (4 * z ^ 2 - 1)) := by ring
    rw [this]
    have : 0 < 4 * z ^ 2 - 1 := by linarith
    positivity
  rw [div_le_div_iff₀ hden (by positivity)]
  have hc := Real.neg_one_le_cos (2 * (2 * π * z))
  have hc' := Real.cos_le_one (2 * (2 * π * z))
  have h1 : 0 ≤ 2 * π ^ 2 * z ^ 2 := by positivity
  have h2 : 1 ≤ 4 * π ^ 2 * (4 * z ^ 2 - 1) := by nlinarith
  have h3 : (1 - Real.cos (2 * (2 * π * z))) * (π ^ 2 * z ^ 2) ≤ 2 * (π ^ 2 * z ^ 2) :=
    mul_le_mul_of_nonneg_right (by linarith) (by positivity)
  nlinarith [mul_le_mul_of_nonneg_left h2 h1]

lemma x1_eX_mul (s t : ℝ) : eX s * eX t = eX (s + t) := by
  unfold eX; rw [← Complex.exp_add]; congr 1; push_cast; ring

lemma x1_fourier_g {B : ℝ} (hB : 0 < B) (θ w : ℝ) :
    𝓕 (fun u : ℝ => (Fmin (u / B) : ℂ) * eX (u * θ)) w = ((B * x1_I (B * (w - θ)) : ℝ) : ℂ) := by
  rw [Real.fourier_real_eq_integral_exp_smul]
  have hB0 : B ≠ 0 := hB.ne'
  have hBc : (B : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hB0
  have h1 : (fun v : ℝ => Complex.exp (↑(-2 * π * v * w) * Complex.I) • ((Fmin (v / B) : ℂ) * eX (v * θ)))
      = fun v => (fun u : ℝ => Complex.exp (↑(-2 * π * u * (B * (w - θ))) * Complex.I) • (Fmin u : ℂ))
          (v / B) := by
    funext v
    simp only [smul_eq_mul]
    unfold eX
    have e : (↑(-2 * π * v * w) * Complex.I + 2 * ↑π * Complex.I * ↑(v * θ) : ℂ) =
        ↑(-2 * π * (v / B) * (B * (w - θ))) * Complex.I := by
      push_cast; field_simp; ring
    calc Complex.exp (↑(-2 * π * v * w) * Complex.I) * ((Fmin (v / B) : ℂ) *
          Complex.exp (2 * ↑π * Complex.I * ↑(v * θ)))
        = Complex.exp (↑(-2 * π * v * w) * Complex.I) * Complex.exp (2 * ↑π * Complex.I * ↑(v * θ))
          * (Fmin (v / B) : ℂ) := by ring
      _ = _ := by rw [← Complex.exp_add, e]
  rw [h1]
  refine (Measure.integral_comp_div (fun u : ℝ =>
    Complex.exp (↑(-2 * π * u * (B * (w - θ))) * Complex.I) • (Fmin u : ℂ)) B).trans ?_
  have h2 := Real.fourier_real_eq_integral_exp_smul (fun t : ℝ => (Fmin t : ℂ)) (B * (w - θ))
  rw [x1_ft] at h2
  beta_reduce at h2
  rw [← h2, abs_of_pos hB, Complex.real_smul]
  push_cast; ring

lemma x1_kernel_eq {B : ℝ} (hB : 1 ≤ B) (θ : ℝ) (Hs : Finset ℤ)
    (hHs : ∀ n : ℤ, n ∉ Hs → Fmin ((n : ℝ) / B) = 0) :
    ∑ h ∈ Hs, (Fmin ((h : ℝ) / B) : ℂ) * eX ((h : ℝ) * θ) =
      ∑' n : ℤ, ((B * x1_I (B * ((n : ℝ) - θ)) : ℝ) : ℂ) := by
  have hB0 : 0 < B := by linarith
  set g : ℝ → ℂ := fun u => (Fmin (u / B) : ℂ) * eX (u * θ) with hg
  have hF : ∀ w : ℝ, 𝓕 g w = ((B * x1_I (B * (w - θ)) : ℝ) : ℂ) := fun w => x1_fourier_g hB0 θ w
  have hgc : Continuous g := by
    have := x1_Fmin_cont
    simp only [hg, eX]; fun_prop
  have hdec : g =O[cocompact ℝ] fun x : ℝ => |x| ^ (-(2:ℝ)) := by
    refine Asymptotics.IsBigO.of_bound 1 ?_
    rw [Filter.eventually_iff, Filter.mem_cocompact]
    refine ⟨Set.Icc (-(2 * B)) (2 * B), isCompact_Icc, ?_⟩
    intro u hu
    simp only [Set.mem_compl_iff, Set.mem_Icc, not_and_or, not_le] at hu
    have h2 : 2 ≤ |u / B| := by
      rw [abs_div, abs_of_pos hB0, le_div_iff₀ hB0]
      rcases hu with hu | hu
      · rw [le_abs']; left; linarith
      · rw [le_abs']; right; linarith
    have h0 : g u = 0 := by simp only [hg, x1_Fmin_out h2, Complex.ofReal_zero, zero_mul]
    show ‖g u‖ ≤ 1 * ‖|u| ^ (-(2:ℝ))‖
    rw [h0, norm_zero]; positivity
  have hfun : (fun n : ℤ => 𝓕 g n) = fun n : ℤ => ((B * x1_I (B * ((n : ℝ) - θ)) : ℝ) : ℂ) :=
    funext fun n => hF n
  have hsum : Summable fun n : ℤ => 𝓕 g n := by
    rw [hfun, Complex.summable_ofReal]
    refine Summable.of_norm_bounded_eventually (g := fun n : ℤ => 4 * (1 / (n : ℝ) ^ 2))
      ((Real.summable_one_div_int_pow.mpr one_lt_two).mul_left 4) ?_
    rw [Filter.eventually_cofinite]
    set R : ℤ := ⌈2 * |θ| + 2⌉ with hR
    refine (Finset.finite_toSet (Finset.Icc (-R) R)).subset ?_
    intro n hn
    simp only [Set.mem_ofPred_eq] at hn
    simp only [Finset.coe_Icc, Set.mem_Icc]
    by_contra hc
    apply hn
    have hRr : 2 * |θ| + 2 ≤ (R : ℝ) := Int.le_ceil _
    have hn2 : 2 * |θ| + 2 ≤ |(n : ℝ)| := by
      rcases not_and_or.mp hc with h | h
      · have : (n : ℝ) < -(R : ℝ) := by exact_mod_cast (not_le.mp h)
        rw [le_abs']; left; linarith
      · have : (R : ℝ) < (n : ℝ) := by exact_mod_cast (not_le.mp h)
        rw [le_abs']; right; linarith
    set d : ℝ := (n : ℝ) - θ with hd
    have hdn : |(n : ℝ)| / 2 + 1 ≤ |d| := by
      have := abs_sub_abs_le_abs_sub (n : ℝ) θ
      linarith
    have hd0 : 0 < |d| := by linarith [abs_nonneg (n : ℝ)]
    have hz : 1 ≤ |B * d| := by
      rw [abs_mul, abs_of_pos hB0]; nlinarith [abs_nonneg (n : ℝ)]
    have hb := x1_I_bound hz
    have hdne : d ≠ 0 := abs_pos.mp hd0
    have hn0 : (0:ℝ) < (n : ℝ) ^ 2 := by
      have : (0:ℝ) < |(n : ℝ)| := by linarith [abs_nonneg θ]
      have := abs_pos.mp this
      positivity
    have hd2 : (n : ℝ) ^ 2 / 4 ≤ d ^ 2 := by
      have h1 : |(n : ℝ)| / 2 ≤ |d| := by linarith
      have h2 := mul_self_le_mul_self (by positivity) h1
      nlinarith [sq_abs (n : ℝ), sq_abs d]
    rw [Real.norm_eq_abs, abs_mul, abs_of_pos hB0]
    calc B * |x1_I (B * d)| ≤ B * (1 / (B * d) ^ 2) := by gcongr
      _ = 1 / (B * d ^ 2) := by field_simp
      _ ≤ 1 / d ^ 2 := one_div_le_one_div_of_le (by positivity) (by nlinarith [sq_nonneg d])
      _ ≤ 1 / ((n : ℝ) ^ 2 / 4) := one_div_le_one_div_of_le (by positivity) hd2
      _ = 4 * (1 / (n : ℝ) ^ 2) := by field_simp
  have hP := Real.tsum_eq_tsum_fourier_of_rpow_decay_of_summable hgc (by norm_num : (1:ℝ) < 2)
    hdec hsum 0
  have hL : ∑ h ∈ Hs, (Fmin ((h : ℝ) / B) : ℂ) * eX ((h : ℝ) * θ) = ∑' n : ℤ, g (0 + n) := by
    rw [tsum_eq_sum (s := Hs) (fun n hn => by simp [hg, hHs n hn])]
    refine Finset.sum_congr rfl (fun h _ => ?_)
    simp [hg]
  rw [hL, hP]
  congr 1
  funext n
  rw [hF n, fourier_coe_apply]
  simp

/-- XII5 §2 (periodisation): the trigonometric kernel has non-positive real part when `θ` stays at
distance `≥ 1/(2b)` from every integer -/
lemma x1_kernel_nonpos (m : ℕ) (θ : ℝ) (hθ : ∀ n : ℤ, 1 / 2 ≤ |((m : ℝ) + 1) * ((n : ℝ) - θ)|) :
    (∑ h ∈ Finset.Ioo (-(2 * ((m : ℤ) + 1))) (2 * ((m : ℤ) + 1)),
      (Fmin ((h : ℝ) / ((m : ℝ) + 1)) : ℂ) * eX ((h : ℝ) * θ)).re ≤ 0 := by
  have hB : (1:ℝ) ≤ (m : ℝ) + 1 := by have := (Nat.cast_nonneg m : (0:ℝ) ≤ m); linarith
  rw [x1_kernel_eq hB θ _ ?_]
  · rw [← Complex.ofReal_tsum, Complex.ofReal_re]
    apply tsum_nonpos
    intro n
    have := x1_I_nonpos (hθ n)
    nlinarith
  · intro n hn
    apply x1_Fmin_out
    simp only [Finset.mem_Ioo, not_and_or, not_lt] at hn
    rw [abs_div, abs_of_pos (by linarith : (0:ℝ) < (m : ℝ) + 1), le_div_iff₀ (by linarith)]
    rcases hn with hn | hn
    · have : (n : ℝ) ≤ -(2 * ((m : ℝ) + 1)) := by exact_mod_cast hn
      rw [le_abs']; left; linarith
    · have : 2 * ((m : ℝ) + 1) ≤ (n : ℝ) := by exact_mod_cast hn
      rw [le_abs']; right; linarith

end F12S.R10
