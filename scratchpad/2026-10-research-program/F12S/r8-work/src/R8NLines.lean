import R8NB

/-!
# Round 8, track N, leg N7: the line bounds of NB §5 for the NB weights (`R8NLines`)

`lineBounds_of : 0 < h → 0 ≤ w → LineBoundsNB r` (the hypothesis `hLines` of `nb_row_sound'` and
`c12_66_of_ledger'`), and `lineBounds_ledger : LedgerNB rows → ∀ r ∈ rows, LineBoundsNB r`. Analytic only, no
table: `|coef w h j| ≤ w`, `≤ 1/(π|j|)`, `≤ 1/(π²hj²)` (round 6 `coef_abs_le`), `0 ≤ Ycoef aNB i ≤ Y/i²`
(N1 `Ycoef_bounds`), and three elementary series:
`Σ_{K≥1} K^{-3/2} ≤ 3` (telescoping `2/√(K−1) − 2/√K`), `Σ_{K≥1} K^{-3} ≤ 5/4` (telescoping from `K = 3`),
`Σ_{K≥65} K^{-2} ≤ 1/64`.
-/

namespace F12S.R8

open Real Finset F12S F12S.R6

/-! ## The weights -/

lemma nl_coef_le_w {w h : ℝ} (hw : 0 ≤ w) (hh : 0 < h) {j : ℤ} (hj : j ≠ 0) : |coef w h j| ≤ w := by
  have hJ : 0 < |(j : ℝ)| := abs_pos.2 (Int.cast_ne_zero.2 hj)
  have hden : 0 < π ^ 2 * h * (j : ℝ) ^ 2 := by positivity
  unfold coef
  rw [if_neg hj, abs_div, abs_of_pos hden, abs_mul, div_le_iff₀ hden]
  have h1 : |Real.sin (π * w * j)| ≤ π * w * |(j : ℝ)| := by
    have := Real.abs_sin_le_abs (x := π * w * j)
    rwa [abs_mul, abs_mul, abs_of_pos pi_pos, abs_of_nonneg hw] at this
  have h2 : |Real.sin (π * h * j)| ≤ π * h * |(j : ℝ)| := by
    have := Real.abs_sin_le_abs (x := π * h * j)
    rwa [abs_mul, abs_mul, abs_of_pos pi_pos, abs_of_pos hh] at this
  have h3 := mul_le_mul h1 h2 (abs_nonneg _) (by positivity)
  have hl2 : (j : ℝ) ^ 2 = |(j : ℝ)| ^ 2 := (sq_abs _).symm
  rw [hl2]
  nlinarith [h3]

lemma nl_coef_le_inv {w h : ℝ} (hh : 0 < h) {j : ℤ} (hj : j ≠ 0) : |coef w h j| ≤ 1 / (π * |(j : ℝ)|) := by
  have hJ : 0 < |(j : ℝ)| := abs_pos.2 (Int.cast_ne_zero.2 hj)
  have hden : 0 < π ^ 2 * h * (j : ℝ) ^ 2 := by positivity
  unfold coef
  rw [if_neg hj, abs_div, abs_of_pos hden, abs_mul, div_le_div_iff₀ hden (by positivity)]
  have h1 : |Real.sin (π * w * j)| ≤ 1 := abs_sin_le_one _
  have h2 : |Real.sin (π * h * j)| ≤ π * h * |(j : ℝ)| := by
    have := Real.abs_sin_le_abs (x := π * h * j)
    rwa [abs_mul, abs_mul, abs_of_pos pi_pos, abs_of_pos hh] at this
  have h3 : |Real.sin (π * w * j)| * |Real.sin (π * h * j)| ≤ π * h * |(j : ℝ)| :=
    calc _ ≤ 1 * (π * h * |(j : ℝ)|) := mul_le_mul h1 h2 (abs_nonneg _) zero_le_one
      _ = _ := one_mul _
  have hl2 : (j : ℝ) ^ 2 = |(j : ℝ)| ^ 2 := (sq_abs _).symm
  rw [hl2]
  have := mul_le_mul_of_nonneg_right h3 (by positivity : (0 : ℝ) ≤ π * |(j : ℝ)|)
  nlinarith [this]

