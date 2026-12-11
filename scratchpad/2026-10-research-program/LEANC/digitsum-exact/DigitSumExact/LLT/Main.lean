import DigitSumExact.LLT.Integrals

/-!
# Lemma 8.1: the explicit local limit theorem for uniform digits (BLUEPRINT §3.16 `LLT.Main`)

`U_gaussian`: `U_N(x) = I(y)` (`U_eq_integral`), `σ_N√(2π)·Γ(y) = e^{−y²/(2σ²)}` (`gauss_cos`), and
`I − Γ` split as `[−1/2, −θ₀] ∪ [−θ₀, θ₀] ∪ [θ₀, 1/2]` against `[−θ₀, θ₀] ∪ {|θ| > θ₀}`; then `T1_le`, `T2_le`,
`T3_le`. `epsU_le` (N21) without logarithmic derivatives: `2^N ≥ e^{0.4111N}`, `√N ≤ N`, `e^{0.4111N} ≥ 304N²`.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial MeasureTheory

namespace DigitSum

theorem compl_Icc_eq (c : ℝ) : (Set.Icc (-c) c)ᶜ = Set.Iio (-c) ∪ Set.Ioi c := by
  ext x
  simp only [Set.mem_compl_iff, Set.mem_Icc, not_and_or, not_le, Set.mem_union, Set.mem_Iio,
    Set.mem_Ioi]

/-- `∫_{|θ|>c} e^{−aθ²} = 2∫_c^∞ e^{−aθ²}` -/
theorem integral_compl_gauss {a : ℝ} (ha : 0 < a) {c : ℝ} (hc : 0 ≤ c) :
    ∫ θ in (Set.Icc (-c) c)ᶜ, Real.exp (-a * θ ^ 2)
      = 2 * ∫ θ in Set.Ioi c, Real.exp (-a * θ ^ 2) := by
  have hi := integrable_exp_neg_mul_sq ha
  rw [compl_Icc_eq, setIntegral_union (Set.disjoint_left.mpr fun x h1 h2 => by
      simp only [Set.mem_Iio] at h1; simp only [Set.mem_Ioi] at h2; linarith)
    measurableSet_Ioi hi.integrableOn hi.integrableOn]
  have : ∫ θ in Set.Iio (-c), Real.exp (-a * θ ^ 2) = ∫ θ in Set.Ioi c, Real.exp (-a * θ ^ 2) := by
    rw [← integral_Iic_eq_integral_Iio, ← integral_comp_neg_Ioi]
    simp
  rw [this]; ring

/-- `|∫_{|θ|>c} e^{−aθ²} cos(…)| ≤ ∫_{|θ|>c} e^{−aθ²}` -/
theorem abs_integral_compl_le {a : ℝ} (ha : 0 < a) (c y : ℝ) :
    |∫ θ in (Set.Icc (-c) c)ᶜ, Real.exp (-a * θ ^ 2) * Real.cos (2 * Real.pi * θ * y)|
      ≤ ∫ θ in (Set.Icc (-c) c)ᶜ, Real.exp (-a * θ ^ 2) := by
  rw [← Real.norm_eq_abs]
  refine norm_integral_le_of_norm_le (integrable_exp_neg_mul_sq ha).integrableOn
    (Filter.Eventually.of_forall fun θ => ?_)
  rw [Real.norm_eq_abs, abs_mul, abs_of_pos (Real.exp_pos _)]
  exact mul_le_of_le_one_right (Real.exp_pos _).le (Real.abs_cos_le_one _)

/-- `|∫_u^v f| ≤ ∫_u^v g` from `|f| ≤ g` on `[u, v]` -/
theorem abs_interval_le {f g : ℝ → ℝ} {u v : ℝ} (huv : u ≤ v) (hf : IntervalIntegrable f volume u v)
    (hg : IntervalIntegrable g volume u v) (h : ∀ θ ∈ Set.Icc u v, |f θ| ≤ g θ) :
    |∫ θ in u..v, f θ| ≤ ∫ θ in u..v, g θ :=
  (intervalIntegral.abs_integral_le_integral_abs huv).trans
    (intervalIntegral.integral_mono_on huv hf.abs hg h)

