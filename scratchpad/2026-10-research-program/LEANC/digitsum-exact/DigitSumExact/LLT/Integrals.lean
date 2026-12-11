import DigitSumExact.LLT.Kernel

/-!
# The Gaussian integrals and T₁, T₂, T₃ (BLUEPRINT §3.16 `LLT.Integrals`, §6.2 N20–N23;
PROOF Lemma 8.1 (c)–(e), A5)

`aN b N = π²N(b² − 1)/6 = 2π²σ_N²`, `θ₀ = 1/(2b)`. The forms of `T1_le`, `T2_le`, `T3_le` are X0's
(the blueprint gives them by reference to 8.1 (c)–(e)); runner X1 kept them.
Integrability side goals on `[−1/2, 1/2]` come from `Dker_contOn` (𝒟 is a trigonometric polynomial there).
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial MeasureTheory

namespace DigitSum

/-- `a = π²N(b² − 1)/6` -/
noncomputable def aN (b N : ℕ) : ℝ := Real.pi ^ 2 * N * ((b : ℝ) ^ 2 - 1) / 6

/-- A5: `∫_ℝ e^{−aθ²} cos(2πθy) dθ = √(π/a)·e^{−π²y²/a}` -/
theorem gauss_cos {a : ℝ} (ha : 0 < a) (y : ℝ) :
    ∫ θ : ℝ, Real.exp (-a * θ ^ 2) * Real.cos (2 * Real.pi * θ * y)
      = Real.sqrt (Real.pi / a) * Real.exp (-Real.pi ^ 2 * y ^ 2 / a) := by
  have hb : 0 < (a : ℂ).re := by simpa using ha
  have hF := fourierIntegral_gaussian hb ((2 * Real.pi * y : ℝ) : ℂ)
  have hint : Integrable (fun x : ℝ => Complex.exp (Complex.I * ((2 * Real.pi * y : ℝ) : ℂ) * x)
      * Complex.exp (-(a : ℂ) * x ^ 2)) := by
    refine (integrable_cexp_quadratic hb (Complex.I * ((2 * Real.pi * y : ℝ) : ℂ)) 0).congr ?_
    refine Filter.Eventually.of_forall fun x => ?_
    simp only
    rw [← Complex.exp_add]; congr 1; ring
  have hre := integral_re hint
  rw [hF] at hre
  have hl : ∀ θ : ℝ, RCLike.re (Complex.exp (Complex.I * ((2 * Real.pi * y : ℝ) : ℂ) * θ)
      * Complex.exp (-(a : ℂ) * θ ^ 2)) = Real.exp (-a * θ ^ 2) * Real.cos (2 * Real.pi * θ * y) := by
    intro θ
    rw [RCLike.re_to_complex]
    have e1 : Complex.exp (-(a : ℂ) * θ ^ 2) = ((Real.exp (-a * θ ^ 2) : ℝ) : ℂ) := by
      push_cast; ring_nf
    have e2 : Complex.I * ((2 * Real.pi * y : ℝ) : ℂ) * θ = ((2 * Real.pi * θ * y : ℝ) : ℂ) * Complex.I := by
      push_cast; ring
    rw [e1, e2, mul_comm, Complex.re_ofReal_mul, Complex.exp_ofReal_mul_I_re]
  simp_rw [hl] at hre
  rw [hre, RCLike.re_to_complex]
  have e3 : ((Real.pi : ℂ) / (a : ℂ)) ^ (1 / 2 : ℂ) = ((Real.sqrt (Real.pi / a) : ℝ) : ℂ) := by
    rw [Real.sqrt_eq_rpow, Complex.ofReal_cpow (by positivity)]; push_cast; ring_nf
  have e4 : -((2 * Real.pi * y : ℝ) : ℂ) ^ 2 / (4 * (a : ℂ))
      = ((-Real.pi ^ 2 * y ^ 2 / a : ℝ) : ℂ) := by
    push_cast; field_simp; ring
  rw [e3, e4, ← Complex.ofReal_exp, ← Complex.ofReal_mul, Complex.ofReal_re]

/-- A5: `∫_ℝ θ⁴ e^{−aθ²} dθ = (3/4)√π·a^{−5/2}` -/
theorem gauss_fourth {a : ℝ} (ha : 0 < a) :
    ∫ θ : ℝ, θ ^ 4 * Real.exp (-a * θ ^ 2) = (3 / 4) * Real.sqrt Real.pi * a ^ (-(5 / 2 : ℝ)) := by
  have h1 : (fun θ : ℝ => θ ^ 4 * Real.exp (-a * θ ^ 2))
      = fun θ => (fun t : ℝ => t ^ 4 * Real.exp (-a * t ^ 2)) |θ| := by
    funext θ
    simp only [pow_abs]
    rw [abs_of_nonneg (by positivity : (0 : ℝ) ≤ θ ^ 4), abs_of_nonneg (sq_nonneg θ)]
  rw [h1, integral_comp_abs (f := fun t : ℝ => t ^ 4 * Real.exp (-a * t ^ 2))]
  have h2 : ∫ t in Set.Ioi (0 : ℝ), t ^ 4 * Real.exp (-a * t ^ 2)
      = ∫ t in Set.Ioi (0 : ℝ), t ^ (4 : ℝ) * Real.exp (-a * t ^ (2 : ℝ)) := by
    refine setIntegral_congr_fun measurableSet_Ioi fun t ht => ?_
    rw [show (4 : ℝ) = ((4 : ℕ) : ℝ) by norm_num, show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num,
      Real.rpow_natCast, Real.rpow_natCast]
  rw [h2, integral_rpow_mul_exp_neg_mul_rpow (by norm_num) (by norm_num) ha]
  have hG : Real.Gamma ((4 + 1) / 2) = 3 * Real.sqrt Real.pi / 4 := by
    have := Real.Gamma_nat_add_half 2
    rw [show ((4 : ℝ) + 1) / 2 = ((2 : ℕ) : ℝ) + 1 / 2 by norm_num, this]
    norm_num [Nat.doubleFactorial]
  rw [hG, show (-((4 : ℝ) + 1) / 2) = -(5 / 2 : ℝ) by norm_num]
  ring