lemma aNB_pos : 0 < aNB := by unfold aNB; norm_num
lemma aNB_le : aNB ≤ 1 / 2 := by unfold aNB; norm_num

/-- `Y := 1/(2π²aNB²)` -/
lemma Y_pos : 0 < 1 / (2 * π ^ 2 * aNB ^ 2) := by have := aNB_pos; positivity

lemma nl_y_le {i : ℤ} (hi : i ≠ 0) : Ycoef aNB i ≤ (1 / (2 * π ^ 2 * aNB ^ 2)) / (i : ℝ) ^ 2 := by
  have := (Ycoef_bounds aNB_pos aNB_le hi).2
  rwa [div_div]

lemma nl_y_nonneg (i : ℤ) : 0 ≤ Ycoef aNB i := by
  by_cases hi : i = 0
  · subst hi; rw [Ycoef, if_pos rfl]; have := aNB_pos; positivity
  · exact (Ycoef_bounds aNB_pos aNB_le hi).1

/-! ## Three series -/

lemma ser_three (N : ℕ) :
    ∑ k ∈ range N, Real.sqrt ((k : ℝ) + 1) / ((k : ℝ) + 1) ^ 2 ≤ 3 := by
  have key : ∀ N : ℕ, ∑ k ∈ range (N + 1), Real.sqrt ((k : ℝ) + 1) / ((k : ℝ) + 1) ^ 2 ≤
      3 - 2 / Real.sqrt ((N : ℝ) + 1) := by
    intro N
    induction N with
    | zero => simp; norm_num
    | succ N ih =>
      rw [sum_range_succ]
      push_cast
      set a := Real.sqrt ((N : ℝ) + 1) with ha
      set b := Real.sqrt ((N : ℝ) + 1 + 1) with hb
      have ha0 : 0 < a := Real.sqrt_pos.2 (by positivity)
      have hb0 : 0 < b := Real.sqrt_pos.2 (by positivity)
      have ha2 : a ^ 2 = (N : ℝ) + 1 := Real.sq_sqrt (by positivity)
      have hb2 : b ^ 2 = (N : ℝ) + 1 + 1 := Real.sq_sqrt (by positivity)
      have hab : a ≤ b := Real.sqrt_le_sqrt (by linarith)
      -- 1/(b²·b) ≤ 2/a − 2/b
      have hstep : b / ((N : ℝ) + 1 + 1) ^ 2 ≤ 2 / a - 2 / b := by
        rw [← hb2, show b / (b ^ 2) ^ 2 = 1 / (b ^ 2 * b) by field_simp, div_sub_div _ _ ha0.ne' hb0.ne', div_le_div_iff₀ (by positivity) (by positivity)]
        have hd : (b - a) * (a + b) = 1 := by nlinarith
        have h1 : a * b * (a + b) ≤ b * b * (2 * b) :=
          mul_le_mul (mul_le_mul_of_nonneg_right hab hb0.le) (by linarith) (by positivity) (by positivity)
        nlinarith [mul_pos ha0 hb0]
      linarith
  rcases N with _ | N
  · simp
  · have h0 : 0 ≤ 2 / Real.sqrt ((N : ℝ) + 1) := by positivity
    exact (key N).trans (by linarith)

lemma ser_cube (N : ℕ) : ∑ k ∈ range N, 1 / ((k : ℝ) + 1) ^ 3 ≤ 5 / 4 := by
  have key : ∀ N : ℕ, ∑ k ∈ range (N + 2), 1 / ((k : ℝ) + 1) ^ 3 ≤ 5 / 4 - 1 / (2 * ((N : ℝ) + 2) ^ 2) := by
    intro N
    induction N with
    | zero => norm_num [sum_range_succ]
    | succ N ih =>
      rw [sum_range_succ]
      push_cast
      have hK : (0 : ℝ) < (N : ℝ) + 2 := by positivity
      have hstep : 1 / ((N : ℝ) + 2 + 1) ^ 3 ≤
          1 / (2 * ((N : ℝ) + 2) ^ 2) - 1 / (2 * ((N : ℝ) + 1 + 2) ^ 2) := by
        rw [div_sub_div _ _ (by positivity) (by positivity), div_le_div_iff₀ (by positivity) (by positivity)]
        have hN : (0 : ℝ) ≤ N := by positivity
        nlinarith [hN, mul_nonneg hN hN, mul_nonneg (mul_nonneg hN hN) hN,
          mul_nonneg (mul_nonneg (mul_nonneg hN hN) hN) hN]
      linarith
  rcases N with _ | _ | N
  · norm_num
  · norm_num
  · have h0 : 0 ≤ 1 / (2 * ((N : ℝ) + 2) ^ 2) := by positivity
    exact (key N).trans (by linarith)