/-- **Lemma 8.1.** `|σ_N√(2π)·U_N(x) − e^{−(x−c_N)²/(2σ_N²)}| ≤ ε_U*(N)` for `b ≥ 64`, `N ≥ 4` -/
theorem U_gaussian (b N : ℕ) (hb : 64 ≤ b) (hN : 4 ≤ N) (x : ℤ) :
    |Real.sqrt (sig2 b N) * Real.sqrt (2 * Real.pi) * U b N x
        - Real.exp (-((x : ℝ) - cen b N) ^ 2 / (2 * sig2 b N))| ≤ epsU N := by
  have hb64 : (64 : ℝ) ≤ b := by exact_mod_cast hb
  have hb0 : (0 : ℝ) < b := by linarith
  have hN4 : (4 : ℝ) ≤ N := by exact_mod_cast hN
  have ha := aN_pos (by omega : 2 ≤ b) (by omega : 1 ≤ N)
  set a := aN b N with hadef
  set y := (x : ℝ) - cen b N with hy
  set c := 1 / (2 * (b : ℝ)) with hcdef
  have hc : 0 < c := by positivity
  have hc2 : c ≤ 1 / 2 := by rw [hcdef, div_le_div_iff₀ (by positivity) (by norm_num)]; linarith
  set S := Real.sqrt (sig2 b N) * Real.sqrt (2 * Real.pi) with hSdef
  have hS0 : 0 ≤ S := by positivity
  have hsig : 0 < sig2 b N := by
    unfold sig2; have : (0 : ℝ) < (b : ℝ) ^ 2 - 1 := by nlinarith
    positivity
  -- the Gaussian side
  set g : ℝ → ℝ := fun θ => Real.exp (-a * θ ^ 2) with hg
  set f : ℝ → ℝ := fun θ => Real.cos (2 * Real.pi * θ * y) with hf
  have hG : Real.exp (-y ^ 2 / (2 * sig2 b N)) = S * ∫ θ : ℝ, g θ * f θ := by
    rw [hg, hf]; simp only
    rw [gauss_cos ha, hSdef, sig_eq (by omega), ← mul_assoc,
      ← Real.sqrt_mul (by positivity), div_mul_div_comm, mul_comm a Real.pi,
      div_self (by positivity), Real.sqrt_one, one_mul]
    congr 1
    rw [hadef]; unfold aN sig2
    field_simp
    ring
  have hU := U_eq_integral (by omega : 2 ≤ b) N x
  rw [← hy] at hU
  rw [hU, hG, ← mul_sub, abs_mul, abs_of_nonneg hS0]
  -- continuity on [−1/2, 1/2]
  have hDc : ContinuousOn (fun θ => Dker b θ ^ N * f θ) (Set.Icc (-1 / 2) (1 / 2)) :=
    ((Dker_contOn (by omega)).pow N).mul (by rw [hf]; fun_prop)
  have hii : ∀ u v : ℝ, -1 / 2 ≤ u → u ≤ v → v ≤ 1 / 2 →
      ∀ F : ℝ → ℝ, ContinuousOn F (Set.Icc (-1 / 2) (1 / 2)) → IntervalIntegrable F volume u v := by
    intro u v hu huv hv F hF
    refine ContinuousOn.intervalIntegrable (hF.mono ?_)
    rw [Set.uIcc_of_le huv]; exact Set.Icc_subset_Icc hu hv
  have hAc : ContinuousOn (fun θ => |Dker b θ| ^ N) (Set.Icc (-1 / 2) (1 / 2)) :=
    ((Dker_contOn (by omega)).abs).pow N
  -- split I
  have hI : ∫ θ in (-1 / 2 : ℝ)..(1 / 2), Dker b θ ^ N * f θ
      = (∫ θ in (-1 / 2 : ℝ)..(-c), Dker b θ ^ N * f θ) + (∫ θ in (-c)..c, Dker b θ ^ N * f θ)
        + ∫ θ in c..(1 / 2), Dker b θ ^ N * f θ := by
    rw [intervalIntegral.integral_add_adjacent_intervals
        (hii _ _ le_rfl (by linarith) (by linarith) _ hDc) (hii _ _ (by linarith) (by linarith)
          (by linarith) _ hDc),
      intervalIntegral.integral_add_adjacent_intervals
        (hii _ _ le_rfl (by linarith) (by linarith) _ hDc) (hii _ _ (by linarith) hc2 le_rfl _ hDc)]
  -- split G
  have hgf : Integrable (fun θ => g θ * f θ) := by
    refine (integrable_exp_neg_mul_sq ha).mono'
      (show Continuous (fun θ : ℝ => g θ * f θ) by simp only [hg, hf]; fun_prop).aestronglyMeasurable
      (Filter.Eventually.of_forall fun θ => ?_)
    rw [hg, hf]; simp only
    rw [Real.norm_eq_abs, abs_mul, abs_of_pos (Real.exp_pos _)]
    exact mul_le_of_le_one_right (Real.exp_pos _).le (Real.abs_cos_le_one _)
  have hGs : ∫ θ : ℝ, g θ * f θ
      = (∫ θ in (-c)..c, g θ * f θ) + ∫ θ in (Set.Icc (-c) c)ᶜ, g θ * f θ := by
    rw [← integral_add_compl measurableSet_Icc hgf, integral_Icc_eq_integral_Ioc,
      intervalIntegral.integral_of_le (by linarith)]
  rw [hI, hGs]
  -- the three bounds
  have hgc : ContinuousOn (fun θ => g θ * f θ) (Set.Icc (-1 / 2) (1 / 2)) := by
    rw [hg, hf]; exact Continuous.continuousOn (by fun_prop)
  have hM : |(∫ θ in (-c)..c, Dker b θ ^ N * f θ) - ∫ θ in (-c)..c, g θ * f θ|
      ≤ ∫ θ in (-c)..c, |Dker b θ ^ N - Real.exp (-aN b N * θ ^ 2)| := by
    rw [← intervalIntegral.integral_sub (hii _ _ (by linarith) (by linarith) hc2 _ hDc)
      (hii _ _ (by linarith) (by linarith) hc2 _ hgc)]
    refine abs_interval_le (by linarith)
      ((hii _ _ (by linarith) (by linarith) hc2 _ hDc).sub
        (hii _ _ (by linarith) (by linarith) hc2 _ hgc))
      (hii _ _ (by linarith) (by linarith) hc2 _
        ((((Dker_contOn (by omega)).pow N).sub (by fun_prop)).abs)) fun θ _ => ?_
    rw [hg, hf]; simp only
    rw [← sub_mul, abs_mul, ← hadef]
    exact mul_le_of_le_one_right (abs_nonneg _) (Real.abs_cos_le_one _)
  have hpt : ∀ θ, |Dker b θ ^ N * f θ| ≤ |Dker b θ| ^ N := fun θ => by
    rw [hf, abs_mul, abs_pow]
    exact mul_le_of_le_one_right (by positivity) (Real.abs_cos_le_one _)
  have hL : |∫ θ in (-1 / 2 : ℝ)..(-c), Dker b θ ^ N * f θ|
      ≤ ∫ θ in (-1 / 2 : ℝ)..(-c), |Dker b θ| ^ N :=
    abs_interval_le (by linarith) (hii _ _ le_rfl (by linarith) (by linarith) _ hDc)
      (hii _ _ le_rfl (by linarith) (by linarith) _ hAc) fun θ _ => hpt θ
  have hR : |∫ θ in c..(1 / 2), Dker b θ ^ N * f θ| ≤ ∫ θ in c..(1 / 2), |Dker b θ| ^ N :=
    abs_interval_le hc2 (hii _ _ (by linarith) hc2 le_rfl _ hDc)
      (hii _ _ (by linarith) hc2 le_rfl _ hAc) fun θ _ => hpt θ
  have hO : |∫ θ in (Set.Icc (-c) c)ᶜ, g θ * f θ|
      ≤ 2 * ∫ θ in Set.Ioi c, Real.exp (-aN b N * θ ^ 2) := by
    rw [← integral_compl_gauss ha hc.le]
    exact abs_integral_compl_le ha c y
  have h1 := T1_le hb hN
  have h2 := T2_le hb hN
  have h3 := T3_le hb hN
  rw [← hSdef, ← hcdef] at h1 h2 h3
  have htri : |(∫ θ in (-1 / 2 : ℝ)..(-c), Dker b θ ^ N * f θ) + (∫ θ in (-c)..c, Dker b θ ^ N * f θ)
        + (∫ θ in c..(1 / 2), Dker b θ ^ N * f θ)
        - ((∫ θ in (-c)..c, g θ * f θ) + ∫ θ in (Set.Icc (-c) c)ᶜ, g θ * f θ)|
      ≤ (∫ θ in (-c)..c, |Dker b θ ^ N - Real.exp (-aN b N * θ ^ 2)|)
        + ((∫ θ in (-1 / 2 : ℝ)..(-c), |Dker b θ| ^ N) + ∫ θ in c..(1 / 2), |Dker b θ| ^ N)
        + 2 * ∫ θ in Set.Ioi c, Real.exp (-aN b N * θ ^ 2) := by
    have e : (∫ θ in (-1 / 2 : ℝ)..(-c), Dker b θ ^ N * f θ) + (∫ θ in (-c)..c, Dker b θ ^ N * f θ)
        + (∫ θ in c..(1 / 2), Dker b θ ^ N * f θ)
        - ((∫ θ in (-c)..c, g θ * f θ) + ∫ θ in (Set.Icc (-c) c)ᶜ, g θ * f θ)
        = ((∫ θ in (-c)..c, Dker b θ ^ N * f θ) - ∫ θ in (-c)..c, g θ * f θ)
          + ((∫ θ in (-1 / 2 : ℝ)..(-c), Dker b θ ^ N * f θ) + ∫ θ in c..(1 / 2), Dker b θ ^ N * f θ)
          - ∫ θ in (Set.Icc (-c) c)ᶜ, g θ * f θ := by ring
    rw [e]
    refine (abs_sub _ _).trans (add_le_add ((abs_add_le _ _).trans (add_le_add hM
      ((abs_add_le _ _).trans (add_le_add hL hR)))) hO)
  calc S * |(∫ θ in (-1 / 2 : ℝ)..(-c), Dker b θ ^ N * f θ) + (∫ θ in (-c)..c, Dker b θ ^ N * f θ)
        + (∫ θ in c..(1 / 2), Dker b θ ^ N * f θ)
        - ((∫ θ in (-c)..c, g θ * f θ) + ∫ θ in (Set.Icc (-c) c)ᶜ, g θ * f θ)|
      ≤ S * ((∫ θ in (-c)..c, |Dker b θ ^ N - Real.exp (-aN b N * θ ^ 2)|)
        + ((∫ θ in (-1 / 2 : ℝ)..(-c), |Dker b θ| ^ N) + ∫ θ in c..(1 / 2), |Dker b θ| ^ N)
        + 2 * ∫ θ in Set.Ioi c, Real.exp (-aN b N * θ ^ 2)) := by gcongr
    _ ≤ 0.2001 / N + 0.7237 * Real.sqrt N * (Real.exp (-0.4111 * N) + 2 ^ (1 - (N : ℤ)) / (N - 1))
        + Real.exp (-0.4111 * N) := by
        rw [mul_add, mul_add]; linarith
    _ = epsU N := by unfold epsU; ring

