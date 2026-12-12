import DigitSumCore.Generic
import DigitSumLow.Dyadic.Level
import DigitSumLow.Dyadic.Big
import DigitSumLow.Main

/-!
# The generic theorem with dyadic shells (BLUEPRINT-T §1.6, §3.3; stage S3, milestone D2)

`shells_dy` is `shells` with `level_mass_dy` and the field `hsmall` of `CoreHypD`; `compare_dy`,
`core_main_dy`, `core_B_dy`, `core_rel_dy` are `compare`, `core_main`, `core_B`, `core_rel` for a
`CoreHypD` (`G = ln b + 4`). `shell_point` and `avg_mul_left` are private in the core and copied
(statements here; `avg_mul_left` with its one-line proof).

`low_B_dy`, `low_C_gen_dy` (added at D2, not in the blueprint) are `low_B`, `low_C_gen` of
`DigitSumLow/Main` for any `CoreHypD` instance: the parameters enter only through the hypotheses
`H : CoreHypD …`, `hE : E_small + E_big ≤ 2b^(−(2A+1))` and four size facts (`1000 ≤ b`, `4 ≤ D`,
`64 ≤ w − 2D`, `a′ + 2d + κ₀ + 2 ≤ w`), so that `low_C_dy` is `low_C_gen_dy` applied to
`low_coreHypD`, `low_EaddD` and the arithmetic of `lowParamsD`.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