lemma ser_sq65 (N : ℕ) : ∑ k ∈ range N, 1 / ((k : ℝ) + 65) ^ 2 ≤ 1 / 64 := by
  have key : ∀ N : ℕ, ∑ k ∈ range N, 1 / ((k : ℝ) + 65) ^ 2 ≤ 1 / 64 - 1 / ((N : ℝ) + 64) := by
    intro N
    induction N with
    | zero => norm_num
    | succ N ih =>
      rw [sum_range_succ]
      push_cast
      have hstep : 1 / ((N : ℝ) + 65) ^ 2 ≤ 1 / ((N : ℝ) + 64) - 1 / ((N : ℝ) + 1 + 64) := by
        rw [div_sub_div _ _ (by positivity) (by positivity), div_le_div_iff₀ (by positivity) (by positivity)]
        nlinarith
      linarith
  have h0 : 0 ≤ 1 / ((N : ℝ) + 64) := by positivity
  exact (key N).trans (by linarith)

/-! ## The terms -/

/-- the `k`-th term of the line series (`K = k + 1`) -/
noncomputable def lterm (w h : ℝ) (L : ℕ) (n : ℤ) (k : ℕ) : ℝ :=
  Real.sqrt ((k : ℝ) + 1) * |coef w h (((k : ℤ) + 1) * n)| * Ycoef aNB (((k : ℤ) + 1) * L)

lemma lterm_nonneg (w h : ℝ) (L : ℕ) (n : ℤ) (k : ℕ) : 0 ≤ lterm w h L n k :=
  mul_nonneg (mul_nonneg (Real.sqrt_nonneg _) (abs_nonneg _)) (nl_y_nonneg _)

lemma cast_K (k : ℕ) (m : ℤ) : ((((k : ℤ) + 1) * m : ℤ) : ℝ) = ((k : ℝ) + 1) * (m : ℝ) := by push_cast; ring

lemma y_K {k L : ℕ} (hL : 1 ≤ L) :
    Ycoef aNB (((k : ℤ) + 1) * L) ≤ (1 / (2 * π ^ 2 * aNB ^ 2)) / (((k : ℝ) + 1) ^ 2 * (L : ℝ) ^ 2) := by
  have hne : ((k : ℤ) + 1) * (L : ℤ) ≠ 0 := mul_ne_zero (by omega) (by exact_mod_cast (by omega : L ≠ 0))
  have := nl_y_le hne
  rw [cast_K] at this
  rw [show ((k : ℝ) + 1) ^ 2 * (L : ℝ) ^ 2 = (((k : ℝ) + 1) * ((L : ℤ) : ℝ)) ^ 2 by push_cast; ring]
  exact this

/-- `L > 64`: each term is at most `(wY/L²)·K^{-3/2}` -/
lemma lterm_farL {w h : ℝ} (hw : 0 ≤ w) (hh : 0 < h) {L : ℕ} (hL : 1 ≤ L) {n : ℤ} (hn : n ≠ 0) (k : ℕ) :
    lterm w h L n k ≤ (w * (1 / (2 * π ^ 2 * aNB ^ 2)) / (L : ℝ) ^ 2) *
      (Real.sqrt ((k : ℝ) + 1) / ((k : ℝ) + 1) ^ 2) := by
  have hY := Y_pos
  have hK : (0 : ℝ) < (k : ℝ) + 1 := by positivity
  have hLr : (0 : ℝ) < L := by exact_mod_cast (by omega : 0 < L)
  have hs : 0 < Real.sqrt ((k : ℝ) + 1) := Real.sqrt_pos.2 hK
  have hs2 : Real.sqrt ((k : ℝ) + 1) ^ 2 = (k : ℝ) + 1 := Real.sq_sqrt hK.le
  have hx := nl_coef_le_w hw hh (j := ((k : ℤ) + 1) * n) (mul_ne_zero (by omega) hn)
  have hy := y_K (k := k) hL
  unfold lterm
  calc Real.sqrt ((k : ℝ) + 1) * |coef w h (((k : ℤ) + 1) * n)| * Ycoef aNB (((k : ℤ) + 1) * L)
      ≤ Real.sqrt ((k : ℝ) + 1) * w * ((1 / (2 * π ^ 2 * aNB ^ 2)) / (((k : ℝ) + 1) ^ 2 * (L : ℝ) ^ 2)) :=
        mul_le_mul (mul_le_mul_of_nonneg_left hx hs.le) hy (nl_y_nonneg _) (by positivity)
    _ = _ := by field_simp

