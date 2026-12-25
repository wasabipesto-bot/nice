import R9Defs
import R8SFcut

/-!
# Round 9, leg L7: C5 `tent_shift` (two-lifts §3 "Summation", `H` against `H₁`) (`R9C5Tent`), builder M

Statement exactly as in `sketch/round9/R9Layer.lean` (namespace `F12S.R9`). Proof as the text: the tent transform
is the cosine integral `Hs a ξ = ∫₀^a 2(1 − v/a) cos(2πξv) dv` (round 8's `S.tent_cos_integral`), hence
* `|Hs a ξ − Hs a η| ≤ (2πa²/3)|ξ − η|` (`l7_lip`; `2π aTL²/3 < .53`),
* `|Hs a ξ − Hs (1/2) ξ| ≤ 1/2 − a` for `0 < a ≤ 1/2` (`l7_adiff`; the area between the two tents),
* `0 ≤ Hs a ξ ≤ a` (`l7_Hs_nonneg`, `l7_Hs_le`), and `LayerI.H1 = Hs (1/2)` (`l7_H1`).
Helpers carry the prefix `l7_`.
-/

namespace F12S.R9

open Real Finset F12S F12S.R8

/-! ## The tent transform as a cosine integral -/

theorem l7_Hs_int {a : ℝ} (ha : 0 < a) (ξ : ℝ) :
    Hs a ξ = ∫ v in (0 : ℝ)..a, 2 * (1 - v / a) * Real.cos (2 * π * ξ * v) := by
  rw [F12S.R8.S.tent_cos_integral ha, Hs]
  congr 1
  unfold sincR F12S.R8.S.sinc2
  split_ifs <;> ring

theorem l7_Hs_nonneg {a : ℝ} (ha : 0 ≤ a) (ξ : ℝ) : 0 ≤ Hs a ξ := by
  unfold Hs; exact mul_nonneg ha (sq_nonneg _)

theorem l7_H1 (t : ℝ) : LayerI.H1 t = Hs (1 / 2) t := by
  unfold LayerI.H1 Hs sincR
  by_cases ht : t = 0
  · simp [ht]
  · have h2 : (1 / 2 : ℝ) * t ≠ 0 := mul_ne_zero (by norm_num) ht
    rw [if_neg ht, if_neg h2, show π * (1 / 2 * t) = π * t / 2 by ring]
    have hπ : π ≠ 0 := pi_ne_zero
    field_simp

/-- `|∫ f| ≤ ∫ g` from a pointwise bound on `[lo, hi]` (continuous integrands) -/
theorem l7_int_le {f g : ℝ → ℝ} {lo hi : ℝ} (hle : lo ≤ hi) (hf : Continuous f) (hg : Continuous g)
    (h : ∀ v ∈ Set.Icc lo hi, |f v| ≤ g v) :
    |∫ v in lo..hi, f v| ≤ ∫ v in lo..hi, g v := by
  refine (intervalIntegral.abs_integral_le_integral_abs hle).trans ?_
  exact intervalIntegral.integral_mono_on hle (hf.abs.intervalIntegrable _ _) (hg.intervalIntegrable _ _) h

theorem l7_cos_sub (x y : ℝ) : |Real.cos x - Real.cos y| ≤ |x - y| := by
  rw [Real.cos_sub_cos, abs_mul, abs_mul, abs_neg]
  have h1 : |Real.sin ((x + y) / 2)| ≤ 1 := abs_sin_le_one _
  have h2 : |Real.sin ((x - y) / 2)| ≤ |(x - y) / 2| := Real.abs_sin_le_abs
  rw [abs_div, abs_two] at h2
  have h3 : 0 ≤ |Real.sin ((x - y) / 2)| := abs_nonneg _
  have h4 : 0 ≤ |Real.sin ((x + y) / 2)| := abs_nonneg _
  rw [abs_two]
  nlinarith [mul_le_mul h1 h2 h3 zero_le_one]

/-! ## Three polynomial integrals -/

theorem l7_poly_lip {a : ℝ} (ha : 0 < a) (c : ℝ) :
    ∫ v in (0 : ℝ)..a, 2 * (1 - v / a) * (2 * π * v * c) = 2 * π * a ^ 2 / 3 * c := by
  have ha' : a ≠ 0 := ha.ne'
  have hd : ∀ v ∈ Set.uIcc (0 : ℝ) a, HasDerivAt
      (fun v : ℝ => 2 * π * c * (v ^ 2 - 2 * v ^ 3 / (3 * a))) (2 * (1 - v / a) * (2 * π * v * c)) v := by
    intro v _
    have h := ((hasDerivAt_pow 2 v).sub (((hasDerivAt_pow 3 v).const_mul 2).div_const (3 * a))).const_mul
      (2 * π * c)
    refine h.congr_deriv ?_
    norm_num
    field_simp
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd (by apply Continuous.intervalIntegrable; fun_prop)]
  field_simp
  ring

