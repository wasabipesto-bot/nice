import R10X1Cert

/-!
# Round 10, leg L14, part 1 (`R10O3Coef`): the sine-weight coefficients `c(u) = ∫₀¹ sin(πt)e(−ut) dt`

FB §3.1: `c(u) = (1 + e(−u))/(π(1 − 4u²))`, so `|c(u)| = 2|cos πu|/(π|1 − 4u²|)` (removable values
`|c(±1/2)| = 1/2`), `c(0) = 2/π`, `|c| ≤ 1`, and `c` is `2π`-Lipschitz.
-/

namespace F12S.R10

open Real Finset MeasureTheory

lemma o3_int_cont (u : ℝ) : Continuous (fun t : ℝ => ((Real.sin (π * t) : ℝ) : ℂ) * eX (-u * t)) := by
  unfold eX; fun_prop

lemma o3_hasDeriv_cexp (γ : ℂ) (t : ℝ) :
    HasDerivAt (fun t : ℝ => Complex.exp (γ * t)) (Complex.exp (γ * t) * γ) t := by
  have := (((hasDerivAt_id t).ofReal_comp).const_mul γ).cexp
  simpa using this

lemma o3_cSin_closed {u : ℝ} (hu : 1 - 4 * u ^ 2 ≠ 0) :
    cSin u = (1 + eX (-u)) / ((π : ℂ) * (1 - 4 * (u : ℂ) ^ 2)) := by
  have h1 : (1:ℝ) - 2 * u ≠ 0 := by
    intro h; apply hu; have : (1:ℝ) - 4 * u ^ 2 = (1 - 2 * u) * (1 + 2 * u) := by ring
    rw [this, h, zero_mul]
  have h2 : (1:ℝ) + 2 * u ≠ 0 := by
    intro h; apply hu; have : (1:ℝ) - 4 * u ^ 2 = (1 - 2 * u) * (1 + 2 * u) := by ring
    rw [this, h, mul_zero]
  have hpi : (π : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_pos.ne'
  have h1c : (1 : ℂ) - 2 * u ≠ 0 := by exact_mod_cast h1
  have h2c : (1 : ℂ) + 2 * u ≠ 0 := by exact_mod_cast h2
  have huc : (1 : ℂ) - 4 * (u : ℂ) ^ 2 ≠ 0 := by exact_mod_cast hu
  set α : ℂ := ↑π * Complex.I * (1 - 2 * ↑u) with hα
  set β : ℂ := -(↑π * Complex.I * (1 + 2 * ↑u)) with hβ
  have hα0 : α ≠ 0 := mul_ne_zero (mul_ne_zero hpi Complex.I_ne_zero) h1c
  have hβ0 : β ≠ 0 := neg_ne_zero.mpr (mul_ne_zero (mul_ne_zero hpi Complex.I_ne_zero) h2c)
  have hint : cSin u = ∫ t in (0:ℝ)..1,
      (Complex.I / 2) * (Complex.exp (β * t) - Complex.exp (α * t)) := by
    unfold cSin
    refine intervalIntegral.integral_congr (fun t _ => ?_)
    have e1 : Complex.exp (β * t) = Complex.exp (-(((π * t : ℝ)) : ℂ) * Complex.I) *
        eX (-u * t) := by
      unfold eX; rw [← Complex.exp_add]; congr 1; rw [hβ]; push_cast; ring
    have e2 : Complex.exp (α * t) = Complex.exp ((((π * t : ℝ)) : ℂ) * Complex.I) *
        eX (-u * t) := by
      unfold eX; rw [← Complex.exp_add]; congr 1; rw [hα]; push_cast; ring
    rw [e1, e2, Complex.ofReal_sin]
    simp only [Complex.sin]
    ring
  rw [hint, intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun t : ℝ => (Complex.I / 2) * (Complex.exp (β * t) / β - Complex.exp (α * t) / α))]
  · have eb : Complex.exp (β * ((1:ℝ) : ℂ)) = -eX (-u) := by
      rw [Complex.ofReal_one, mul_one, hβ]
      unfold eX
      rw [show -(↑π * Complex.I * (1 + 2 * (u : ℂ))) = 2 * ↑π * Complex.I * ((-u : ℝ) : ℂ) +
        -(↑π * Complex.I) by push_cast; ring, Complex.exp_add, Complex.exp_neg, Complex.exp_pi_mul_I]
      ring
    have ea : Complex.exp (α * ((1:ℝ) : ℂ)) = -eX (-u) := by
      rw [Complex.ofReal_one, mul_one, hα]
      unfold eX
      rw [show ↑π * Complex.I * (1 - 2 * (u : ℂ)) = 2 * ↑π * Complex.I * ((-u : ℝ) : ℂ) +
        ↑π * Complex.I by push_cast; ring, Complex.exp_add, Complex.exp_pi_mul_I]
      ring
    have e0 : ∀ γ : ℂ, Complex.exp (γ * ((0:ℝ) : ℂ)) = 1 := by
      intro γ; rw [Complex.ofReal_zero, mul_zero, Complex.exp_zero]
    simp only [eb, ea, e0]
    have hab : α - β = 2 * ↑π * Complex.I := by rw [hα, hβ]; ring
    have hαβ : α * β = (π : ℂ) ^ 2 * (1 - 4 * (u : ℂ) ^ 2) := by
      rw [hα, hβ]; ring_nf; rw [Complex.I_sq]; ring
    calc Complex.I / 2 * (-eX (-u) / β - -eX (-u) / α) - Complex.I / 2 * (1 / β - 1 / α)
        = Complex.I / 2 * (-(1 + eX (-u))) * ((α - β) / (α * β)) := by field_simp; ring
      _ = Complex.I / 2 * (-(1 + eX (-u))) * ((2 * ↑π * Complex.I) /
          ((π : ℂ) ^ 2 * (1 - 4 * (u : ℂ) ^ 2))) := by rw [hab, hαβ]
      _ = -(Complex.I * Complex.I) * (1 + eX (-u)) * ↑π / ((π : ℂ) ^ 2 * (1 - 4 * (u : ℂ) ^ 2)) := by
          field_simp
      _ = (1 + eX (-u)) / ((π : ℂ) * (1 - 4 * (u : ℂ) ^ 2)) := by
          rw [Complex.I_mul_I]; field_simp
  · intro t _
    have h := (((o3_hasDeriv_cexp β t).div_const β).sub ((o3_hasDeriv_cexp α t).div_const α)).const_mul
      (Complex.I / 2)
    convert h using 1
    field_simp
  · apply Continuous.intervalIntegrable
    fun_prop