/-- `|n| > 64` (any `L ≥ 1`): each term is at most `Y/(π²hn²)·K^{-3}` -/
lemma lterm_farN {w h : ℝ} (hh : 0 < h) {L : ℕ} (hL : 1 ≤ L) {n : ℤ} (hn : n ≠ 0) (k : ℕ) :
    lterm w h L n k ≤ ((1 / (2 * π ^ 2 * aNB ^ 2)) / (π ^ 2 * h * (n : ℝ) ^ 2)) * (1 / ((k : ℝ) + 1) ^ 3) := by
  have hY := Y_pos
  have hk0 : (0 : ℝ) ≤ k := by positivity
  have hK : (1 : ℝ) ≤ (k : ℝ) + 1 := by linarith
  have hn2 : (0 : ℝ) < (n : ℝ) ^ 2 := by have := Int.cast_ne_zero (α := ℝ) |>.2 hn; positivity
  have hLr : (1 : ℝ) ≤ L := by exact_mod_cast hL
  have hs : Real.sqrt ((k : ℝ) + 1) ≤ (k : ℝ) + 1 := by
    rw [Real.sqrt_le_left (by linarith)]; nlinarith
  have hs0 := Real.sqrt_nonneg ((k : ℝ) + 1)
  have hx := coef_abs_le (w := w) hh (n := ((k : ℤ) + 1) * n) (mul_ne_zero (by omega) hn)
  rw [cast_K] at hx
  have hy := y_K (k := k) hL
  have hy' : (1 / (2 * π ^ 2 * aNB ^ 2)) / (((k : ℝ) + 1) ^ 2 * (L : ℝ) ^ 2) ≤
      (1 / (2 * π ^ 2 * aNB ^ 2)) / ((k : ℝ) + 1) ^ 2 := by
    apply div_le_div_of_nonneg_left hY.le (by positivity)
    nlinarith [one_le_pow₀ (n := 2) hLr]
  unfold lterm
  calc Real.sqrt ((k : ℝ) + 1) * |coef w h (((k : ℤ) + 1) * n)| * Ycoef aNB (((k : ℤ) + 1) * L)
      ≤ ((k : ℝ) + 1) * (1 / (π ^ 2 * h * (((k : ℝ) + 1) * (n : ℝ)) ^ 2)) *
          ((1 / (2 * π ^ 2 * aNB ^ 2)) / ((k : ℝ) + 1) ^ 2) :=
        mul_le_mul (mul_le_mul hs hx (abs_nonneg _) (by linarith)) (hy.trans hy') (nl_y_nonneg _)
          (by positivity)
    _ = _ := by field_simp

/-- `k ≥ 64`: each term is at most `Y/(πL²|n|)·1/(8K²)` -/
lemma lterm_tail {w h : ℝ} (hh : 0 < h) {L : ℕ} (hL : 1 ≤ L) {n : ℤ} (hn : n ≠ 0) (k : ℕ) :
    lterm w h L n (k + 64) ≤ ((1 / (2 * π ^ 2 * aNB ^ 2)) / (π * (L : ℝ) ^ 2 * |(n : ℝ)|)) *
      (1 / (8 * ((k : ℝ) + 65) ^ 2)) := by
  have hY := Y_pos
  have hN : 0 < |(n : ℝ)| := abs_pos.2 (Int.cast_ne_zero.2 hn)
  have hLr : (0 : ℝ) < L := by exact_mod_cast (by omega : 0 < L)
  have hK : ((((k + 64 : ℕ) : ℝ)) + 1) = (k : ℝ) + 65 := by push_cast; ring
  have hK0 : (0 : ℝ) < (k : ℝ) + 65 := by positivity
  have hs8 : (8 : ℝ) ≤ Real.sqrt ((k : ℝ) + 65) := by
    rw [Real.le_sqrt (by norm_num) hK0.le]
    have : (0 : ℝ) ≤ k := by positivity
    linarith
  have hs2 : Real.sqrt ((k : ℝ) + 65) ^ 2 = (k : ℝ) + 65 := Real.sq_sqrt hK0.le
  have hx := nl_coef_le_inv (w := w) hh (j := (((k + 64 : ℕ) : ℤ) + 1) * n) (mul_ne_zero (by omega) hn)
  rw [cast_K, abs_mul, hK, abs_of_pos hK0] at hx
  have hy := y_K (k := k + 64) hL
  rw [hK] at hy
  unfold lterm
  rw [hK]
  calc Real.sqrt ((k : ℝ) + 65) * |coef w h ((((k + 64 : ℕ) : ℤ) + 1) * n)| *
        Ycoef aNB ((((k + 64 : ℕ) : ℤ) + 1) * L)
      ≤ Real.sqrt ((k : ℝ) + 65) * (1 / (π * (((k : ℝ) + 65) * |(n : ℝ)|))) *
          ((1 / (2 * π ^ 2 * aNB ^ 2)) / (((k : ℝ) + 65) ^ 2 * (L : ℝ) ^ 2)) :=
        mul_le_mul (mul_le_mul_of_nonneg_left hx (Real.sqrt_nonneg _)) hy (nl_y_nonneg _) (by positivity)
    _ = ((1 / (2 * π ^ 2 * aNB ^ 2)) / (π * (L : ℝ) ^ 2 * |(n : ℝ)|)) *
          (Real.sqrt ((k : ℝ) + 65) / ((k : ℝ) + 65) ^ 3) := by field_simp
    _ ≤ _ := by
        apply mul_le_mul_of_nonneg_left _ (by positivity)
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        have hm := Real.mul_self_sqrt hK0.le
        have h8 : 8 * Real.sqrt ((k : ℝ) + 65) ≤ (k : ℝ) + 65 := by nlinarith
        nlinarith [mul_le_mul_of_nonneg_right h8 (by positivity : (0 : ℝ) ≤ ((k : ℝ) + 65) ^ 2)]

/-! ## The bounds -/

lemma lterm_summable {w h : ℝ} (hh : 0 < h) {L : ℕ} (hL : 1 ≤ L) {n : ℤ} (hn : n ≠ 0) :
    Summable (lterm w h L n) := by
  have hC : 0 ≤ (1 / (2 * π ^ 2 * aNB ^ 2)) / (π ^ 2 * h * (n : ℝ) ^ 2) := by have := Y_pos; positivity
  refine summable_of_sum_range_le (c := ((1 / (2 * π ^ 2 * aNB ^ 2)) / (π ^ 2 * h * (n : ℝ) ^ 2)) * (5 / 4))
    (lterm_nonneg w h L n) (fun N => ?_)
  calc ∑ k ∈ range N, lterm w h L n k
      ≤ ∑ k ∈ range N, ((1 / (2 * π ^ 2 * aNB ^ 2)) / (π ^ 2 * h * (n : ℝ) ^ 2)) * (1 / ((k : ℝ) + 1) ^ 3) :=
        sum_le_sum (fun k _ => lterm_farN hh hL hn k)
    _ = _ * ∑ k ∈ range N, 1 / ((k : ℝ) + 1) ^ 3 := by rw [mul_sum]
    _ ≤ _ := mul_le_mul_of_nonneg_left (ser_cube N) hC

/-- N7: the line bounds for any row with `0 < h`, `0 ≤ w` -/
theorem lineBounds_of (r : RowNB) (hh : (0 : ℝ) < r.h) (hw : (0 : ℝ) ≤ r.w) : LineBoundsNB r := by
  intro L n hL hn
  have hY := Y_pos
  have hser : (∑' k : ℕ, Real.sqrt ((k : ℝ) + 1) * r.xw (((k : ℤ) + 1) * n) * r.yw (((k : ℤ) + 1) * L)) =
      ∑' k : ℕ, lterm r.w r.h L n k := rfl
  rw [hser]
  have hsum := lterm_summable (w := (r.w : ℝ)) hh hL hn
  refine ⟨?_, ?_, ?_⟩
  · -- the first 64 terms and the tail
    rw [← hsum.sum_add_tsum_nat_add 64]
    have hfirst : ∑ k ∈ range 64, lterm r.w r.h L n k =
        ∑ k ∈ Icc (1 : ℕ) 64, Real.sqrt (k : ℝ) * r.xw ((k : ℤ) * n) * r.yw ((k : ℤ) * L) := by
      have hs : ∀ N : ℕ, ∑ k ∈ Icc (1 : ℕ) N, Real.sqrt (k : ℝ) * r.xw ((k : ℤ) * n) * r.yw ((k : ℤ) * L) =
          ∑ k ∈ range N, lterm r.w r.h L n k := by
        intro N
        induction N with
        | zero => simp
        | succ N ih =>
          rw [sum_Icc_succ_top (by omega), ih, sum_range_succ]
          congr 1
          unfold lterm RowNB.xw RowNB.yw
          push_cast
          ring_nf
      exact (hs 64).symm
    rw [hfirst]
    have htail : ∑' k : ℕ, lterm r.w r.h L n (k + 64) ≤
        4 * (1 / (2 * π ^ 2 * aNB ^ 2)) / (3 * π * (L : ℝ) ^ 2 * |(n : ℝ)| * 64 * 8) := by
      have hN : 0 < |(n : ℝ)| := abs_pos.2 (Int.cast_ne_zero.2 hn)
      have hLr : (0 : ℝ) < L := by exact_mod_cast (by omega : 0 < L)
      set C := (1 / (2 * π ^ 2 * aNB ^ 2)) / (π * (L : ℝ) ^ 2 * |(n : ℝ)|) with hCdef
      have hC : 0 < C := by positivity
      have h1 : ∑' k : ℕ, lterm r.w r.h L n (k + 64) ≤ C * (1 / 8 * (1 / 64)) := by
        refine Real.tsum_le_of_sum_range_le (fun k => lterm_nonneg _ _ _ _ _) (fun N => ?_)
        calc ∑ k ∈ range N, lterm r.w r.h L n (k + 64)
            ≤ ∑ k ∈ range N, C * (1 / (8 * ((k : ℝ) + 65) ^ 2)) := sum_le_sum (fun k _ => lterm_tail hh hL hn k)
          _ = C * (1 / 8 * ∑ k ∈ range N, 1 / ((k : ℝ) + 65) ^ 2) := by
              rw [mul_sum, mul_sum]; refine sum_congr rfl (fun k _ => ?_); field_simp
          _ ≤ C * (1 / 8 * (1 / 64)) :=
              mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (ser_sq65 N) (by norm_num)) hC.le
      have h2 : C * (1 / 8 * (1 / 64)) ≤ 4 * (1 / (2 * π ^ 2 * aNB ^ 2)) / (3 * π * (L : ℝ) ^ 2 * |(n : ℝ)| * 64 * 8) := by
        rw [hCdef]
        have hP : 0 < π * (L : ℝ) ^ 2 * |(n : ℝ)| := by positivity
        rw [show 4 * (1 / (2 * π ^ 2 * aNB ^ 2)) / (3 * π * (L : ℝ) ^ 2 * |(n : ℝ)| * 64 * 8) =
          (1 / (2 * π ^ 2 * aNB ^ 2)) / (π * (L : ℝ) ^ 2 * |(n : ℝ)|) * (4 / (3 * 64 * 8)) by
            field_simp]
        exact mul_le_mul_of_nonneg_left (by norm_num) (by positivity)
      exact h1.trans h2
    linarith
  · intro hL64
    have hLr : (65 : ℝ) ≤ L := by exact_mod_cast hL64
    set C := (r.w : ℝ) * (1 / (2 * π ^ 2 * aNB ^ 2)) / (L : ℝ) ^ 2 with hCdef
    have hC : 0 ≤ C := by positivity
    have h1 : ∑' k : ℕ, lterm r.w r.h L n k ≤ C * 3 := by
      refine Real.tsum_le_of_sum_range_le (fun k => lterm_nonneg _ _ _ _ _) (fun N => ?_)
      calc ∑ k ∈ range N, lterm r.w r.h L n k
          ≤ ∑ k ∈ range N, C * (Real.sqrt ((k : ℝ) + 1) / ((k : ℝ) + 1) ^ 2) :=
            sum_le_sum (fun k _ => lterm_farL hw hh hL hn k)
        _ = C * ∑ k ∈ range N, Real.sqrt ((k : ℝ) + 1) / ((k : ℝ) + 1) ^ 2 := by rw [mul_sum]
        _ ≤ C * 3 := mul_le_mul_of_nonneg_left (ser_three N) hC
    have h2 : C ≤ (r.w : ℝ) * (1 / (2 * π ^ 2 * aNB ^ 2)) / 65 ^ 2 := by
      rw [hCdef]
      apply div_le_div_of_nonneg_left (by positivity) (by norm_num)
      nlinarith
    nlinarith
  · intro hn64
    have hn2 : (65 : ℝ) ^ 2 ≤ (n : ℝ) ^ 2 := by
      have : (65 : ℝ) ≤ |(n : ℝ)| := by rw [← Int.cast_abs]; exact_mod_cast hn64
      nlinarith [sq_abs (n : ℝ), abs_nonneg (n : ℝ)]
    set C := (1 / (2 * π ^ 2 * aNB ^ 2)) / (π ^ 2 * (r.h : ℝ) * (n : ℝ) ^ 2) with hCdef
    have hC : 0 ≤ C := by positivity
    have h1 : ∑' k : ℕ, lterm r.w r.h L n k ≤ C * (5 / 4) := by
      refine Real.tsum_le_of_sum_range_le (fun k => lterm_nonneg _ _ _ _ _) (fun N => ?_)
      calc ∑ k ∈ range N, lterm r.w r.h L n k
          ≤ ∑ k ∈ range N, C * (1 / ((k : ℝ) + 1) ^ 3) := sum_le_sum (fun k _ => lterm_farN hh hL hn k)
        _ = C * ∑ k ∈ range N, 1 / ((k : ℝ) + 1) ^ 3 := by rw [mul_sum]
        _ ≤ C * (5 / 4) := mul_le_mul_of_nonneg_left (ser_cube N) hC
    have h2 : C ≤ (1 / (2 * π ^ 2 * aNB ^ 2)) / (π ^ 2 * (r.h : ℝ) * 65 ^ 2) := by
      rw [hCdef]
      apply div_le_div_of_nonneg_left (by positivity) (by positivity)
      have : (0 : ℝ) < π ^ 2 * r.h := by positivity
      nlinarith
    have e : 2 * (1 / (2 * π ^ 2 * aNB ^ 2)) * (7 / 5) / (π ^ 2 * (r.h : ℝ) * 65 ^ 2) =
        (14 / 5) * ((1 / (2 * π ^ 2 * aNB ^ 2)) / (π ^ 2 * (r.h : ℝ) * 65 ^ 2)) := by ring
    rw [e]
    have : 0 ≤ (1 / (2 * π ^ 2 * aNB ^ 2)) / (π ^ 2 * (r.h : ℝ) * 65 ^ 2) := by positivity
    nlinarith

/-- the hypothesis `hLines` of `c12_66_of_ledger'`, from the ledger's `side` -/
theorem lineBounds_ledger {rows : List RowNB} (hL6 : LedgerNB rows) : ∀ r ∈ rows, LineBoundsNB r := by
  intro r hr
  obtain ⟨hh0, hhw, -⟩ := (hL6.ok r hr).1
  have hh : (0 : ℝ) < r.h := by exact_mod_cast hh0
  have hw : (r.h : ℝ) ≤ r.w := by exact_mod_cast hhw
  exact lineBounds_of r hh (by linarith)

/-- C12.66 from the ledger and `master_SL` alone -/
theorem c12_66_of_ledger'' {rows : List RowNB} (hL6 : LedgerNB rows) (hMaster : MasterSLStmt) :
    ∀ m x, 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
      Branch1 m x ∨
      ∃ r ∈ rows, r.g = gN m x ∧ r.d = dN m x ∧ ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧
        ∃ D ∈ boxDirs INB, rN (m / r.d) R D.1 D.2 ≤ r.cap D :=
  c12_66_of_ledger' hL6 hMaster (lineBounds_ledger hL6)

end F12S.R8