theorem l7_poly_tent {a : ℝ} (ha : 0 < a) :
    ∫ v in (0 : ℝ)..a, 2 * (1 - v / a) = a := by
  have ha' : a ≠ 0 := ha.ne'
  have hd : ∀ v ∈ Set.uIcc (0 : ℝ) a, HasDerivAt (fun v : ℝ => 2 * v - v ^ 2 / a) (2 * (1 - v / a)) v := by
    intro v _
    have h := ((hasDerivAt_id' v).const_mul 2).sub ((hasDerivAt_pow 2 v).div_const a)
    refine h.congr_deriv ?_
    norm_num
    field_simp
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd (by apply Continuous.intervalIntegrable; fun_prop)]
  field_simp
  ring

theorem l7_poly_in {a : ℝ} (ha : 0 < a) :
    ∫ v in (0 : ℝ)..a, 2 * (v / a - 2 * v) = a - 2 * a ^ 2 := by
  have ha' : a ≠ 0 := ha.ne'
  have hd : ∀ v ∈ Set.uIcc (0 : ℝ) a, HasDerivAt (fun v : ℝ => v ^ 2 / a - 2 * v ^ 2) (2 * (v / a - 2 * v)) v := by
    intro v _
    have h := ((hasDerivAt_pow 2 v).div_const a).sub ((hasDerivAt_pow 2 v).const_mul 2)
    refine h.congr_deriv ?_
    norm_num
    field_simp
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd (by apply Continuous.intervalIntegrable; fun_prop)]
  field_simp
  ring