lemma o3_one_add_eX (u : ℝ) : 1 + eX (-u) = eX (-u / 2) * ((2 * Real.cos (π * u) : ℝ) : ℂ) := by
  have hp : eX (u / 2) + eX (-u / 2) = ((2 * Real.cos (π * u) : ℝ) : ℂ) := by
    unfold eX
    rw [show (2 * (π : ℂ) * Complex.I * ((u / 2 : ℝ) : ℂ)) = ((π * u : ℝ) : ℂ) * Complex.I by
        push_cast; ring,
      show (2 * (π : ℂ) * Complex.I * ((-u / 2 : ℝ) : ℂ)) = ((-(π * u) : ℝ) : ℂ) * Complex.I by
        push_cast; ring, add_comm, x1_exp_pair]
  rw [← hp, mul_add, x1_eX_mul, x1_eX_mul]
  rw [show -u / 2 + u / 2 = 0 by ring, show -u / 2 + -u / 2 = -u by ring, x1_eX_zero]

lemma o3_c_norm {u : ℝ} (hu : 1 - 4 * u ^ 2 ≠ 0) :
    ‖cSin u‖ = 2 * |Real.cos (π * u)| / (π * |1 - 4 * u ^ 2|) := by
  rw [o3_cSin_closed hu, o3_one_add_eX, norm_div, norm_mul, x1_norm_eX, one_mul,
    show (π : ℂ) * (1 - 4 * (u : ℂ) ^ 2) = ((π * (1 - 4 * u ^ 2) : ℝ) : ℂ) by push_cast; ring,
    Complex.norm_real, Complex.norm_real, Real.norm_eq_abs, Real.norm_eq_abs, abs_mul, abs_mul,
    abs_of_pos Real.pi_pos]
  norm_num

lemma o3_c_zero : cSin 0 = ((2 / π : ℝ) : ℂ) := by
  rw [o3_cSin_closed (by norm_num)]
  simp only [neg_zero, x1_eX_zero, Complex.ofReal_zero]
  push_cast
  ring

