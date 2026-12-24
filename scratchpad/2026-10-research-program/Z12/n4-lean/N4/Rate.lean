import N4.Main

/-!
# N4, part 7: the uniform count with a rate

The package's `UniformCount` says: for every `ε > 0` there is a threshold. Here the same two
counts are bounded with an explicit rate: for every large base `b` of the family the relative
error is at most `1000000000003 * ε` for an `ε` with `ε^9 ≤ 4^9 / b`, that is, at most
`(4 * 10^12 + 12) * b^(-1/9)`.

The three steps of the package are run at one base with the accuracies kept as variables:

* `token_scale`: the body of the package's `mixing_exponential` (module `MixingTheorem`), from its
  `permutation_l1`; the accuracy `δ` at the base `b` only has to satisfy `1 ≤ δ * (b - 1)`;
* `pointwise_at`, `value_at`: the bodies of `pointwise_of_tokens` (`TokenKernel`) and
  `main_of_parts` (`Assembly`);
* `observed_at`: the body of `uniform_of_projection` (`Joint`), with the package's `Discrepancy`.

The exterior count enters through `N4.exterior_rate`. The result still has the two product
statements as hypotheses; they are discharged in `N4.Final`. Nothing of the package is changed.
-/

noncomputable section
namespace N4
open Niceness Niceness.Audit

theorem mainTerm_nonneg {b : ℕ} (hb : 2 ≤ b) : 0 ≤ mainTerm b := by
  have hbr : (2:ℝ) ≤ b := by exact_mod_cast hb
  have h1 : 0 ≤ (b:ℝ)-1 := by linarith
  unfold Niceness.Audit.mainTerm
  positivity