theorem aN_pos {b N : ℕ} (hb : 2 ≤ b) (hN : 1 ≤ N) : 0 < aN b N := by
  have hb2 : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast hN
  unfold aN
  have : (0 : ℝ) < (b : ℝ) ^ 2 - 1 := by nlinarith
  have := Real.pi_pos
  positivity

/-- `σ_N√(2π) = √(a/π)` -/
theorem sig_eq {b N : ℕ} (hb : 1 ≤ b) :
    Real.sqrt (sig2 b N) * Real.sqrt (2 * Real.pi) = Real.sqrt (aN b N / Real.pi) := by
  have hb1 : (1 : ℝ) ≤ b := by exact_mod_cast hb
  have h0 : 0 ≤ sig2 b N := by
    unfold sig2; have : (0 : ℝ) ≤ (b : ℝ) ^ 2 - 1 := by nlinarith
    positivity
  rw [← Real.sqrt_mul h0]
  congr 1
  unfold sig2 aN
  field_simp
  ring

/-- N17: `(π²/6)(b² − 1)θ₀² ≥ 0.4111` at `θ₀ = 1/(2b)`, `b ≥ 64` -/
theorem n17 {b : ℕ} (hb : 64 ≤ b) :
    0.4111 ≤ Real.pi ^ 2 / 6 * ((b : ℝ) ^ 2 - 1) * (1 / (2 * (b : ℝ))) ^ 2 := by
  have hb64 : (64 : ℝ) ≤ b := by exact_mod_cast hb
  have hpi : (3.141592 : ℝ) ^ 2 ≤ Real.pi ^ 2 := by
    have := Real.pi_gt_d6; nlinarith
  have hb0 : (0 : ℝ) < b := by linarith
  have e : Real.pi ^ 2 / 6 * ((b : ℝ) ^ 2 - 1) * (1 / (2 * (b : ℝ))) ^ 2
      = Real.pi ^ 2 / 24 * (1 - 1 / (b : ℝ) ^ 2) := by
    field_simp; ring
  rw [e]
  have h1 : 1 / (b : ℝ) ^ 2 ≤ 1 / 4096 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  nlinarith

/-- `aθ₀² ≥ 0.4111·N` -/
theorem aN_theta0 {b N : ℕ} (hb : 64 ≤ b) :
    0.4111 * N ≤ aN b N * (1 / (2 * (b : ℝ))) ^ 2 := by
  have := n17 hb
  have e : aN b N * (1 / (2 * (b : ℝ))) ^ 2
      = N * (Real.pi ^ 2 / 6 * ((b : ℝ) ^ 2 - 1) * (1 / (2 * (b : ℝ))) ^ 2) := by
    unfold aN; ring
  rw [e]
  have : (0 : ℝ) ≤ N := N.cast_nonneg
  nlinarith