lemma o3_c_half {σ : ℝ} (hσ : σ = 1 ∨ σ = -1) : ‖cSin (σ / 2)‖ = 1 / 2 := by
  have hσ2 : σ ^ 2 = 1 := by rcases hσ with h | h <;> rw [h] <;> norm_num
  have hpi : (π : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_pos.ne'
  have hσc : (σ : ℂ) ≠ 0 := by
    rcases hσ with h | h <;> rw [h] <;> norm_num
  set γ : ℂ := -(2 * ↑σ * ↑π * Complex.I) with hγ
  have hγ0 : γ ≠ 0 := neg_ne_zero.mpr (mul_ne_zero (mul_ne_zero (mul_ne_zero two_ne_zero hσc) hpi)
    Complex.I_ne_zero)
  have hint : cSin (σ / 2) = ∫ t in (0:ℝ)..1,
      (Complex.I / 2) * σ * (Complex.exp (γ * t) - 1) := by
    unfold cSin
    refine intervalIntegral.integral_congr (fun t _ => ?_)
    rw [Complex.ofReal_sin]
    simp only [Complex.sin, eX]
    rcases hσ with h | h
    · rw [hγ, h]
      have k1 : Complex.exp (-↑(π * t) * Complex.I) * Complex.exp (2 * ↑π * Complex.I * ↑(-(1 / 2) * t))
          = Complex.exp (-(2 * ((1:ℝ):ℂ) * ↑π * Complex.I) * ↑t) := by
        rw [← Complex.exp_add]; congr 1; push_cast; ring
      have k2 : Complex.exp (↑(π * t) * Complex.I) * Complex.exp (2 * ↑π * Complex.I * ↑(-(1 / 2) * t))
          = 1 := by
        rw [← Complex.exp_add, ← Complex.exp_zero]; congr 1; push_cast; ring
      push_cast at k1 k2 ⊢
      linear_combination (Complex.I / 2) * k1 - (Complex.I / 2) * k2
    · rw [hγ, h]
      have k1 : Complex.exp (-↑(π * t) * Complex.I) * Complex.exp (2 * ↑π * Complex.I * ↑(-(-1 / 2) * t))
          = 1 := by
        rw [← Complex.exp_add, ← Complex.exp_zero]; congr 1; push_cast; ring
      have k2 : Complex.exp (↑(π * t) * Complex.I) * Complex.exp (2 * ↑π * Complex.I * ↑(-(-1 / 2) * t))
          = Complex.exp (-(2 * ((-1:ℝ):ℂ) * ↑π * Complex.I) * ↑t) := by
        rw [← Complex.exp_add]; congr 1; push_cast; ring
      push_cast at k1 k2 ⊢
      linear_combination (Complex.I / 2) * k1 - (Complex.I / 2) * k2
  rw [hint, intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun t : ℝ => (Complex.I / 2) * σ * (Complex.exp (γ * t) / γ - t))]
  · have eg : Complex.exp γ = 1 := by
      rw [hγ]
      rcases hσ with h | h
      · rw [h, show -(2 * ((1:ℝ) : ℂ) * ↑π * Complex.I) = -(2 * ↑π * Complex.I) by push_cast; ring,
          Complex.exp_neg, Complex.exp_two_pi_mul_I, inv_one]
      · rw [h, show -(2 * ((-1:ℝ) : ℂ) * ↑π * Complex.I) = 2 * ↑π * Complex.I by push_cast; ring,
          Complex.exp_two_pi_mul_I]
    simp only [Complex.ofReal_one, Complex.ofReal_zero, mul_zero, mul_one, Complex.exp_zero]
    rw [eg]
    rw [show Complex.I / 2 * ↑σ * (1 / γ - 1) - Complex.I / 2 * ↑σ * (1 / γ - 0) =
      -(Complex.I / 2 * ↑σ) by ring]
    rw [norm_neg, norm_mul, norm_div, Complex.norm_I, Complex.norm_real, Real.norm_eq_abs]
    rcases hσ with h | h <;> rw [h] <;> norm_num
  · intro t _
    have h := (((o3_hasDeriv_cexp γ t).div_const γ).sub
      ((hasDerivAt_id t).ofReal_comp)).const_mul (Complex.I / 2 * σ)
    convert h using 1
    · funext s; simp
    · field_simp; simp
  · apply Continuous.intervalIntegrable
    fun_prop