/-- `2^N ≥ e^{0.4111N}` -/
theorem two_pow_ge_exp (N : ℕ) : Real.exp (0.4111 * N) ≤ (2 : ℝ) ^ N := by
  have h2 : (2 : ℝ) ^ N = Real.exp (N * Real.log 2) := by
    rw [Real.exp_nat_mul, Real.exp_log (by norm_num)]
  rw [h2, Real.exp_le_exp]
  have := Real.log_two_gt_d9
  have : (0 : ℝ) ≤ N := N.cast_nonneg
  nlinarith

/-- `e^{0.4111N} ≥ 304N²` for `N ≥ 64` -/
theorem exp_ge_sq {t : ℝ} (ht : 64 ≤ t) : 304 * t ^ 2 ≤ Real.exp (0.4111 * t) := by
  have h := Real.pow_div_factorial_le_exp (x := 0.4111 * t) (by positivity) 8
  refine le_trans ?_ h
  have h6 : (64 : ℝ) ^ 6 ≤ t ^ 6 := pow_le_pow_left₀ (by norm_num) ht 6
  have e : (0.4111 * t) ^ 8 / (Nat.factorial 8 : ℝ) = (0.4111 ^ 8 / 40320) * t ^ 6 * t ^ 2 := by
    rw [show (Nat.factorial 8 : ℝ) = 40320 by norm_num [Nat.factorial]]; ring
  rw [e]
  have ht2 : 0 ≤ t ^ 2 := sq_nonneg t
  have hc : (304 : ℝ) ≤ (0.4111 ^ 8 / 40320) * 64 ^ 6 := by norm_num
  nlinarith [mul_le_mul_of_nonneg_left h6 (by norm_num : (0 : ℝ) ≤ 0.4111 ^ 8 / 40320)]

