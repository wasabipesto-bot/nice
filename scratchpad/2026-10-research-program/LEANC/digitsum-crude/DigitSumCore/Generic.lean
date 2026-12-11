import DigitSumCore.Compare
import DigitSumCore.Residue
import DigitSumCore.Uniform

/-!
# The generic Theorem B (BLUEPRINT §3.13)

`core_main` = `compare` + `inversion`; `core_B` with a flatness pair `(Lo, Hi)`; `core_rel`, the
relative form.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

variable {b w D d a e c f a' κ₀ K₁ K₂ Lam T₀ M : ℕ} {G Esmall : ℝ} {T : ℕ → ℕ}
  {P : ℤ[X]} {m₁ : ℤ}

/-- `avg` is linear in a constant factor -/
private theorem avg_mul_left (M : ℕ) (c : ℝ) (F : ℕ → ℝ) :
    avg M (fun t => c * F t) = c * avg M F := by
  unfold avg; rw [← Finset.mul_sum, mul_div_assoc]

/-- **Generic comparison and inversion** (Prop. 7.5 with Lemma 7.3). -/
theorem core_main (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHyp b w D a e c f a' κ₀ K₁ K₂ Lam T₀ G T Esmall) (PD : PolyData b w d a' κ₀ P m₁ M)
    (s : ℤ) :
    |prob M (fun t => (sP b w P m₁ t : ℤ) = s)
      - ((b : ℝ) - 1) * avg M (fun t => if P.eval (m₁ + t) ≡ s [ZMOD ((b : ℤ) - 1)]
          then U b (w - 2 * D) (s - sEdge b w D P m₁ t) else 0)|
      ≤ Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ G := by
  have hb3 : 3 ≤ b := by have := H.hb; omega
  exact inversion H.hw hb3 PD.range _ (fun θ => compare hA hd H PD θ) s

/-- **Generic Theorem B (i)**: flatness of `U_N` on `[s − 2D(b−1), s]` gives the main term. -/
theorem core_B (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHyp b w D a e c f a' κ₀ K₁ K₂ Lam T₀ G T Esmall) (PD : PolyData b w d a' κ₀ P m₁ M)
    (s : ℤ) (Lo Hi : ℝ) (hLo : 0 < Lo)
    (hflat : ∀ v : ℤ, 0 ≤ v → v ≤ 2 * D * ((b : ℤ) - 1) →
      Lo ≤ U b (w - 2 * D) (s - v) ∧ U b (w - 2 * D) (s - v) ≤ Hi) :
    |prob M (fun t => (sP b w P m₁ t : ℤ) = s) - ((b : ℝ) - 1) * nu b P m₁ M s * U b w s|
      ≤ (Hi - Lo) / Lo * (((b : ℝ) - 1) * nu b P m₁ M s * U b w s)
        + (Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ G) := by
  have hb2 : 2 ≤ b := by have := H.hb; omega
  have hb0 : 0 < b := by omega
  have hmain := core_main hA hd H PD s
  have hbz : (0 : ℤ) ≤ (b : ℤ) - 1 := by omega
  have hb1 : (0 : ℝ) ≤ (b : ℝ) - 1 := by
    have : (1 : ℝ) ≤ b := by exact_mod_cast (by omega : 1 ≤ b)
    linarith
  have hLoHi : Lo ≤ Hi := by
    have := hflat 0 le_rfl (mul_nonneg (by positivity) hbz)
    linarith [this.1, this.2]
  -- `U_w(s)` lies in `[Lo, Hi]`
  have hconv : U b w s = ∑ v ∈ Icc (0 : ℤ) ((2 * D : ℕ) * ((b : ℤ) - 1)),
      U b (2 * D) v * U b (w - 2 * D) (s - v) := by
    have := U_conv hb0 (2 * D) (w - 2 * D) s
    rwa [Nat.add_sub_cancel' H.hw] at this
  have hsum := sum_U hb0 (2 * D)
  have hv : ∀ v ∈ Icc (0 : ℤ) ((2 * D : ℕ) * ((b : ℤ) - 1)),
      Lo ≤ U b (w - 2 * D) (s - v) ∧ U b (w - 2 * D) (s - v) ≤ Hi := by
    intro v hv
    rw [Finset.mem_Icc] at hv
    push_cast at hv
    exact hflat v hv.1 hv.2
  have hUw : Lo ≤ U b w s ∧ U b w s ≤ Hi := by
    rw [hconv]
    constructor
    · calc Lo = ∑ v ∈ Icc (0 : ℤ) ((2 * D : ℕ) * ((b : ℤ) - 1)), U b (2 * D) v * Lo := by
            rw [← Finset.sum_mul, hsum, one_mul]
        _ ≤ _ := Finset.sum_le_sum fun v hv' =>
            mul_le_mul_of_nonneg_left (hv v hv').1 (U_nonneg _ _ _)
    · calc _ ≤ ∑ v ∈ Icc (0 : ℤ) ((2 * D : ℕ) * ((b : ℤ) - 1)), U b (2 * D) v * Hi :=
            Finset.sum_le_sum fun v hv' =>
              mul_le_mul_of_nonneg_left (hv v hv').2 (U_nonneg _ _ _)
        _ = Hi := by rw [← Finset.sum_mul, hsum, one_mul]
  -- each model term lies in `[Lo, Hi]`
  have hF : ∀ t < M,
      Lo * (if P.eval (m₁ + t) ≡ s [ZMOD ((b : ℤ) - 1)] then (1 : ℝ) else 0)
        ≤ (if P.eval (m₁ + t) ≡ s [ZMOD ((b : ℤ) - 1)]
            then U b (w - 2 * D) (s - sEdge b w D P m₁ t) else 0) ∧
      (if P.eval (m₁ + t) ≡ s [ZMOD ((b : ℤ) - 1)]
            then U b (w - 2 * D) (s - sEdge b w D P m₁ t) else 0)
        ≤ Hi * (if P.eval (m₁ + t) ≡ s [ZMOD ((b : ℤ) - 1)] then (1 : ℝ) else 0) := by
    intro t _
    have hse := sEdge_le w D P m₁ t hb0
    have h1 : (0 : ℤ) ≤ (sEdge b w D P m₁ t : ℤ) := by positivity
    have h2 : (sEdge b w D P m₁ t : ℤ) ≤ 2 * D * ((b : ℤ) - 1) := by
      have : ((2 * D * (b - 1) : ℕ) : ℤ) = 2 * D * ((b : ℤ) - 1) := by
        push_cast [Nat.cast_sub (by omega : 1 ≤ b)]; ring
      rw [← this]; exact_mod_cast hse
    have := hflat _ h1 h2
    split_ifs <;> simp [this.1, this.2]
  have hν : nu b P m₁ M s = avg M (fun t =>
      if P.eval (m₁ + t) ≡ s [ZMOD ((b : ℤ) - 1)] then (1 : ℝ) else 0) := prob_eq_avg _ _
  have hν0 : 0 ≤ nu b P m₁ M s := prob_nonneg _ _
  have hA1 := avg_mono (fun t ht => (hF t ht).1)
  have hA2 := avg_mono (fun t ht => (hF t ht).2)
  rw [avg_mul_left, ← hν] at hA1 hA2
  set A := avg M (fun t => if P.eval (m₁ + t) ≡ s [ZMOD ((b : ℤ) - 1)]
      then U b (w - 2 * D) (s - sEdge b w D P m₁ t) else 0) with hAdef
  set ν := nu b P m₁ M s
  set Uw := U b w s
  set E := Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ G
  set k := (Hi - Lo) / Lo
  have hk : Hi - Lo ≤ k * Uw := by
    have : k * Uw - (Hi - Lo) = (Hi - Lo) / Lo * (Uw - Lo) := by
      simp only [k]; field_simp
    have : 0 ≤ (Hi - Lo) / Lo * (Uw - Lo) :=
      mul_nonneg (div_nonneg (by linarith) hLo.le) (by linarith [hUw.1])
    linarith
  have h5 : (Hi - Lo) * ν ≤ k * Uw * ν := mul_le_mul_of_nonneg_right hk hν0
  have hνU1 : ν * Lo ≤ ν * Uw := mul_le_mul_of_nonneg_left hUw.1 hν0
  have hνU2 : ν * Uw ≤ ν * Hi := mul_le_mul_of_nonneg_left hUw.2 hν0
  have h3 : ((b : ℝ) - 1) * (A - ν * Uw) ≤ ((b : ℝ) - 1) * (k * Uw * ν) :=
    mul_le_mul_of_nonneg_left (by nlinarith) hb1
  have h4 : ((b : ℝ) - 1) * (-(k * Uw * ν)) ≤ ((b : ℝ) - 1) * (A - ν * Uw) :=
    mul_le_mul_of_nonneg_left (by nlinarith) hb1
  rw [abs_le] at hmain ⊢
  constructor <;> nlinarith [hmain.1, hmain.2]

/-- **Generic Theorem B**, relative form. -/
theorem core_rel (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHyp b w D a e c f a' κ₀ K₁ K₂ Lam T₀ G T Esmall) (PD : PolyData b w d a' κ₀ P m₁ M)
    (s : ℤ) (Lo Hi : ℝ) (hLo : 0 < Lo)
    (hflat : ∀ v : ℤ, 0 ≤ v → v ≤ 2 * D * ((b : ℤ) - 1) →
      Lo ≤ U b (w - 2 * D) (s - v) ∧ U b (w - 2 * D) (s - v) ≤ Hi)
    (mlow Eadd : ℝ) (hm : 0 < mlow)
    (hmain : mlow ≤ ((b : ℝ) - 1) * nu b P m₁ M s * U b w s)
    (hE : Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ G ≤ Eadd) :
    ∃ ϑ : ℝ, |ϑ| ≤ (Hi - Lo) / Lo + Eadd / mlow ∧
      prob M (fun t => (sP b w P m₁ t : ℤ) = s) = ((b : ℝ) - 1) * nu b P m₁ M s * U b w s * (1 + ϑ) := by
  have hB := core_B hA hd H PD s Lo Hi hLo hflat
  have hb1 : (1 : ℝ) ≤ b := by exact_mod_cast (by have := H.hb; omega : 1 ≤ b)
  set X := ((b : ℝ) - 1) * nu b P m₁ M s * U b w s with hX
  set p := prob M (fun t => (sP b w P m₁ t : ℤ) = s)
  have hXpos : 0 < X := lt_of_lt_of_le hm hmain
  have hEs : 0 ≤ Esmall := by simpa using H.hsmall 0
  have hG0 : 0 ≤ G := by
    have := H.hG
    have : 0 ≤ Real.log b := Real.log_nonneg hb1
    linarith
  have hEb : 0 ≤ Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ G := by
    unfold Ebig
    exact mul_nonneg (mul_nonneg zero_le_two (pow_nonneg hG0 _)) (by positivity)
  have hEa : 0 ≤ Eadd := by linarith
  refine ⟨(p - X) / X, ?_, ?_⟩
  · rw [abs_div, abs_of_pos hXpos, div_le_iff₀ hXpos]
    have h1 : Eadd ≤ Eadd / mlow * X := by
      rw [div_mul_eq_mul_div, le_div_iff₀ hm]
      exact mul_le_mul_of_nonneg_left hmain hEa
    have h2 : ((Hi - Lo) / Lo + Eadd / mlow) * X = (Hi - Lo) / Lo * X + Eadd / mlow * X := by ring
    rw [h2]
    linarith
  · field_simp
    ring

end DigitSum