lemma o3_c_norm_neg (u : ℝ) : ‖cSin (-u)‖ = ‖cSin u‖ := by
  by_cases hu : 1 - 4 * u ^ 2 = 0
  · have : u = 1 / 2 ∨ u = -1 / 2 := by
      have : (2 * u - 1) * (2 * u + 1) = 0 := by linear_combination -hu
      rcases mul_eq_zero.mp this with h | h
      · left; linarith
      · right; linarith
    rcases this with h | h
    · rw [h, show -(1 / 2 : ℝ) = (-1) / 2 by ring, o3_c_half (Or.inr rfl),
        show (1 / 2 : ℝ) = 1 / 2 from rfl, o3_c_half (σ := 1) (Or.inl rfl)]
    · rw [h, show -(-1 / 2 : ℝ) = 1 / 2 by ring, o3_c_half (σ := 1) (Or.inl rfl),
        o3_c_half (Or.inr rfl)]
  · have hu' : 1 - 4 * (-u) ^ 2 ≠ 0 := by rwa [neg_sq]
    rw [o3_c_norm hu, o3_c_norm hu', neg_sq, mul_neg, Real.cos_neg]

lemma o3_eX_sub (a b : ℝ) : ‖eX a - eX b‖ ≤ 2 * π * |a - b| := by
  have hab : eX a - eX b = eX b * (eX (a - b) - 1) := by
    rw [mul_sub, x1_eX_mul, mul_one]; congr 2; ring
  rw [hab, norm_mul, x1_norm_eX, one_mul]
  set x : ℝ := 2 * π * (a - b) with hx
  have he : eX (a - b) = Complex.exp ((x : ℂ) * Complex.I) := by
    unfold eX; congr 1; rw [hx]; push_cast; ring
  rw [he, Complex.exp_mul_I]
  have hsq : ‖Complex.cos ↑x + Complex.sin ↑x * Complex.I - 1‖ ^ 2 ≤ |x| ^ 2 := by
    rw [← Complex.ofReal_cos, ← Complex.ofReal_sin, Complex.sq_norm, Complex.normSq_apply]
    simp only [Complex.sub_re, Complex.add_re, Complex.ofReal_re, Complex.mul_re, Complex.I_re,
      Complex.ofReal_im, Complex.I_im, Complex.one_re, Complex.sub_im, Complex.add_im, Complex.mul_im,
      Complex.one_im]
    have hc := Real.one_sub_sq_div_two_le_cos (x := x)
    have hs := Real.sin_sq_add_cos_sq x
    rw [sq_abs]
    nlinarith
  have h2 : 2 * π * |a - b| = |x| := by
    rw [hx, abs_mul, abs_of_pos (by positivity : (0:ℝ) < 2 * π)]
  rw [h2]
  nlinarith [norm_nonneg (Complex.cos ↑x + Complex.sin ↑x * Complex.I - 1), abs_nonneg x]

lemma o3_c_lip (u u' : ℝ) : ‖cSin u - cSin u'‖ ≤ 2 * π * |u - u'| := by
  unfold cSin
  rw [← intervalIntegral.integral_sub ((o3_int_cont u).intervalIntegrable _ _)
    ((o3_int_cont u').intervalIntegrable _ _)]
  have h := intervalIntegral.norm_integral_le_of_norm_le_const (a := 0) (b := 1)
    (C := 2 * π * |u - u'|)
    (f := fun t : ℝ => ((Real.sin (π * t) : ℝ) : ℂ) * eX (-u * t) -
      ((Real.sin (π * t) : ℝ) : ℂ) * eX (-u' * t)) ?_
  · simpa using h
  · intro t ht
    rw [Set.uIoc_of_le (by norm_num : (0:ℝ) ≤ 1)] at ht
    rw [← mul_sub, norm_mul, Complex.norm_real, Real.norm_eq_abs]
    have hs := Real.abs_sin_le_one (π * t)
    have he := o3_eX_sub (-u * t) (-u' * t)
    have hd : |-u * t - -u' * t| ≤ |u - u'| := by
      rw [show -u * t - -u' * t = -((u - u') * t) by ring, abs_neg, abs_mul,
        abs_of_pos ht.1]
      have := abs_nonneg (u - u')
      nlinarith [ht.2]
    calc |Real.sin (π * t)| * ‖eX (-u * t) - eX (-u' * t)‖ ≤ 1 * (2 * π * |u - u'|) := by
          apply mul_le_mul hs (he.trans (by gcongr)) (norm_nonneg _) zero_le_one
      _ = 2 * π * |u - u'| := one_mul _

lemma o3_c_le_one (u : ℝ) : ‖cSin u‖ ≤ 1 := by
  unfold cSin
  have h := intervalIntegral.norm_integral_le_of_norm_le_const (a := 0) (b := 1) (C := 1)
    (f := fun t : ℝ => ((Real.sin (π * t) : ℝ) : ℂ) * eX (-u * t)) ?_
  · simpa using h
  · intro t _
    rw [norm_mul, x1_norm_eX, mul_one, Complex.norm_real, Real.norm_eq_abs]
    exact Real.abs_sin_le_one _

end F12S.R10