/-- Lemma 8.1, last line: `ε_U*(N) ≤ 0.21/N` for `N ≥ 64` (N21) -/
theorem epsU_le {N : ℕ} (hN : 64 ≤ N) : epsU N ≤ 0.21 / N := by
  have ht : (64 : ℝ) ≤ N := by exact_mod_cast hN
  set t : ℝ := (N : ℝ) with htdef
  have ht0 : 0 < t := by linarith
  set E := Real.exp (-0.4111 * t) with hE
  have hE0 : 0 < E := Real.exp_pos _
  have hEb : E * (304 * t ^ 2) ≤ 1 := by
    have h1 := mul_le_mul_of_nonneg_left (exp_ge_sq ht) hE0.le
    have h2 : E * Real.exp (0.4111 * t) = 1 := by rw [hE, ← Real.exp_add]; simp
    linarith
  have hsq : Real.sqrt t ≤ t := Real.sqrt_le_iff.mpr ⟨ht0.le, by nlinarith⟩
  have hsq0 : 0 ≤ Real.sqrt t := Real.sqrt_nonneg t
  have hz : (2 : ℝ) ^ (1 - (N : ℤ)) ≤ 2 * E := by
    rw [zpow_sub₀ (by norm_num), zpow_one, zpow_natCast, div_eq_mul_inv]
    gcongr
    rw [hE, show -0.4111 * t = -(0.4111 * t) by ring, Real.exp_neg]
    exact inv_anti₀ (Real.exp_pos _) (two_pow_ge_exp N)
  have hz0 : (0 : ℝ) ≤ 2 ^ (1 - (N : ℤ)) := by positivity
  have hz1 : (2 : ℝ) ^ (1 - (N : ℤ)) / (t - 1) ≤ 2 * E := by
    rw [div_le_iff₀ (by linarith)]; nlinarith
  unfold epsU
  rw [← htdef, ← hE]
  have hk : (1 + 0.7237 * Real.sqrt t) * E + 0.7237 * Real.sqrt t * 2 ^ (1 - (N : ℤ)) / (t - 1)
      ≤ 3 * t * E := by
    have : 0.7237 * Real.sqrt t * 2 ^ (1 - (N : ℤ)) / (t - 1)
        = 0.7237 * Real.sqrt t * (2 ^ (1 - (N : ℤ)) / (t - 1)) := by ring
    rw [this]
    nlinarith [mul_le_mul_of_nonneg_left hz1 (by positivity : (0 : ℝ) ≤ 0.7237 * Real.sqrt t),
      mul_le_mul_of_nonneg_right hsq hE0.le]
  have h3 : 3 * t * E ≤ 0.0099 / t := by
    rw [le_div_iff₀ ht0]; nlinarith
  have : 0.2001 / t + 0.0099 / t = 0.21 / t := by ring
  linarith

end DigitSum