variable {b w D d a e c f a' κ₀ K₁ K₂ Lam T₀ M : ℕ} {Esmall : ℝ} {T : ℕ → ℕ}
  {P : ℤ[X]} {m₁ : ℤ}

/-- D4, one frequency (copy of the private `shell_point` of `DigitSumCore/Compare`) -/
private theorem shell_point (T : ℕ → ℕ) (hpos : ∀ j, 0 < T j) (z : ℝ) (hz : z < 1 / (T 0 : ℝ)) :
    ∀ J, 1 / (T J : ℝ) ≤ z →
      z ≤ ∑ j ∈ range J, (if 1 / (T (j + 1) : ℝ) ≤ z then 1 / (T j : ℝ) else 0) := by
  have hnn : ∀ J, 0 ≤ ∑ j ∈ range J, (if 1 / (T (j + 1) : ℝ) ≤ z then 1 / (T j : ℝ) else 0) :=
    fun J => Finset.sum_nonneg fun j _ => by split_ifs <;> positivity
  intro J
  induction J with
  | zero => intro h; linarith
  | succ J ih =>
    intro hJ
    rw [Finset.sum_range_succ]
    by_cases h : 1 / (T J : ℝ) ≤ z
    · have h1 := ih h
      have h2 : (0 : ℝ) ≤ 1 / (T J : ℝ) := by positivity
      simp only [hJ, ↓reduceIte]
      linarith
    · have h' := not_le.1 h
      simp only [hJ, ↓reduceIte]
      linarith [hnn J]

/-- copy of the private `avg_mul_left` of `DigitSumCore/Generic` -/
private theorem avg_mul_left (M : ℕ) (c : ℝ) (F : ℕ → ℝ) :
    avg M (fun t => c * F t) = c * avg M F := by
  unfold avg; rw [← Finset.mul_sum, mul_div_assoc]

/-- D4 with dyadic levels: the small frequencies -/
theorem shells_dy (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall)
    (PD : PolyData b w d a' κ₀ P m₁ M) (θ : ℝ) :
    ∑ h ∈ (range (b ^ w)).filter (fun h => ‖Zc b w P m₁ M h‖ < 1 / (T₀ : ℝ)),
        ‖Delta b w D θ h‖ * ‖Zc b w P m₁ M h‖
      ≤ Esmall := by
  classical
  have hTpos : ∀ j, 0 < T j := fun j =>
    lt_of_lt_of_le (by rw [H.hT]; exact H.hT0) (H.hTmono.monotone (Nat.zero_le j))
  have hTge : ∀ j, j ≤ T j := fun j => H.hTmono.id_le j
  set S := (range (b ^ w)).filter (fun h => ‖Zc b w P m₁ M h‖ < 1 / (T₀ : ℝ)) with hS
  set J := S.sup (fun h => ⌈1 / ‖Zc b w P m₁ M h‖⌉₊) with hJ
  have hpt : ∀ h ∈ S, ‖Zc b w P m₁ M h‖ ≤ ∑ j ∈ range J,
      (if 1 / (T (j + 1) : ℝ) ≤ ‖Zc b w P m₁ M h‖ then 1 / (T j : ℝ) else 0) := by
    intro h hh
    by_cases h0 : ‖Zc b w P m₁ M h‖ = 0
    · rw [h0]; exact Finset.sum_nonneg fun j _ => by split_ifs <;> positivity
    · have hzpos : 0 < ‖Zc b w P m₁ M h‖ := lt_of_le_of_ne (norm_nonneg _) (Ne.symm h0)
      have hJh : ⌈1 / ‖Zc b w P m₁ M h‖⌉₊ ≤ J :=
        Finset.le_sup (f := fun h => ⌈1 / ‖Zc b w P m₁ M h‖⌉₊) hh
      have h1 : 1 / (T J : ℝ) ≤ ‖Zc b w P m₁ M h‖ := by
        have h2 : 1 / ‖Zc b w P m₁ M h‖ ≤ (T J : ℝ) :=
          (Nat.le_ceil _).trans (by exact_mod_cast hJh.trans (hTge J))
        have hT : (0 : ℝ) < T J := by exact_mod_cast hTpos J
        rw [div_le_iff₀ hT]; rw [div_le_iff₀ hzpos] at h2; linarith
      have hz : ‖Zc b w P m₁ M h‖ < 1 / (T 0 : ℝ) := by
        rw [H.hT]; exact (Finset.mem_filter.1 hh).2
      exact shell_point T hTpos _ hz J h1
  calc ∑ h ∈ S, ‖Delta b w D θ h‖ * ‖Zc b w P m₁ M h‖
      ≤ ∑ h ∈ S, ‖Delta b w D θ h‖ * ∑ j ∈ range J,
          (if 1 / (T (j + 1) : ℝ) ≤ ‖Zc b w P m₁ M h‖ then 1 / (T j : ℝ) else 0) :=
        Finset.sum_le_sum fun h hh => mul_le_mul_of_nonneg_left (hpt h hh) (norm_nonneg _)
    _ = ∑ j ∈ range J, ∑ h ∈ S, ‖Delta b w D θ h‖ *
          (if 1 / (T (j + 1) : ℝ) ≤ ‖Zc b w P m₁ M h‖ then 1 / (T j : ℝ) else 0) := by
        simp_rw [Finset.mul_sum]; rw [Finset.sum_comm]
    _ ≤ ∑ j ∈ range J,
          massD b a e c f a' κ₀ (T (j + 1)) / (T j : ℝ) := by
        refine Finset.sum_le_sum fun j _ => ?_
        have hsub : S.filter (fun h => 1 / (T (j + 1) : ℝ) ≤ ‖Zc b w P m₁ M h‖)
            ⊆ (range (b ^ w)).filter (fun h => 1 / (T (j + 1) : ℝ) ≤ ‖Zc b w P m₁ M h‖) := by
          intro h hh; simp only [hS, Finset.mem_filter] at hh ⊢; exact ⟨hh.1.1, hh.2⟩
        have hlm := level_mass_dy hA hd H.hb H.hw PD θ (T (j + 1)) (hTpos (j + 1))
        have hTj : (0 : ℝ) ≤ 1 / (T j : ℝ) := by positivity
        calc ∑ h ∈ S, ‖Delta b w D θ h‖ *
              (if 1 / (T (j + 1) : ℝ) ≤ ‖Zc b w P m₁ M h‖ then 1 / (T j : ℝ) else 0)
            = ∑ h ∈ S.filter (fun h => 1 / (T (j + 1) : ℝ) ≤ ‖Zc b w P m₁ M h‖),
                ‖Delta b w D θ h‖ * (1 / (T j : ℝ)) := by
              rw [Finset.sum_filter (s := S) (fun h => 1 / (T (j + 1) : ℝ) ≤ ‖Zc b w P m₁ M h‖)]
              refine Finset.sum_congr rfl fun h _ => ?_
              split_ifs <;> simp
          _ = (∑ h ∈ S.filter (fun h => 1 / (T (j + 1) : ℝ) ≤ ‖Zc b w P m₁ M h‖),
                ‖Delta b w D θ h‖) * (1 / (T j : ℝ)) := by rw [Finset.sum_mul]
          _ ≤ (∑ h ∈ (range (b ^ w)).filter
                (fun h => 1 / (T (j + 1) : ℝ) ≤ ‖Zc b w P m₁ M h‖), ‖Delta b w D θ h‖)
                * (1 / (T j : ℝ)) :=
              mul_le_mul_of_nonneg_right (Finset.sum_le_sum_of_subset_of_nonneg hsub
                fun _ _ _ => norm_nonneg _) hTj
          _ ≤ massD b a e c f a' κ₀ (T (j + 1))
                * (1 / (T j : ℝ)) := mul_le_mul_of_nonneg_right hlm hTj
          _ = _ := by ring
    _ ≤ Esmall := H.hsmall J

theorem compare_dy {b w D d a e c f a' κ₀ K₁ K₂ Lam T₀ M : ℕ} {Esmall : ℝ} {T : ℕ → ℕ}
    {P : ℤ[X]} {m₁ : ℤ} (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall)
    (PD : PolyData b w d a' κ₀ P m₁ M) (θ : ℝ) :
    ‖chi b w P m₁ M θ - ∑ J ∈ range (b - 1), chiJ b w D P m₁ M θ J‖
      ≤ Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ (Real.log b + 4) := by
  rw [chi_sub_dy H PD θ]
  calc ‖∑ h ∈ range (b ^ w), Delta b w D θ h * Zc b w P m₁ M h‖
      ≤ ∑ h ∈ range (b ^ w), ‖Delta b w D θ h‖ * ‖Zc b w P m₁ M h‖ := by
        refine (norm_sum_le _ _).trans (le_of_eq ?_); simp
    _ = ∑ h ∈ (range (b ^ w)).filter (fun h => ‖Zc b w P m₁ M h‖ < 1 / (T₀ : ℝ)),
          ‖Delta b w D θ h‖ * ‖Zc b w P m₁ M h‖
        + ∑ h ∈ (range (b ^ w)).filter (fun h => 1 / (T₀ : ℝ) ≤ ‖Zc b w P m₁ M h‖),
          ‖Delta b w D θ h‖ * ‖Zc b w P m₁ M h‖ := by
        rw [← Finset.sum_filter_add_sum_filter_not _ (fun h => ‖Zc b w P m₁ M h‖ < 1 / (T₀ : ℝ))]
        simp only [not_lt]
    _ ≤ Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ (Real.log b + 4) :=
        add_le_add (shells_dy hA hd H PD θ) (big_sum_dy hA hd H PD θ)

theorem core_main_dy (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall) (PD : PolyData b w d a' κ₀ P m₁ M)
    (s : ℤ) :
    |prob M (fun t => (sP b w P m₁ t : ℤ) = s)
      - ((b : ℝ) - 1) * avg M (fun t => if P.eval (m₁ + t) ≡ s [ZMOD ((b : ℤ) - 1)]
          then U b (w - 2 * D) (s - sEdge b w D P m₁ t) else 0)|
      ≤ Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ (Real.log b + 4) := by
  have hb3 : 3 ≤ b := by have := H.hb; omega
  exact inversion H.hw hb3 PD.range _ (fun θ => compare_dy hA hd H PD θ) s

theorem core_B_dy (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall) (PD : PolyData b w d a' κ₀ P m₁ M)
    (s : ℤ) (Lo Hi : ℝ) (hLo : 0 < Lo)
    (hflat : ∀ v : ℤ, 0 ≤ v → v ≤ 2 * D * ((b : ℤ) - 1) →
      Lo ≤ U b (w - 2 * D) (s - v) ∧ U b (w - 2 * D) (s - v) ≤ Hi) :
    |prob M (fun t => (sP b w P m₁ t : ℤ) = s) - ((b : ℝ) - 1) * nu b P m₁ M s * U b w s|
      ≤ (Hi - Lo) / Lo * (((b : ℝ) - 1) * nu b P m₁ M s * U b w s)
        + (Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ (Real.log b + 4)) := by
  have hb2 : 2 ≤ b := by have := H.hb; omega
  have hb0 : 0 < b := by omega
  have hmain := core_main_dy hA hd H PD s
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
  set E := Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ (Real.log b + 4)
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

theorem core_rel_dy {b w D d a e c f a' κ₀ K₁ K₂ Lam T₀ M : ℕ} {Esmall : ℝ} {T : ℕ → ℕ}
    {P : ℤ[X]} {m₁ : ℤ} (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall) (PD : PolyData b w d a' κ₀ P m₁ M)
    (s : ℤ) (Lo Hi : ℝ) (hLo : 0 < Lo)
    (hflat : ∀ v : ℤ, 0 ≤ v → v ≤ 2 * D * ((b : ℤ) - 1) →
      Lo ≤ U b (w - 2 * D) (s - v) ∧ U b (w - 2 * D) (s - v) ≤ Hi)
    (mlow Eadd : ℝ) (hm : 0 < mlow)
    (hmain : mlow ≤ ((b : ℝ) - 1) * nu b P m₁ M s * U b w s)
    (hE : Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ (Real.log b + 4) ≤ Eadd) :
    ∃ ϑ : ℝ, |ϑ| ≤ (Hi - Lo) / Lo + Eadd / mlow ∧
      prob M (fun t => (sP b w P m₁ t : ℤ) = s)
        = ((b : ℝ) - 1) * nu b P m₁ M s * U b w s * (1 + ϑ) := by
  have hB := core_B_dy hA hd H PD s Lo Hi hLo hflat
  have hb1 : (1 : ℝ) ≤ b := by exact_mod_cast (by have := H.hb; omega : 1 ≤ b)
  set X := ((b : ℝ) - 1) * nu b P m₁ M s * U b w s with hX
  set p := prob M (fun t => (sP b w P m₁ t : ℤ) = s)
  have hXpos : 0 < X := lt_of_lt_of_le hm hmain
  have hEs : 0 ≤ Esmall := by simpa using H.hsmall 0
  have hG0 : 0 ≤ Real.log b + 4 := by
    have : 0 ≤ Real.log b := Real.log_nonneg hb1
    linarith
  have hEb : 0 ≤ Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ (Real.log b + 4) := by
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

/-! ## Theorem T for any `CoreHypD` (added at D2; the stage-3 analogue of `low_B`, `low_C_gen`) -/

/-- **Theorem T on an interval** for any `CoreHypD` instance (the proof of `low_B` with
`low_coreHyp`, `low_Eadd` and the parameter arithmetic replaced by hypotheses). -/
theorem low_B_dy {d a e c f b a' κ₀ w M A D K₁ K₂ Lam T₀ : ℕ} {T : ℕ → ℕ} {Esmall : ℝ}
    {P : ℤ[X]} {m₁ : ℤ}
    (hA : InvTop d a e c f) (hd : 1 ≤ d) (hb : 1000 ≤ b) (hD4 : 4 ≤ D) (hN64 : 64 ≤ w - 2 * D)
    (hwd : a' + 2 * d + κ₀ + 2 ≤ w)
    (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall)
    (hE : Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ (Real.log b + 4) ≤ 2 / (b : ℝ) ^ (2 * A + 1))
    (PD : PolyData b w d a' κ₀ P m₁ M) (hwA : w ≤ b ^ A)
    (s : ℤ) (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * D / Real.sqrt w ≤ 1 / 1000) :
    (RP b P s = 0 → prob M (fun t => (sP b w P m₁ t : ℤ) = s) = 0 ∧ nu b P m₁ M s = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ 25 * ((C + 1) * D / Real.sqrt w) + 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ∧
        prob M (fun t => (sP b w P m₁ t : ℤ) = s)
          = ((b : ℝ) - 1) * nu b P m₁ M s * U b w s * (1 + ϑ)) := by
  have hb64 : 64 ≤ b := by omega
  have hb2' : 2 ≤ b := by omega
  have h2D : 2 * D ≤ w := H.hw
  have hD1 : 1 ≤ D := by omega
  refine ⟨fun h0 => ⟨(RP_zero hb2' PD.range h0).2, (RP_zero hb2' PD.range h0).1⟩, fun hR => ?_⟩
  obtain ⟨hpos, hεB⟩ := epsB_le_gen hb hD4 h2D hN64 s C hC0 hC hs hlam
  have hml := main_lower_gen hb PD hD1 hwd s C hC0 hC hs hlam hR
  have hep := edge_pair hb64 h2D (by omega) s hpos
  dsimp only at hep
  obtain ⟨hLo, hflat, hratio⟩ := hep
  have hB0 : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  have hw0 : 0 < w := by omega
  have hW0 : (0 : ℝ) < w := by exact_mod_cast hw0
  have hmpos : 0 < 1.36 * (b : ℝ)⁻¹ * (w : ℝ) ^ (-1.1535 : ℝ) :=
    mul_pos (mul_pos (by norm_num) (inv_pos.mpr hB0)) (Real.rpow_pos_of_pos hW0 _)
  obtain ⟨ϑ, hϑ, hprob⟩ := core_rel_dy hA hd H PD s _ _ hLo hflat
    _ (2 / (b : ℝ) ^ (2 * A + 1)) hmpos hml hE
  refine ⟨ϑ, ?_, hprob⟩
  rw [hratio] at hϑ
  have hE' := eadd_low hB0 hW0 hwA hC0 hlam hD1
  linarith

/-- **Theorem T** for `0 ≤ n < m` (or `1 ≤ n ≤ m`), for any `CoreHypD` instance (the proof of
`low_C_gen` with `low_B_dy` for `low_B`). -/
theorem low_C_gen_dy (d a e c f : ℕ) (hA : InvTop d a e c f) (hd : 2 ≤ d) (b : ℕ)
    (hb : 1000 ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a')
    (m : ℕ) (hm : (d * height P) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (A : ℕ) (hAdef : A = max 1 (Nat.clog b w))
    (D K₁ K₂ Lam T₀ : ℕ) (T : ℕ → ℕ) (Esmall : ℝ) (hD4 : 4 ≤ D) (hN64 : 64 ≤ w - 2 * D)
    (hwd : a' + 2 * d + 3 ≤ w)
    (H : CoreHypD b w D a e c f a' 1 K₁ K₂ Lam T₀ T Esmall)
    (hE : Esmall + Ebig b w D a e c f a' 1 K₁ K₂ T₀ (Real.log b + 4) ≤ 2 / (b : ℝ) ^ (2 * A + 1))
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * D / Real.sqrt w ≤ 1 / 1000) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ 25 * (C + 1) * D / Real.sqrt w + 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) := by
  intro count
  have hb2' : 2 ≤ b := by omega
  obtain ⟨hH1, hH⟩ := height_spec P
  have hH' : ∀ i < d, |P.coeff i| ≤ (height P : ℤ) := fun i hi => hH i (by rw [hdeg]; exact hi)
  have PD := polyData_C hd hb2' hdeg hlead hpos ha' hH1 hH' hm hm₁ hw
  have hm1 : 1 ≤ m := le_trans (Nat.one_le_pow _ _ (Nat.mul_pos (by omega) hH1)) hm
  have hcount : (count : ℝ) = m * prob m (fun t => (sP b w P m₁ t : ℤ) = s) := count_eq hb2' PD s
  have hnb := nu_bracket hb2' hm1 P (m₁ : ℤ) s
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb2'
  have hmR : (1 : ℝ) ≤ m := by exact_mod_cast hm1
  refine ⟨?_, ?_, ?_⟩
  -- the bracket for `(b − 1)ν`
  · by_cases h0 : RP b P s = 0
    · rw [h0, Nat.cast_zero, zero_mul, sub_zero] at hnb
      refine ⟨0, ?_, ?_⟩
      · rw [abs_zero]; exact div_nonneg (by linarith) (by linarith)
      · rw [h0, Nat.cast_zero, zero_mul]; exact abs_nonpos_iff.mp hnb
    · have hRP : (0 : ℝ) < RP b P s := by exact_mod_cast Nat.pos_of_ne_zero h0
      refine ⟨(((b : ℝ) - 1) * nu b P m₁ m s - RP b P s) / RP b P s, ?_, ?_⟩
      · rw [abs_div, abs_of_pos hRP, div_le_iff₀ hRP]; linarith
      · field_simp; ring
  -- the zero case
  · intro h0
    have := (RP_zero hb2' PD.range h0).2
    rw [this, mul_zero] at hcount
    exact_mod_cast hcount
  -- the main case: `low_B_dy` with `κ₀ = 1`, `M = m`
  · intro h0
    have hwA : w ≤ b ^ A := by
      rw [hAdef]
      exact (Nat.le_pow_clog (by omega) w).trans (Nat.pow_le_pow_right (by omega) (le_max_right _ _))
    obtain ⟨-, hmain⟩ := low_B_dy hA (by omega) hb hD4 hN64 (by omega) H hE PD hwA s C hC0 hC hs hlam
    obtain ⟨ϑ, hϑ, hprob⟩ := hmain h0
    refine ⟨ϑ, ?_, ?_⟩
    · have e : 25 * ((C + 1) * (D : ℝ) / Real.sqrt w) = 25 * (C + 1) * D / Real.sqrt w := by ring
      rw [e] at hϑ
      exact hϑ
    · rw [hcount, hprob]; ring

end DigitSum