/-- The body of the package's `mixing_exponential`, with the accuracy and the base decoupled:
past the threshold of `permutation_l1`, the token sum is within `δ` of its main term as soon as
`1 ≤ δ * (b - 1)`. -/
theorem token_scale {C : ℝ} (hc : 1 ≤ C) :
    ∃ η₀ : ℝ, 0 < η₀ ∧ η₀ ≤ 1/20 ∧ ∃ B : ℕ,
      ∀ p : Joint.Params, p.C₀ = C → 0 ≤ p.η → p.η ≤ η₀ →
      ∀ b ∈ powTwoFamily, B ≤ b → ∀ δ : ℝ, 1 ≤ δ * ((b:ℝ)-1) →
      ∀ n ∈ A b, ∀ t : Joint.Target b, 0 < Joint.assignments p b n t →
        |Joint.tokenSum p b n t - Joint.mainPerInjection b (Joint.exteriorSize p b)| ≤
          δ * Joint.mainPerInjection b (Joint.exteriorSize p b) := by
  obtain ⟨η,hη,h20,B,hB⟩ := Joint.permutation_l1 C hc
  refine ⟨η,hη,h20,B+2,?_⟩
  intro p hC h0 hη' b hf hb δ hscale n hn t hz
  have he : Even b := by
    obtain ⟨k,hk,_,rfl⟩ := hf
    exact even_two.pow_of_ne_zero (by omega)
  have hr := Joint.has_room h0 (hη'.trans h20) hf hn
  have hh := Joint.height_large p (hC.symm ▸ hc) b
  have hu := (Joint.error_by_fourier p b n t).trans (hB p hC h0 hη' b hf (by omega) n hn t hz)
  rw [Joint.order_card (by omega) he hn hr hz] at hu
  rw [Joint.token_formula (by omega) he hh hn hr hz,abs_div,
    abs_of_nonneg (show (0:ℝ) ≤ (b:ℝ)^(b-Joint.exteriorSize p b) by positivity),
    Joint.mainPerInjection,← mul_div_assoc, ← mul_assoc]
  exact div_le_div_of_nonneg_right (hu.trans (le_mul_of_one_le_left (by positivity) hscale))
    (by positivity)

/-- The body of the package's `pointwise_of_tokens`, at one base and one root. -/
theorem pointwise_at {p : Joint.Params} {b : ℕ} (hf : b ∈ powTwoFamily) (hb : 2 ≤ b) {δ : ℝ}
    {n : ℕ} (hn : n ∈ A b) (hr : Joint.Room p b n) (t : Joint.Target b)
    (hm : 0 < Joint.assignments p b n t →
      |Joint.tokenSum p b n t - Joint.mainPerInjection b (Joint.exteriorSize p b)| ≤
        δ * Joint.mainPerInjection b (Joint.exteriorSize p b)) :
    |Joint.localValue p b n t - Joint.model p b n t| ≤ δ * Joint.model p b n t := by
  have he : Even b := by
    obtain ⟨k,hk,_,rfl⟩ := hf
    exact even_two.pow_of_ne_zero (by omega)
  have hz := (Joint.assignments_bounds p b n t).1
  rw [Joint.local_tokens p hb he hn hr t, Joint.model, mul_comm (Joint.mainPerInjection _ _),
      ← mul_sub, abs_mul, abs_of_nonneg hz, mul_left_comm δ]
  rcases hz.eq_or_lt with heq | hpos
  · simp [← heq]
  · exact mul_le_mul_of_nonneg_left (hm hpos) hz

/-- The body of the package's `main_of_parts`, at one base, with the two accuracies kept apart:
`δ₁` for the permutation estimate and `δ₂` for the exterior count. -/
theorem value_at {p : Joint.Params} {b : ℕ} (hb : 2 ≤ b) (hr : Joint.exteriorSize p b ≤ b)
    {δ₁ δ₂ : ℝ} (h₁ : 0 ≤ δ₁) (h₂ : δ₂ ≤ 1) (t : Joint.Target b)
    (hP : ∀ n ∈ A b, |Joint.localValue p b n t - Joint.model p b n t| ≤
      δ₁ * Joint.model p b n t)
    (ht : |(∑ n ∈ A b, Joint.assignments p b n t) -
        Joint.expectedInjections b (Joint.exteriorSize p b)| ≤
      δ₂ * Joint.expectedInjections b (Joint.exteriorSize p b)) :
    |Joint.value p b t - mainTerm b| ≤ (2*δ₁+δ₂) * mainTerm b := by
  have hbr : 2 ≤ (b:ℝ) := by exact_mod_cast hb
  have hc : 0 ≤ Joint.mainPerInjection b (Joint.exteriorSize p b) := by
    unfold Joint.mainPerInjection
    have : 0 ≤ (b:ℝ)-1 := by linarith
    positivity
  let S := ∑ n ∈ A b, Joint.model p b n t
  have hs : |Joint.value p b t - S| ≤ δ₁ * S := by
    unfold S Joint.value
    rw [← Finset.sum_sub_distrib, Finset.mul_sum]
    exact (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum hP)
  have hs' : |S - mainTerm b| ≤ δ₂ * mainTerm b := by
    unfold S Joint.model
    rw [← Finset.mul_sum, ← Joint.product_formula hr, ← mul_sub, abs_mul, abs_of_nonneg hc,
      mul_left_comm δ₂]
    exact mul_le_mul_of_nonneg_left ht hc
  have hmain : 0 ≤ mainTerm b := mainTerm_nonneg hb
  have hs2 : S ≤ 2 * mainTerm b := by
    linarith [(abs_le.mp hs').2, mul_le_mul_of_nonneg_right h₂ hmain]
  apply (abs_sub_le (Joint.value p b t) S (mainTerm b)).trans
  linarith [mul_le_mul_of_nonneg_left hs2 h₁]

/-- The body of the package's `uniform_of_projection`, at one base: the discrepancy costs
`1/(b-1)` of the main term, by the package's `error_scale`. -/
theorem observed_at {p : Joint.Params} {b : ℕ} (hb : 2 ≤ b) {δ : ℝ} (t : Joint.Target b)
    (hD : |Joint.observed b t - Joint.value p b t| ≤ ((A b).card:ℝ) * Real.exp (-(b:ℝ)))
    (hv : |Joint.value p b t - mainTerm b| ≤ δ * mainTerm b) :
    |Joint.observed b t - mainTerm b| ≤ (1/((b:ℝ)-1) + δ) * mainTerm b := by
  have hbr : (2:ℝ) ≤ b := by exact_mod_cast hb
  have hb1 : (0:ℝ) < (b:ℝ)-1 := by linarith
  have ha := Joint.error_scale hb
  have hr : ((A b).card:ℝ) * Real.exp (-(b:ℝ)) ≤ 1/((b:ℝ)-1) * mainTerm b := by
    rw [one_div, ← div_eq_inv_mul, le_div_iff₀ hb1]
    linarith
  have ht := hD.trans hr
  exact (abs_sub_le (Joint.observed b t) (Joint.value p b t) (mainTerm b)).trans (by linarith)

/-- The two counts of the package's `UniformCount`, with a rate, from the two product
statements. -/
theorem count_rate_of_products (hf : Niceness.Audit.Circle.ActualFar)
    (hm : Niceness.Audit.Circle.ActualMany) :
    ∃ B : ℕ, ∀ b ∈ powTwoFamily, B ≤ b → ∃ ε : ℝ, 0 < ε ∧ ε^9 * (b:ℝ) ≤ 262144 ∧
      |((niceList b).length : ℝ) - mainTerm b| ≤ 1000000000003 * ε * mainTerm b ∧
      ∀ p ∈ swaps b, |4 * (profileCount b p.1 p.2 : ℝ) - mainTerm b| ≤
        1000000000003 * ε * mainTerm b := by
  have hc : 1 ≤ Niceness.SparseWork.rate := by norm_num [Niceness.SparseWork.rate]
  obtain ⟨η,hη,h20,T,hT⟩ := token_scale hc
  let p : Joint.Params := ⟨Niceness.SparseWork.rate,η⟩
  have h0 : 0 < p.η := hη
  have h1 : p.η ≤ 1/20 := h20
  have hs := Niceness.SparseWork.sparse_comparison (p := p) rfl h0 h1
  have hdisc : Joint.Discrepancy p :=
    Niceness.Audit.Circle.discrepancy_of_original hc h0.le h1
      (Niceness.SparseWork.density_pos h0) hs hf hm
  obtain ⟨D,hD⟩ := hdisc
  obtain ⟨K,hK⟩ := exists_nat_gt (3840 / (3*p.η))
  refine ⟨max (max (2^120000) (5*K)) (max T D), ?_⟩
  intro b hfam hb
  obtain ⟨hb',hb₃⟩ := max_le_iff.mp hb
  obtain ⟨hb₁,hb₂⟩ := max_le_iff.mp hb'
  obtain ⟨hbT,hbD⟩ := max_le_iff.mp hb₃
  obtain ⟨s,_,_,he⟩ := id hfam
  have hs120 : 120000 ≤ s := exponent_cutoff hb₁ he
  clear hb hb' hb₁ hb₃
  have hkl : K ≤ rootLen b := by unfold rootLen; omega
  have hcut : 3840 ≤ Joint.guard p b := by
    apply Nat.le_floor
    have h' := (div_lt_iff₀ (by positivity : 0 < 3*p.η)).mp hK
    rw [mul_comm] at h'
    exact le_trans (by exact_mod_cast h'.le : ((3840:ℕ):ℝ) ≤ 3*p.η*K)
      (mul_le_mul_of_nonneg_left (by exact_mod_cast hkl) (by positivity))
  have hbig : 2^130 ≤ b := Low.large_base he hs120
  have hb2 : 2 ≤ b := by omega
  obtain ⟨hroom,_⟩ := Low.guard_room h0.le h1 (by omega : 512 ≤ b)
  have hsize : Joint.exteriorSize p b ≤ b := by
    show 4 * Joint.guard p b ≤ b
    omega
  have hev : Even b := by
    rw [he]
    exact even_two.pow_of_ne_zero (by omega)
  have hbr : (2:ℝ) ≤ b := by exact_mod_cast hb2
  have hb1 : (0:ℝ) < (b:ℝ)-1 := by linarith
  have hinv : 1/((b:ℝ)-1) ≤ etaR s := by
    have h2 := two_div_base_le_etaR he (by omega : 9 ≤ s)
    have h3 : 1/((b:ℝ)-1) ≤ 2/(b:ℝ) := by
      rw [div_le_div_iff₀ hb1 (by linarith)]
      linarith
    linarith
  have hsmall : 1000000000000 * etaR s ≤ 1 := by
    have h2 := etaR_small hs120
    have h40 : (1:ℝ)/(2:ℝ)^40 ≤ 1/1000000000000 := by norm_num
    linarith
  have hmain : 0 ≤ mainTerm b := mainTerm_nonneg hb2
  have hall (t : Joint.Target b) :
      |Joint.observed b t - mainTerm b| ≤ 1000000000003 * etaR s * mainTerm b := by
    have hP : ∀ n ∈ A b, |Joint.localValue p b n t - Joint.model p b n t| ≤
        1/((b:ℝ)-1) * Joint.model p b n t := by
      intro n hn
      exact pointwise_at hfam hb2 hn (Joint.has_room h0.le h1 hfam hn) t
        (hT p rfl h0.le le_rfl b hfam (by omega) (1/((b:ℝ)-1))
          (le_of_eq (by rw [one_div, inv_mul_cancel₀ hb1.ne'])) n hn t)
    have hext := exterior_rate h0.le h1 hfam hs120 he hcut t
    have hv := value_at hb2 hsize (one_div_pos.mpr hb1).le hsmall t hP hext
    have hd := hD b hfam (by omega) t
    rw [Joint.discrepancy_eq p b t hb2 hev] at hd
    refine (observed_at hb2 t hd hv).trans (mul_le_mul_of_nonneg_right ?_ hmain)
    linarith
  refine ⟨etaR s, etaR_pos s, etaR_pow_nine he, ?_, ?_⟩
  · rw [← Joint.observed_ordinary hb2]
    exact hall none
  · intro q hq
    rw [← Joint.observed_swap q hq]
    exact hall _

end N4

#print axioms N4.token_scale
#print axioms N4.count_rate_of_products
