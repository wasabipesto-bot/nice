import R8SDefs
import R6Trap
import Tent

/-!
# Round 8, leg S4: Lemma F (i), (ii) of XII15 §6 (the cutoff `Λ`) (`R8SFcut`), builder B

No sketch states Lemma F; its statements here are ours (names in no sketch, listed under "exported" in
`F12S/r8-work/NOTES-B.md`), in the form T2 `test_extract` (leg S8) consumes:
* `cutL a₀ y = (1 − ‖y‖/a₀)₊` on ℝ/ℤ (`‖·‖ = WeylTop.distInt`); it equals round 6's `trap a₀ a₀`;
* `fejAvg T kc g = Σ_{|k|<T} (T − |k|)/T² · g(kc + k)` (the Fejér window of half-width `T`; weights sum to 1);
* (ii) `lemmaF_ii`: if `‖q β₀‖ > δ` for `1 ≤ q ≤ Q₁`, then for every `T ≥ 1`, `kc`, `f₀`:
  `a₀ − (π²/6) a₀ e₁² − (1/(3 a₀ Q₁²))(1 + (π²/4) e₁²) ≤ fejAvg T kc (k ↦ cutL a₀ (β₀ k + f₀))`, `e₁ = 1/(Tδ)`;
* (i) `lemmaF_i`: the Fourier series of `Λ(y)·e(λ ỹ)` (`ỹ = y − round y`) is `Σ_j a₀ sinc²(a₀(j − λ)) e(j y)`,
  with non-negative coefficients summing to 1.
Text: `PUSH24/XII15/PROOF.md` §6, Lemma F. Restriction: `a₀ < 1/2` (the text allows `a₀ ≤ 1/2`; T2 uses `a₀ = .026`).
-/

set_option linter.unusedVariables false
set_option linter.unusedTactic false

namespace F12S.R8.S

open Real Finset F12S F12S.R6 WeylTop

/-! ## Definitions (ours) -/

/-- the cutoff `Λ(y) = (1 − ‖y‖/a₀)₊` on ℝ/ℤ -/
noncomputable def cutL (a₀ y : ℝ) : ℝ := max 0 (1 - distInt y / a₀)