theorem l7_poly_out (a : ℝ) :
    ∫ v in a..(1 / 2 : ℝ), 2 * (1 - 2 * v) = 1 / 2 - 2 * a + 2 * a ^ 2 := by
  have hd : ∀ v ∈ Set.uIcc a (1 / 2 : ℝ), HasDerivAt (fun v : ℝ => 2 * v - 2 * v ^ 2) (2 * (1 - 2 * v)) v := by
    intro v _
    have h := ((hasDerivAt_id' v).const_mul 2).sub ((hasDerivAt_pow 2 v).const_mul 2)
    refine h.congr_deriv ?_
    norm_num
    ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd (by apply Continuous.intervalIntegrable; fun_prop)]
  ring

/-! ## The three bounds -/

theorem l7_Hs_le {a : ℝ} (ha : 0 < a) (ξ : ℝ) : Hs a ξ ≤ a := by
  have h := l7_int_le (f := fun v : ℝ => 2 * (1 - v / a) * Real.cos (2 * π * ξ * v))
    (g := fun v : ℝ => 2 * (1 - v / a)) ha.le (by fun_prop) (by fun_prop) (by
      intro v hv
      have hv1 : 0 ≤ 1 - v / a := by
        rw [sub_nonneg, div_le_one ha]; exact hv.2
      rw [abs_mul, abs_of_nonneg (by linarith [hv1] : (0 : ℝ) ≤ 2 * (1 - v / a))]
      exact mul_le_of_le_one_right (by linarith [hv1]) (abs_cos_le_one _))
  rw [l7_poly_tent ha] at h
  rw [l7_Hs_int ha]
  exact (le_abs_self _).trans h

theorem l7_lip {a : ℝ} (ha : 0 < a) (ξ η : ℝ) :
    |Hs a ξ - Hs a η| ≤ 2 * π * a ^ 2 / 3 * |ξ - η| := by
  rw [l7_Hs_int ha, l7_Hs_int ha, ← intervalIntegral.integral_sub
    (by apply Continuous.intervalIntegrable; fun_prop) (by apply Continuous.intervalIntegrable; fun_prop),
    ← l7_poly_lip ha]
  apply l7_int_le ha.le (by fun_prop) (by fun_prop)
  intro v hv
  have hv0 : 0 ≤ v := hv.1
  have hv1 : 0 ≤ 1 - v / a := by
    rw [sub_nonneg, div_le_one ha]; exact hv.2
  have hc := l7_cos_sub (2 * π * ξ * v) (2 * π * η * v)
  rw [show 2 * π * ξ * v - 2 * π * η * v = (2 * π * v) * (ξ - η) by ring, abs_mul,
    abs_of_nonneg (by positivity : (0 : ℝ) ≤ 2 * π * v)] at hc
  rw [show 2 * (1 - v / a) * Real.cos (2 * π * ξ * v) - 2 * (1 - v / a) * Real.cos (2 * π * η * v) =
      (2 * (1 - v / a)) * (Real.cos (2 * π * ξ * v) - Real.cos (2 * π * η * v)) by ring, abs_mul,
    abs_of_nonneg (by linarith [hv1] : (0 : ℝ) ≤ 2 * (1 - v / a))]
  exact mul_le_mul_of_nonneg_left hc (by linarith [hv1])

theorem l7_adiff {a : ℝ} (ha : 0 < a) (ha2 : a ≤ 1 / 2) (ξ : ℝ) :
    |Hs a ξ - Hs (1 / 2) ξ| ≤ 1 / 2 - a := by
  have hcf : ∀ c : ℝ, Continuous (fun v : ℝ => 2 * (1 - v / c) * Real.cos (2 * π * ξ * v)) := by
    intro c; fun_prop
  rw [l7_Hs_int ha, l7_Hs_int (by norm_num : (0 : ℝ) < 1 / 2),
    ← intervalIntegral.integral_add_adjacent_intervals ((hcf _).intervalIntegrable 0 a)
      ((hcf _).intervalIntegrable a (1 / 2))]
  have hin : |(∫ v in (0 : ℝ)..a, 2 * (1 - v / a) * Real.cos (2 * π * ξ * v)) -
      ∫ v in (0 : ℝ)..a, 2 * (1 - v / (1 / 2)) * Real.cos (2 * π * ξ * v)| ≤ a - 2 * a ^ 2 := by
    rw [← intervalIntegral.integral_sub ((hcf _).intervalIntegrable 0 a) ((hcf _).intervalIntegrable 0 a),
      ← l7_poly_in ha]
    apply l7_int_le ha.le (by fun_prop) (by fun_prop)
    intro v hv
    have hv0 : 0 ≤ v := hv.1
    have hd : 0 ≤ v / a - 2 * v := by
      rw [sub_nonneg, le_div_iff₀ ha]; nlinarith [hv0, ha2]
    rw [show 2 * (1 - v / a) * Real.cos (2 * π * ξ * v) - 2 * (1 - v / (1 / 2)) * Real.cos (2 * π * ξ * v) =
        -(2 * (v / a - 2 * v)) * Real.cos (2 * π * ξ * v) by ring, abs_mul, abs_neg,
      abs_of_nonneg (by linarith [hd] : (0 : ℝ) ≤ 2 * (v / a - 2 * v))]
    exact mul_le_of_le_one_right (by linarith [hd]) (abs_cos_le_one _)
  have hout : |∫ v in a..(1 / 2 : ℝ), 2 * (1 - v / (1 / 2)) * Real.cos (2 * π * ξ * v)| ≤
      1 / 2 - 2 * a + 2 * a ^ 2 := by
    rw [← l7_poly_out a]
    apply l7_int_le ha2 (by fun_prop) (by fun_prop)
    intro v hv
    have hd : 0 ≤ 1 - 2 * v := by linarith [hv.2]
    rw [show 2 * (1 - v / (1 / 2)) * Real.cos (2 * π * ξ * v) = (2 * (1 - 2 * v)) * Real.cos (2 * π * ξ * v) by
        ring, abs_mul, abs_of_nonneg (by linarith [hd] : (0 : ℝ) ≤ 2 * (1 - 2 * v))]
    exact mul_le_of_le_one_right (by linarith [hd]) (abs_cos_le_one _)
  set I1 := ∫ v in (0 : ℝ)..a, 2 * (1 - v / a) * Real.cos (2 * π * ξ * v)
  set J1 := ∫ v in (0 : ℝ)..a, 2 * (1 - v / (1 / 2)) * Real.cos (2 * π * ξ * v)
  set J2 := ∫ v in a..(1 / 2 : ℝ), 2 * (1 - v / (1 / 2)) * Real.cos (2 * π * ξ * v)
  calc |I1 - (J1 + J2)| = |(I1 - J1) + (-J2)| := by ring_nf
    _ ≤ |I1 - J1| + |-J2| := abs_add_le _ _
    _ = |I1 - J1| + |J2| := by rw [abs_neg]
    _ ≤ (a - 2 * a ^ 2) + (1 / 2 - 2 * a + 2 * a ^ 2) := add_le_add hin hout
    _ = 1 / 2 - a := by ring

/-! ## C5 -/

/-- C5 `tent_shift` (TL §3 "Summation"): the product of the two tent transforms at `a = aTL`, shifted by `kL/m`, is
at most the product at `a = 1/2` plus `(1 + .53kL)/M` -/
theorem tent_shift {m k L : ℕ} (hm : 1000000000 ≤ m) (t : ℝ) :
    Hs aTL (t - (k * L : ℝ) / m) * Hs aTL ((k * L : ℝ) - t + (k * L : ℝ) / m) ≤
      LayerI.H1 t * LayerI.H1 ((k * L : ℝ) - t) + (1 + 53 / 100 * (k : ℝ) * L) / 1000000000 := by
  have hmR : (1000000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hkL : (0 : ℝ) ≤ (k * L : ℝ) := by positivity
  set s : ℝ := (k * L : ℝ) / m with hs
  have hs0 : 0 ≤ s := by positivity
  have hs1 : s ≤ (k * L : ℝ) / 1000000000 := div_le_div_of_nonneg_left hkL (by norm_num) hmR
  have ha : 0 < aTL := by unfold aTL; norm_num
  have ha2 : aTL ≤ 1 / 2 := by unfold aTL; norm_num
  have hδ : 1 / 2 - aTL = 1 / 1000000000 := by unfold aTL; ring
  set c : ℝ := 2 * π * aTL ^ 2 / 3 with hcdef
  have hc0 : 0 ≤ c := by positivity
  have hc : c ≤ 53 / 100 := by
    have hpi : π < 3.15 := Real.pi_lt_d2
    have ha4 : aTL ^ 2 ≤ 1 / 4 := by unfold aTL; norm_num
    have : π * aTL ^ 2 ≤ 3.15 * (1 / 4) := mul_le_mul hpi.le ha4 (sq_nonneg _) (by norm_num)
    rw [hcdef]; linarith [this]
  set ε : ℝ := 1 / 1000000000 + c * s with hε
  have hε0 : 0 ≤ ε := by positivity
  -- each factor against `H₁`
  have hfac : ∀ ξ η : ℝ, |ξ - η| = s → Hs aTL ξ ≤ LayerI.H1 η + ε := by
    intro ξ η hξη
    have h1 := l7_lip ha ξ η
    have h2 := l7_adiff ha ha2 η
    rw [hξη, ← hcdef] at h1
    rw [hδ] at h2
    rw [l7_H1, hε]
    have h1' := (abs_le.mp h1).2
    have h2' := (abs_le.mp h2).2
    linarith [h1', h2']
  have hu := hfac (t - s) t (by rw [show t - s - t = -s by ring, abs_neg, abs_of_nonneg hs0])
  have hv := hfac ((k * L : ℝ) - t + s) ((k * L : ℝ) - t)
    (by rw [show (k * L : ℝ) - t + s - ((k * L : ℝ) - t) = s by ring, abs_of_nonneg hs0])
  have hv0 : 0 ≤ Hs aTL ((k * L : ℝ) - t + s) := l7_Hs_nonneg ha.le _
  have hvle : Hs aTL ((k * L : ℝ) - t + s) ≤ 1 / 2 := (l7_Hs_le ha _).trans ha2
  have hH0 : 0 ≤ LayerI.H1 t := LayerI.H1_nonneg t
  have hHle : LayerI.H1 t ≤ 1 / 2 := by
    rw [l7_H1]; exact l7_Hs_le (by norm_num) t
  have hcs : c * s ≤ 53 / 100 * ((k * L : ℝ) / 1000000000) := mul_le_mul hc hs1 hs0 (by norm_num)
  have hfin : ε ≤ (1 + 53 / 100 * (k : ℝ) * L) / 1000000000 := by
    rw [hε]
    have : 53 / 100 * ((k * L : ℝ) / 1000000000) = 53 / 100 * (k : ℝ) * L / 1000000000 := by ring
    rw [this] at hcs
    have : (1 + 53 / 100 * (k : ℝ) * L) / 1000000000 = 1 / 1000000000 + 53 / 100 * (k : ℝ) * L / 1000000000 := by
      ring
    rw [this]; linarith [hcs]
  calc Hs aTL (t - s) * Hs aTL ((k * L : ℝ) - t + s)
      ≤ (LayerI.H1 t + ε) * Hs aTL ((k * L : ℝ) - t + s) := mul_le_mul_of_nonneg_right hu hv0
    _ = LayerI.H1 t * Hs aTL ((k * L : ℝ) - t + s) + ε * Hs aTL ((k * L : ℝ) - t + s) := by ring
    _ ≤ LayerI.H1 t * (LayerI.H1 ((k * L : ℝ) - t) + ε) + ε * (1 / 2) :=
        add_le_add (mul_le_mul_of_nonneg_left hv hH0) (mul_le_mul_of_nonneg_left hvle hε0)
    _ = LayerI.H1 t * LayerI.H1 ((k * L : ℝ) - t) + (LayerI.H1 t * ε + ε * (1 / 2)) := by ring
    _ ≤ LayerI.H1 t * LayerI.H1 ((k * L : ℝ) - t) + ε := by
        have : LayerI.H1 t * ε ≤ 1 / 2 * ε := mul_le_mul_of_nonneg_right hHle hε0
        linarith [this]
    _ ≤ LayerI.H1 t * LayerI.H1 ((k * L : ℝ) - t) + (1 + 53 / 100 * (k : ℝ) * L) / 1000000000 := by
        linarith [hfin]

end F12S.R9