open Filter Topology in
/-- N23: `∫_{θ₀}^∞ θ e^{−aθ²} dθ = e^{−aθ₀²}/(2a)` -/
theorem integral_Ioi_mul_gauss {a : ℝ} (ha : 0 < a) (c : ℝ) :
    ∫ θ in Set.Ioi c, θ * Real.exp (-a * θ ^ 2) = Real.exp (-a * c ^ 2) / (2 * a) := by
  have hd : ∀ x ∈ Set.Ici c, HasDerivAt (fun θ => -Real.exp (-a * θ ^ 2) / (2 * a))
      (x * Real.exp (-a * x ^ 2)) x := by
    intro x _
    have h1 : HasDerivAt (fun θ : ℝ => -a * θ ^ 2) (-a * (2 * x)) x := by
      simpa using ((hasDerivAt_pow 2 x).const_mul (-a))
    have h2 := (h1.exp.neg).div_const (2 * a)
    convert h2 using 1
    field_simp
  have ht : Tendsto (fun θ : ℝ => -Real.exp (-a * θ ^ 2) / (2 * a)) atTop (𝓝 0) := by
    have h1 : Tendsto (fun θ : ℝ => -a * θ ^ 2) atTop atBot := by
      have : Tendsto (fun θ : ℝ => θ ^ 2) atTop atTop := tendsto_pow_atTop two_ne_zero
      exact this.const_mul_atTop_of_neg (by linarith)
    have h2 := (Real.tendsto_exp_atBot.comp h1).neg.div_const (2 * a)
    simpa using h2
  rw [integral_Ioi_of_hasDerivAt_of_tendsto' hd (integrable_mul_exp_neg_mul_sq ha).integrableOn ht]
  ring

/-- 8.1 (e) before the factor `σ√(2π)`: `∫_{θ₀}^∞ e^{−aθ²} ≤ e^{−aθ₀²}/(2aθ₀)` -/
theorem integral_Ioi_gauss_le {a c : ℝ} (ha : 0 < a) (hc : 0 < c) :
    ∫ θ in Set.Ioi c, Real.exp (-a * θ ^ 2) ≤ Real.exp (-a * c ^ 2) / (2 * a * c) := by
  have hint : IntegrableOn (fun θ : ℝ => Real.exp (-a * θ ^ 2)) (Set.Ioi c) :=
    (integrable_exp_neg_mul_sq ha).integrableOn
  have hint2 : IntegrableOn (fun θ : ℝ => (1 / c) * (θ * Real.exp (-a * θ ^ 2))) (Set.Ioi c) :=
    ((integrable_mul_exp_neg_mul_sq ha).const_mul (1 / c)).integrableOn
  calc ∫ θ in Set.Ioi c, Real.exp (-a * θ ^ 2)
      ≤ ∫ θ in Set.Ioi c, (1 / c) * (θ * Real.exp (-a * θ ^ 2)) := by
        refine setIntegral_mono_on hint hint2 measurableSet_Ioi fun θ hθ => ?_
        have hθ' : c < θ := hθ
        rw [← mul_assoc]
        have : 1 ≤ 1 / c * θ := by rw [div_mul_eq_mul_div, one_mul, le_div_iff₀ hc]; linarith
        nlinarith [Real.exp_pos (-a * θ ^ 2)]
    _ = Real.exp (-a * c ^ 2) / (2 * a * c) := by
        rw [integral_const_mul, integral_Ioi_mul_gauss ha]
        field_simp

/-- 8.1 (e): `σ_N√(2π)·T₃ ≤ e^{−0.4111N}`, `T₃ = ∫_{|θ|>θ₀} e^{−aθ²} = 2∫_{θ₀}^∞ e^{−aθ²}` -/
theorem T3_le {b N : ℕ} (hb : 64 ≤ b) (hN : 4 ≤ N) :
    Real.sqrt (sig2 b N) * Real.sqrt (2 * Real.pi) *
      (2 * ∫ θ in Set.Ioi (1 / (2 * (b : ℝ))), Real.exp (-aN b N * θ ^ 2))
      ≤ Real.exp (-0.4111 * N) := by
  have ha := aN_pos (by omega : 2 ≤ b) (by omega : 1 ≤ N)
  have hb0 : (0 : ℝ) < b := by have : (64 : ℝ) ≤ b := by exact_mod_cast hb
                               linarith
  have hc : 0 < 1 / (2 * (b : ℝ)) := by positivity
  set c := 1 / (2 * (b : ℝ)) with hcdef
  set a := aN b N with hadef
  rw [sig_eq (by omega)]
  have hS0 : 0 ≤ Real.sqrt (a / Real.pi) := Real.sqrt_nonneg _
  have hI := integral_Ioi_gauss_le ha hc
  have hac := aN_theta0 (N := N) hb
  rw [← hcdef, ← hadef] at hac
  have hN4 : (4 : ℝ) ≤ N := by exact_mod_cast hN
  -- √(a/π) ≤ a c
  have hsq : Real.sqrt (a / Real.pi) ≤ a * c := by
    rw [Real.sqrt_le_left (by positivity)]
    rw [div_le_iff₀ Real.pi_pos]
    have h3 : (1 : ℝ) ≤ Real.pi * (a * c ^ 2) := by
      have := Real.pi_gt_three; nlinarith
    nlinarith
  calc Real.sqrt (a / Real.pi) * (2 * ∫ θ in Set.Ioi c, Real.exp (-a * θ ^ 2))
      ≤ Real.sqrt (a / Real.pi) * (2 * (Real.exp (-a * c ^ 2) / (2 * a * c))) := by gcongr
    _ = Real.sqrt (a / Real.pi) / (a * c) * Real.exp (-(a * c ^ 2)) := by
        field_simp
    _ ≤ 1 * Real.exp (-(0.4111 * N)) := by
        gcongr
        · rw [div_le_one (by positivity)]; exact hsq
    _ = Real.exp (-0.4111 * N) := by ring_nf

/-- 𝒟 is continuous on `[−1/2, 1/2]` (it is a trigonometric polynomial there) -/
theorem Dker_contOn {b : ℕ} (hb : 0 < b) : ContinuousOn (Dker b) (Set.Icc (-1 / 2) (1 / 2)) := by
  have hc : Continuous (fun θ : ℝ => ∑ y ∈ Icc 0 (1 * ((b : ℤ) - 1)),
      U b 1 y * Real.cos (2 * Real.pi * θ * ((y : ℝ) - cen b 1))) := by fun_prop
  refine hc.continuousOn.congr fun θ hθ => ?_
  have h := Dker_pow_mul_cos hb 1 (abs_le.mpr ⟨by linarith [hθ.1], hθ.2⟩) (cen b 1)
  simpa using h

theorem Dker_neg (b : ℕ) (θ : ℝ) : Dker b (-θ) = Dker b θ := by
  by_cases h : θ = 0
  · simp [h]
  · have h' : -θ ≠ 0 := neg_ne_zero.mpr h
    simp only [Dker, h, h', ↓reduceIte, mul_neg, Real.sin_neg, neg_div_neg_eq, mul_neg]

/-- `θ⁴ e^{−aθ²}` is integrable -/
theorem integrable_pow4_gauss {a : ℝ} (ha : 0 < a) :
    Integrable (fun θ : ℝ => θ ^ 4 * Real.exp (-a * θ ^ 2)) := by
  refine (integrable_rpow_mul_exp_neg_mul_sq ha (show (-1 : ℝ) < 4 by norm_num)).congr
    (Filter.Eventually.of_forall fun x => ?_)
  simp only
  rw [show (4 : ℝ) = ((4 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]

/-- 8.1 (c) pointwise: `|𝒟^N − e^{−aθ²}| ≤ c₄N b⁴θ⁴ e^{−aθ²}` for `|θ| ≤ θ₀` -/
theorem T1_pt {b N : ℕ} (hb : 2 ≤ b) {θ : ℝ} (hθ : |θ| ≤ 1 / (2 * (b : ℝ))) :
    |Dker b θ ^ N - Real.exp (-aN b N * θ ^ 2)|
      ≤ Real.pi ^ 4 / 135 * N * (b : ℝ) ^ 4 * (θ ^ 4 * Real.exp (-aN b N * θ ^ 2)) := by
  have hb2 : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have hb0 : (0 : ℝ) < b := by linarith
  set E := Real.pi ^ 2 / 6 * ((b : ℝ) ^ 2 - 1) * θ ^ 2 with hE
  set F := Real.pi ^ 4 / 135 * ((b : ℝ) * θ) ^ 4 with hF
  have hlo : Real.exp (-E - F) ≤ Dker b θ := by
    have := Dker_ge hb hθ; rw [hE, hF]; convert this using 2; ring
  have hup : Dker b θ ≤ Real.exp (-E) := by
    by_cases h0 : θ = 0
    · subst h0; simp [Dker, hE]
    · have h1 : |θ| < 1 / b := by
        refine lt_of_le_of_lt hθ ?_
        rw [div_lt_div_iff₀ (by positivity) hb0]; linarith
      have := (Dker_le hb (abs_pos.mpr h0) h1).2
      rw [hE]; convert this using 2; ring
  have hD0 : 0 ≤ Dker b θ := le_trans (Real.exp_pos _).le hlo
  have hNE : aN b N * θ ^ 2 = N * E := by rw [hE]; unfold aN; ring
  have h1 : Dker b θ ^ N ≤ Real.exp (-aN b N * θ ^ 2) := by
    rw [neg_mul, hNE, ← mul_neg, Real.exp_nat_mul]
    exact pow_le_pow_left₀ hD0 hup N
  have h2 : Real.exp (-aN b N * θ ^ 2) * Real.exp (-(N * F)) ≤ Dker b θ ^ N := by
    rw [← Real.exp_add, neg_mul, hNE, show -(N * E) + -(N * F) = N * (-E - F) by ring,
      Real.exp_nat_mul]
    exact pow_le_pow_left₀ (Real.exp_pos _).le hlo N
  have h3 : 1 - Real.exp (-(N * F)) ≤ N * F := by
    have := Real.add_one_le_exp (-(N * F)); linarith
  rw [abs_of_nonpos (by linarith)]
  have hg := Real.exp_pos (-aN b N * θ ^ 2)
  calc -(Dker b θ ^ N - Real.exp (-aN b N * θ ^ 2))
      ≤ Real.exp (-aN b N * θ ^ 2) * (1 - Real.exp (-(N * F))) := by nlinarith
    _ ≤ Real.exp (-aN b N * θ ^ 2) * (N * F) := by gcongr
    _ = Real.pi ^ 4 / 135 * N * (b : ℝ) ^ 4 * (θ ^ 4 * Real.exp (-aN b N * θ ^ 2)) := by
        rw [hF]; ring

theorem rpow_neg_five_halves {a : ℝ} (ha : 0 < a) :
    a ^ (-(5 / 2 : ℝ)) = 1 / (a ^ 2 * Real.sqrt a) := by
  rw [Real.rpow_neg ha.le, show (5 / 2 : ℝ) = 2 + 1 / 2 by norm_num, Real.rpow_add ha,
    Real.sqrt_eq_rpow, Real.rpow_two]
  exact (one_div _).symm

/-- 8.1 (c): `σ_N√(2π)·T₁ ≤ 0.2001/N`, `T₁ = ∫_{|θ|≤θ₀} |𝒟^N − e^{−aθ²}|` -/
theorem T1_le {b N : ℕ} (hb : 64 ≤ b) (hN : 4 ≤ N) :
    Real.sqrt (sig2 b N) * Real.sqrt (2 * Real.pi) *
      ∫ θ in (-(1 / (2 * (b : ℝ))))..(1 / (2 * (b : ℝ))),
        |Dker b θ ^ N - Real.exp (-aN b N * θ ^ 2)| ≤ 0.2001 / N := by
  have ha := aN_pos (by omega : 2 ≤ b) (by omega : 1 ≤ N)
  have hb64 : (64 : ℝ) ≤ b := by exact_mod_cast hb
  have hb0 : (0 : ℝ) < b := by linarith
  have hN0 : (0 : ℝ) < N := by have : (4 : ℝ) ≤ N := by exact_mod_cast hN
                               linarith
  set c := 1 / (2 * (b : ℝ)) with hcdef
  have hc : 0 < c := by positivity
  have hc2 : c ≤ 1 / 2 := by rw [hcdef, div_le_div_iff₀ (by positivity) (by norm_num)]; linarith
  set a := aN b N with hadef
  set K := Real.pi ^ 4 / 135 * N * (b : ℝ) ^ 4 with hK
  have hsub : Set.uIcc (-c) c ⊆ Set.Icc (-1 / 2) (1 / 2) := by
    rw [Set.uIcc_of_le (by linarith)]
    exact Set.Icc_subset_Icc (by linarith) hc2
  have hi1 : IntervalIntegrable (fun θ => |Dker b θ ^ N - Real.exp (-a * θ ^ 2)|) volume (-c) c := by
    refine ContinuousOn.intervalIntegrable ?_
    exact (((Dker_contOn (by omega)).mono hsub).pow N).sub (by fun_prop) |>.abs
  have hi2 : IntervalIntegrable (fun θ => K * (θ ^ 4 * Real.exp (-a * θ ^ 2))) volume (-c) c :=
    (Continuous.intervalIntegrable (by fun_prop) _ _)
  have hT : ∫ θ in (-c)..c, |Dker b θ ^ N - Real.exp (-a * θ ^ 2)|
      ≤ K * ((3 / 4) * Real.sqrt Real.pi * a ^ (-(5 / 2 : ℝ))) := by
    calc ∫ θ in (-c)..c, |Dker b θ ^ N - Real.exp (-a * θ ^ 2)|
        ≤ ∫ θ in (-c)..c, K * (θ ^ 4 * Real.exp (-a * θ ^ 2)) :=
          intervalIntegral.integral_mono_on (by linarith) hi1 hi2 fun θ hθ =>
            T1_pt (by omega) (abs_le.mpr ⟨hθ.1, hθ.2⟩)
      _ = K * ∫ θ in (-c)..c, θ ^ 4 * Real.exp (-a * θ ^ 2) := intervalIntegral.integral_const_mul _ _
      _ ≤ K * ∫ θ : ℝ, θ ^ 4 * Real.exp (-a * θ ^ 2) := by
          gcongr
          rw [intervalIntegral.integral_of_le (by linarith)]
          exact setIntegral_le_integral (integrable_pow4_gauss ha)
            (Filter.Eventually.of_forall fun θ => by positivity)
      _ = K * ((3 / 4) * Real.sqrt Real.pi * a ^ (-(5 / 2 : ℝ))) := by rw [gauss_fourth ha]
  rw [sig_eq (by omega)]
  calc Real.sqrt (a / Real.pi) * ∫ θ in (-c)..c, |Dker b θ ^ N - Real.exp (-a * θ ^ 2)|
      ≤ Real.sqrt (a / Real.pi) * (K * ((3 / 4) * Real.sqrt Real.pi * a ^ (-(5 / 2 : ℝ)))) := by
        gcongr
    _ = (b : ℝ) ^ 4 / (5 * N * ((b : ℝ) ^ 2 - 1) ^ 2) := by
        have hpi := Real.pi_pos
        have hsa : 0 < Real.sqrt a := Real.sqrt_pos.mpr ha
        have hsp : 0 < Real.sqrt Real.pi := Real.sqrt_pos.mpr hpi
        have hb1 : (0 : ℝ) < (b : ℝ) ^ 2 - 1 := by nlinarith
        rw [rpow_neg_five_halves ha, Real.sqrt_div' _ hpi.le]
        have e1 : Real.sqrt a / Real.sqrt Real.pi * (K * ((3 / 4) * Real.sqrt Real.pi *
            (1 / (a ^ 2 * Real.sqrt a)))) = (3 / 4) * K / a ^ 2 := by
          field_simp
        rw [e1, hK, hadef]
        unfold aN
        field_simp
        ring
    _ ≤ 0.2001 / N := by
        have hb1 : (0 : ℝ) < (b : ℝ) ^ 2 - 1 := by nlinarith
        rw [div_le_div_iff₀ (by positivity) hN0]
        have h4 : (4096 : ℝ) ≤ (b : ℝ) ^ 2 := by nlinarith
        have hq : 0 ≤ 0.0005 * ((b : ℝ) ^ 2) ^ 2 - 2.001 * (b : ℝ) ^ 2 + 1.0005 := by nlinarith
        have e : (b : ℝ) ^ 4 = ((b : ℝ) ^ 2) ^ 2 := by ring
        rw [e]
        nlinarith [mul_nonneg hN0.le hq]

/-- (A6) on `[1/b, 1/2]`: `|𝒟(θ)| ≤ 1/(2bθ)` -/
theorem Dker_far {b : ℕ} (hb : 1 ≤ b) {θ : ℝ} (h1 : 1 / (b : ℝ) ≤ θ) (h2 : θ ≤ 1 / 2) :
    |Dker b θ| ≤ 1 / (2 * b * θ) := by
  have hb0 : (0 : ℝ) < b := by exact_mod_cast hb
  have hθ : 0 < θ := lt_of_lt_of_le (by positivity) h1
  have hs : 2 * θ ≤ Real.sin (Real.pi * θ) := by
    have := Real.mul_le_sin (x := Real.pi * θ) (by positivity) (by nlinarith [Real.pi_pos])
    rwa [← mul_assoc, div_mul_cancel₀ _ Real.pi_ne_zero] at this
  simp only [Dker, hθ.ne', ↓reduceIte]
  rw [abs_div, abs_of_pos (by nlinarith : (0 : ℝ) < b * Real.sin (Real.pi * θ))]
  rw [div_le_div_iff₀ (by nlinarith) (by positivity)]
  have := Real.abs_sin_le_one (Real.pi * b * θ)
  have h2b : (0 : ℝ) ≤ 2 * b * θ := by positivity
  nlinarith [mul_le_mul_of_nonneg_left hs hb0.le, mul_le_mul_of_nonneg_right this h2b]

/-- on `[θ₀, 1/b]`: `|𝒟|^N ≤ e^{−0.4111N}` -/
theorem Dker_near {b N : ℕ} (hb : 64 ≤ b) (hN : 1 ≤ N) {θ : ℝ} (h1 : 1 / (2 * (b : ℝ)) ≤ θ)
    (h2 : θ ≤ 1 / b) : |Dker b θ| ^ N ≤ Real.exp (-0.4111 * N) := by
  have hb0 : (0 : ℝ) < b := by have : (64 : ℝ) ≤ b := by exact_mod_cast hb
                               linarith
  have hθ : 0 < θ := lt_of_lt_of_le (by positivity) h1
  rcases lt_or_eq_of_le h2 with h2 | h2
  · have hD := Dker_le (by omega : 2 ≤ b) (abs_pos.mpr hθ.ne') (by rwa [abs_of_pos hθ])
    rw [abs_of_pos hD.1]
    have hle : Dker b θ ≤ Real.exp (-0.4111) := by
      refine hD.2.trans (Real.exp_le_exp.mpr ?_)
      have := n17 hb
      have : (64 : ℝ) ≤ b := by exact_mod_cast hb
      have hb1 : (0 : ℝ) ≤ (b : ℝ) ^ 2 - 1 := by nlinarith
      have : (1 / (2 * (b : ℝ))) ^ 2 ≤ θ ^ 2 := pow_le_pow_left₀ (by positivity) h1 2
      have : Real.pi ^ 2 / 6 * ((b : ℝ) ^ 2 - 1) * (1 / (2 * (b : ℝ))) ^ 2
          ≤ Real.pi ^ 2 / 6 * ((b : ℝ) ^ 2 - 1) * θ ^ 2 := by gcongr
      nlinarith
    calc Dker b θ ^ N ≤ Real.exp (-0.4111) ^ N := pow_le_pow_left₀ hD.1.le hle N
      _ = Real.exp (-0.4111 * N) := by rw [← Real.exp_nat_mul]; ring_nf
  · subst h2
    have : Dker b (1 / b) = 0 := by
      simp only [Dker, one_div_ne_zero hb0.ne', ↓reduceIte]
      rw [show Real.pi * b * (1 / b) = Real.pi by field_simp, Real.sin_pi, zero_div]
    rw [this, abs_zero, zero_pow (by omega)]
    exact (Real.exp_pos _).le

/-- N22: `∫_{1/b}^{1/2} (2bθ)^{−N} dθ ≤ 2^{1−N}/(2b(N − 1))` -/
theorem n22 {b N : ℕ} (hb : 2 ≤ b) (hN : 2 ≤ N) :
    ∫ θ in (1 / (b : ℝ))..(1 / 2), (2 * b * θ) ^ (-(N : ℤ))
      ≤ 2 ^ (1 - (N : ℤ)) / (N - 1) / (2 * b) := by
  have hb0 : (0 : ℝ) < b := by have : (2 : ℝ) ≤ b := by exact_mod_cast hb
                               linarith
  have hb2 : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have hN1 : (1 : ℝ) < N := by have : (2 : ℝ) ≤ N := by exact_mod_cast hN
                               linarith
  have hc : (2 * (b : ℝ)) ≠ 0 := by positivity
  rw [intervalIntegral.integral_comp_mul_left (fun t : ℝ => t ^ (-(N : ℤ))) hc]
  have e1 : 2 * (b : ℝ) * (1 / b) = 2 := by field_simp
  have e2 : 2 * (b : ℝ) * (1 / 2) = b := by ring
  rw [e1, e2, integral_zpow (Or.inr ⟨by omega, by
    rw [Set.uIcc_of_le hb2]; intro h; linarith [h.1]⟩)]
  have hpos : 0 ≤ (b : ℝ) ^ (-(N : ℤ) + 1) := by positivity
  have e3 : (((-(N : ℤ)) : ℤ) : ℝ) + 1 = -((N : ℝ) - 1) := by push_cast; ring
  have e4 : (-(N : ℤ) + 1) = 1 - (N : ℤ) := by ring
  rw [e3, e4, smul_eq_mul]
  rw [div_neg, ← neg_div, neg_sub]
  have hN0 : (0 : ℝ) < (N : ℝ) - 1 := by linarith
  rw [inv_mul_eq_div]
  gcongr
  have : 0 ≤ (b : ℝ) ^ (1 - (N : ℤ)) := by positivity
  linarith

/-- 8.1 (d): `σ_N√(2π)·T₂ ≤ 0.7237√N·(e^{−0.4111N} + 2^{1−N}/(N − 1))`,
`T₂ = ∫_{θ₀<|θ|≤1/2} |𝒟|^N` -/
theorem T2_le {b N : ℕ} (hb : 64 ≤ b) (hN : 4 ≤ N) :
    Real.sqrt (sig2 b N) * Real.sqrt (2 * Real.pi) *
      ((∫ θ in (-1 / 2 : ℝ)..(-(1 / (2 * (b : ℝ)))), |Dker b θ| ^ N)
        + ∫ θ in (1 / (2 * (b : ℝ)))..(1 / 2), |Dker b θ| ^ N)
      ≤ 0.7237 * Real.sqrt N * (Real.exp (-0.4111 * N) + 2 ^ (1 - (N : ℤ)) / (N - 1)) := by
  have hb64 : (64 : ℝ) ≤ b := by exact_mod_cast hb
  have hb0 : (0 : ℝ) < b := by linarith
  have hN4 : (4 : ℝ) ≤ N := by exact_mod_cast hN
  set c := 1 / (2 * (b : ℝ)) with hcdef
  have hc : 0 < c := by positivity
  have hcb : c ≤ 1 / b := by rw [hcdef, div_le_div_iff₀ (by positivity) hb0]; linarith
  have hb2 : 1 / (b : ℝ) ≤ 1 / 2 := by rw [div_le_div_iff₀ hb0 (by norm_num)]; linarith
  have hcont : ContinuousOn (fun θ => |Dker b θ| ^ N) (Set.Icc (-1 / 2) (1 / 2)) :=
    ((Dker_contOn (by omega)).abs).pow N
  have hii : ∀ u v : ℝ, -1 / 2 ≤ u → u ≤ v → v ≤ 1 / 2 →
      IntervalIntegrable (fun θ => |Dker b θ| ^ N) volume u v := by
    intro u v hu huv hv
    refine ContinuousOn.intervalIntegrable (hcont.mono ?_)
    rw [Set.uIcc_of_le huv]; exact Set.Icc_subset_Icc hu hv
  -- the left half equals the right half
  have hL : ∫ θ in (-1 / 2 : ℝ)..(-c), |Dker b θ| ^ N = ∫ θ in c..(1 / 2), |Dker b θ| ^ N := by
    have := intervalIntegral.integral_comp_neg (a := c) (b := 1 / 2) (fun θ => |Dker b θ| ^ N)
    simp only [Dker_neg] at this
    rw [this]; norm_num
  have hsplit : ∫ θ in c..(1 / 2), |Dker b θ| ^ N
      = (∫ θ in c..(1 / b), |Dker b θ| ^ N) + ∫ θ in (1 / b)..(1 / 2), |Dker b θ| ^ N :=
    (intervalIntegral.integral_add_adjacent_intervals (hii _ _ (by linarith) hcb (by linarith))
      (hii _ _ (by linarith) hb2 le_rfl)).symm
  have hnear : ∫ θ in c..(1 / b), |Dker b θ| ^ N ≤ (1 / b - c) * Real.exp (-0.4111 * N) := by
    calc ∫ θ in c..(1 / b), |Dker b θ| ^ N ≤ ∫ θ in c..(1 / b), Real.exp (-0.4111 * N) :=
          intervalIntegral.integral_mono_on hcb (hii _ _ (by linarith) hcb (by linarith))
            intervalIntegrable_const fun θ hθ => Dker_near hb (by omega) hθ.1 hθ.2
      _ = (1 / b - c) * Real.exp (-0.4111 * N) := by
          rw [intervalIntegral.integral_const, smul_eq_mul]
  have hfar : ∫ θ in (1 / b)..(1 / 2), |Dker b θ| ^ N
      ≤ 2 ^ (1 - (N : ℤ)) / (N - 1) / (2 * b) := by
    refine le_trans (intervalIntegral.integral_mono_on hb2 (hii _ _ (by linarith) hb2 le_rfl) ?_
      fun θ hθ => ?_) (n22 (by omega) (by omega))
    · refine ContinuousOn.intervalIntegrable ?_
      rw [Set.uIcc_of_le hb2]
      refine ContinuousOn.zpow₀ (by fun_prop) _ fun θ hθ => Or.inl ?_
      have : 0 < θ := lt_of_lt_of_le (by positivity) hθ.1
      positivity
    · have hθ0 : 0 < θ := lt_of_lt_of_le (by positivity) hθ.1
      calc |Dker b θ| ^ N ≤ (1 / (2 * b * θ)) ^ N :=
            pow_le_pow_left₀ (abs_nonneg _) (Dker_far (by omega) hθ.1 hθ.2) N
        _ = (2 * b * θ) ^ (-(N : ℤ)) := by rw [zpow_neg, zpow_natCast, one_div, inv_pow]
  rw [hL, hsplit]
  have hS : Real.sqrt (sig2 b N) * Real.sqrt (2 * Real.pi) ≤ 0.7237 * b * Real.sqrt N := by
    rw [sig_eq (by omega), Real.sqrt_le_iff]
    refine ⟨by positivity, ?_⟩
    rw [mul_pow, Real.sq_sqrt (by positivity), div_le_iff₀ Real.pi_pos]
    unfold aN
    have hpi := Real.pi_lt_d6
    have hpi0 := Real.pi_pos
    have hN0 : (0 : ℝ) ≤ N := by linarith
    have : Real.pi ^ 2 * N * ((b : ℝ) ^ 2 - 1) / 6 ≤ Real.pi * (Real.pi / 6) * N * (b : ℝ) ^ 2 := by
      have : Real.pi ^ 2 * N * ((b : ℝ) ^ 2 - 1) ≤ Real.pi ^ 2 * N * (b : ℝ) ^ 2 := by
        have : 0 ≤ Real.pi ^ 2 * N := by positivity
        nlinarith
      nlinarith
    refine this.trans ?_
    have h6 : Real.pi / 6 ≤ 0.7237 ^ 2 := by nlinarith
    have : 0 ≤ Real.pi * N * (b : ℝ) ^ 2 := by positivity
    nlinarith
  have hE : 0 ≤ Real.exp (-0.4111 * N) := (Real.exp_pos _).le
  have hZ : 0 ≤ (2 : ℝ) ^ (1 - (N : ℤ)) / (N - 1) := by
    have : (0 : ℝ) ≤ N - 1 := by linarith
    positivity
  have hsum : (∫ θ in c..(1 / b), |Dker b θ| ^ N) + (∫ θ in (1 / b)..(1 / 2), |Dker b θ| ^ N)
      + ((∫ θ in c..(1 / b), |Dker b θ| ^ N) + ∫ θ in (1 / b)..(1 / 2), |Dker b θ| ^ N)
      ≤ 1 / b * (Real.exp (-0.4111 * N) + 2 ^ (1 - (N : ℤ)) / (N - 1)) := by
    have e : 1 / (b : ℝ) - c = 1 / (2 * b) := by rw [hcdef]; field_simp; ring
    rw [e] at hnear
    have : 1 / (b : ℝ) * (Real.exp (-0.4111 * N) + 2 ^ (1 - (N : ℤ)) / (N - 1))
        = 2 * (1 / (2 * b) * Real.exp (-0.4111 * N) + 2 ^ (1 - (N : ℤ)) / (N - 1) / (2 * b)) := by
      field_simp
    rw [this]; linarith
  have hS0 : 0 ≤ Real.sqrt (sig2 b N) * Real.sqrt (2 * Real.pi) := by positivity
  have hI0 : 0 ≤ (∫ θ in c..(1 / b), |Dker b θ| ^ N) + (∫ θ in (1 / b)..(1 / 2), |Dker b θ| ^ N)
      + ((∫ θ in c..(1 / b), |Dker b θ| ^ N) + ∫ θ in (1 / b)..(1 / 2), |Dker b θ| ^ N) := by
    have h1 : 0 ≤ ∫ θ in c..(1 / b), |Dker b θ| ^ N :=
      intervalIntegral.integral_nonneg hcb fun θ _ => by positivity
    have h2 : 0 ≤ ∫ θ in (1 / b)..(1 / 2), |Dker b θ| ^ N :=
      intervalIntegral.integral_nonneg hb2 fun θ _ => by positivity
    linarith
  calc Real.sqrt (sig2 b N) * Real.sqrt (2 * Real.pi) * ((∫ θ in c..(1 / b), |Dker b θ| ^ N)
        + (∫ θ in (1 / b)..(1 / 2), |Dker b θ| ^ N)
        + ((∫ θ in c..(1 / b), |Dker b θ| ^ N) + ∫ θ in (1 / b)..(1 / 2), |Dker b θ| ^ N))
      ≤ 0.7237 * b * Real.sqrt N * (1 / b * (Real.exp (-0.4111 * N) + 2 ^ (1 - (N : ℤ)) / (N - 1))) :=
        mul_le_mul hS hsum hI0 (by positivity)
    _ = 0.7237 * Real.sqrt N * (Real.exp (-0.4111 * N) + 2 ^ (1 - (N : ℤ)) / (N - 1)) := by
        field_simp

end DigitSum