/-- the Fejér average of half-width `T` centred at `kc` -/
noncomputable def fejAvg (T : ℕ) (kc : ℤ) (g : ℤ → ℝ) : ℝ :=
  ∑ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), (((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2) * g (kc + k)

/-- the normalised Fejér kernel `|Σ_{i<T} e(iz)|²/T²` -/
noncomputable def fejK (T : ℕ) (z : ℝ) : ℝ := ‖∑ i ∈ range T, ee (z * i)‖ ^ 2 / (T : ℝ) ^ 2

/-! ## The cutoff is a trapezoid -/

theorem cutL_eq_trap {a₀ : ℝ} (ha : 0 < a₀) (y : ℝ) : cutL a₀ y = trap a₀ a₀ y := by
  unfold cutL trap distInt
  have hd : 0 ≤ |y - round y| := abs_nonneg _
  have e : ((a₀ + a₀) / 2 - |y - round y|) / a₀ = 1 - |y - round y| / a₀ := by field_simp; ring
  rw [e, min_eq_right (by have : 0 ≤ |y - round y| / a₀ := by positivity
                          linarith)]

/-! ## `distInt` facts -/

theorem distInt_neg (x : ℝ) : distInt (-x) = distInt x := by
  apply le_antisymm
  · have := distInt_le (-x) (-(round x)); unfold distInt at *
    calc |-x - round (-x)| ≤ |-x - ((-(round x) : ℤ) : ℝ)| := this
      _ = |x - round x| := by push_cast; rw [← abs_neg]; ring_nf
  · have := distInt_le x (-(round (-x))); unfold distInt at *
    calc |x - round x| ≤ |x - ((-(round (-x)) : ℤ) : ℝ)| := this
      _ = |-x - round (-x)| := by push_cast; rw [← abs_neg]; ring_nf

/-- the distance of a difference is at most the difference of the representatives -/
theorem distInt_sub_le (x y : ℝ) : distInt (x - y) ≤ |(x - round x) - (y - round y)| := by
  have := distInt_le (x - y) (round x - round y)
  calc distInt (x - y) ≤ |x - y - (((round x - round y) : ℤ) : ℝ)| := this
    _ = _ := by push_cast; ring_nf

/-! ## The Fejér kernel -/

theorem fejK_le_one (T : ℕ) (hT : 1 ≤ T) (z : ℝ) : fejK T z ≤ 1 := by
  unfold fejK
  have hT' : (0 : ℝ) < T := by exact_mod_cast hT
  rw [div_le_one (by positivity)]
  have h : ‖∑ i ∈ range T, ee (z * i)‖ ≤ T := by
    calc ‖∑ i ∈ range T, ee (z * i)‖ ≤ ∑ i ∈ range T, ‖ee (z * i)‖ := norm_sum_le _ _
      _ = T := by simp [norm_ee]
  exact pow_le_pow_left₀ (norm_nonneg _) h 2

theorem fejK_nonneg (T : ℕ) (z : ℝ) : 0 ≤ fejK T z := by unfold fejK; positivity

theorem ee_nat_mul (z : ℝ) (i : ℕ) : ee (z * i) = ee z ^ i := by
  unfold ee
  rw [← Complex.exp_nat_mul]
  congr 1; push_cast; ring

theorem fejK_le_dist (T : ℕ) (hT : 1 ≤ T) (z : ℝ) (hz : 0 < distInt z) :
    fejK T z ≤ 1 / (4 * (T : ℝ) ^ 2 * distInt z ^ 2) := by
  unfold fejK
  have hT' : (0 : ℝ) < T := by exact_mod_cast hT
  have h4 := four_distInt_le_norm_ee_sub_one z
  have hne : ee z ≠ 1 := by
    intro h; rw [h, sub_self, norm_zero] at h4; linarith
  have hgeom : ∑ i ∈ range T, ee (z * i) = (ee z ^ T - 1) / (ee z - 1) := by
    simp only [ee_nat_mul]; exact geom_sum_eq hne T
  have hnum : ‖ee z ^ T - 1‖ ≤ 2 := by
    calc ‖ee z ^ T - 1‖ ≤ ‖ee z ^ T‖ + ‖(1 : ℂ)‖ := norm_sub_le _ _
      _ = 2 := by rw [norm_pow, norm_ee]; norm_num
  have hS : ‖∑ i ∈ range T, ee (z * i)‖ ≤ 1 / (2 * distInt z) := by
    rw [hgeom, norm_div]
    have hden : 0 < ‖ee z - 1‖ := by linarith
    rw [div_le_div_iff₀ hden (by positivity)]
    nlinarith
  have hS2 : ‖∑ i ∈ range T, ee (z * i)‖ ^ 2 ≤ (1 / (2 * distInt z)) ^ 2 :=
    pow_le_pow_left₀ (norm_nonneg _) hS 2
  calc ‖∑ i ∈ range T, ee (z * i)‖ ^ 2 / (T : ℝ) ^ 2 ≤ (1 / (2 * distInt z)) ^ 2 / (T : ℝ) ^ 2 :=
        div_le_div_of_nonneg_right hS2 (by positivity)
    _ = 1 / (4 * (T : ℝ) ^ 2 * distInt z ^ 2) := by field_simp; ring

theorem ee_neg_eq_conj (y : ℝ) : ee (-y) = (starRingEnd ℂ) (ee y) := by
  have := ee_mul_conj 0 y
  rw [show ee 0 = 1 by simpa using ee_intCast 0, one_mul, zero_sub] at this
  exact this.symm

theorem fejK_neg (T : ℕ) (z : ℝ) : fejK T (-z) = fejK T z := by
  have hs : ∑ i ∈ range T, ee (-z * i) = (starRingEnd ℂ) (∑ i ∈ range T, ee (z * i)) := by
    rw [map_sum]; apply Finset.sum_congr rfl; intro i _
    rw [← ee_neg_eq_conj]; congr 1; ring
  have hn : ‖∑ i ∈ range T, ee (-z * i)‖ = ‖∑ i ∈ range T, ee (z * i)‖ := by rw [hs, Complex.norm_conj]
  unfold fejK
  rw [hn]

/-- the Fejér average of a character: `Σ_k w_k e(z k) = fejK T z` -/
theorem fej_char (T : ℕ) (hT : 1 ≤ T) (z : ℝ) :
    ∑ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2 : ℝ) : ℂ) * ee (z * k) =
      ((fejK T z : ℝ) : ℂ) := by
  have h := Lumen.Fejer.tent_identity T 0 (fun k => ee (z * k))
  unfold Lumen.Fejer.tent at h
  simp only [zero_add] at h
  rw [h]
  have hT' : (T : ℂ) ≠ 0 := by exact_mod_cast (show T ≠ 0 by omega)
  have e : ∑ i ∈ range T, ∑ j ∈ range T, ee (z * (((i : ℤ) - j : ℤ) : ℝ)) =
      (∑ i ∈ range T, ee (z * i)) * (starRingEnd ℂ) (∑ j ∈ range T, ee (z * j)) := by
    rw [map_sum, Finset.sum_mul_sum]
    apply Finset.sum_congr rfl; intro i _; apply Finset.sum_congr rfl; intro j _
    rw [ee_mul_conj]; congr 1; push_cast; ring
  rw [e, Complex.mul_conj, Complex.normSq_eq_norm_sq]
  unfold fejK
  push_cast
  ring

end F12S.R8.S
