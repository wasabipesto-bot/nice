import R9B2SplitA

/-!
# Round 9, leg L8, part 1: B3 `round_caps` (builder N)

TL §2 and §5 (`contrib/lumen/two-lifts/PROOF.md`): a round's numbers (`Round62.OK`) turn a lower bound
`μ ≤ (2/√r)·Σ_{K≥1} √gcd(K, r)·x_{KN}·Y_{KL}` into `r ≤ cap`:
* far directions (`L > 32` or `N > 32`): `√gcd(K, r)/√r ≤ √K`, `x ≤ w`, `Y_{KL} ≤ Y/(KL)²`, `Σ K^{-3/2} ≤ 3`
  (resp. `x_j ≤ 1/(π²hj²)`, `Σ K⁻³ ≤ 5/4 < 7/5`) contradict the round's two far fields;
* `L, N ≤ 32`: the sum is at most `line7 L N G` for any multiplier `G ≥ √gcd(·, r)` on `1 … 128` (the tail
  `K ≥ 129` with `√gcd ≤ √K`, `x_j ≤ 1/(π|j|)` and `Σ_{K≥129} K^{-5/2} ≤ 1/(11·128)`); the exact range
  `(cap, rmax]` and the `√k` range beyond contradict the round's direction field.
Helper names carry the prefix `l8_`. The coefficient envelopes and the series are private copies of track N's
`R8NLines` (generic in `w`, `h`), so that this file does not import `R8NLines`.
-/

set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option maxRecDepth 100000

namespace F12S.R9

open Real Finset F12S F12S.R6 F12S.R8

/-! ## Envelopes -/

theorem l8_x_le_w {w h : ℝ} (hw : 0 ≤ w) (hh : 0 < h) {j : ℤ} (hj : j ≠ 0) : |coef w h j| ≤ w := by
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

theorem l8_x_le_inv {w h : ℝ} (hh : 0 < h) {j : ℤ} (hj : j ≠ 0) : |coef w h j| ≤ 1 / (π * |(j : ℝ)|) := by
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

theorem l8_y_le {i : ℤ} (hi : i ≠ 0) : Ycoef aTL i ≤ YTL / (i : ℝ) ^ 2 := by
  have := (Ycoef_bounds l2_aTL_pos l2_aTL_lt.le hi).2
  unfold YTL
  rw [div_div]
  exact this

theorem l8_y_nonneg (i : ℤ) : 0 ≤ Ycoef aTL i := Ycoef_nonneg l2_aTL_pos l2_aTL_lt.le i

/-! ## Series -/

theorem l8_ser_three (N : ℕ) :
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
      have hstep : b / ((N : ℝ) + 1 + 1) ^ 2 ≤ 2 / a - 2 / b := by
        rw [← hb2, show b / (b ^ 2) ^ 2 = 1 / (b ^ 2 * b) by field_simp, div_sub_div _ _ ha0.ne' hb0.ne',
          div_le_div_iff₀ (by positivity) (by positivity)]
        have hd : (b - a) * (a + b) = 1 := by nlinarith
        have h1 : a * b * (a + b) ≤ b * b * (2 * b) :=
          mul_le_mul (mul_le_mul_of_nonneg_right hab hb0.le) (by linarith) (by positivity) (by positivity)
        nlinarith [mul_pos ha0 hb0]
      linarith
  rcases N with _ | N
  · simp
  · have h0 : 0 ≤ 2 / Real.sqrt ((N : ℝ) + 1) := by positivity
    exact (key N).trans (by linarith)

theorem l8_ser_cube (N : ℕ) : ∑ k ∈ range N, 1 / ((k : ℝ) + 1) ^ 3 ≤ 5 / 4 := by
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

/-- `Σ_{k ≥ 0} 1/(k + 129)² ≤ 1/128` (telescoping) -/
theorem l8_ser_tail (N : ℕ) : ∑ k ∈ range N, 1 / ((k : ℝ) + 129) ^ 2 ≤ 1 / 128 := by
  have key : ∀ N : ℕ, ∑ k ∈ range N, 1 / ((k : ℝ) + 129) ^ 2 ≤ 1 / 128 - 1 / ((N : ℝ) + 128) := by
    intro N
    induction N with
    | zero => norm_num
    | succ N ih =>
      rw [sum_range_succ]
      push_cast
      have hstep : 1 / ((N : ℝ) + 129) ^ 2 ≤ 1 / ((N : ℝ) + 128) - 1 / ((N : ℝ) + 1 + 128) := by
        rw [div_sub_div _ _ (by positivity) (by positivity), div_le_div_iff₀ (by positivity) (by positivity)]
        nlinarith
      linarith
  have h0 : 0 ≤ 1 / ((N : ℝ) + 128) := by positivity
  exact (key N).trans (by linarith)

theorem l8_Icc_range (F : ℕ → ℝ) (n : ℕ) : ∑ k ∈ Icc (1 : ℕ) n, F k = ∑ k ∈ range n, F (k + 1) := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_Icc_succ_top (by omega), ih, sum_range_succ]

/-! ## The terms of the line series -/

/-- the `k`-th term (`K = k + 1`) of B3's hypothesis `hμ`, verbatim -/
noncomputable def l8_f (r L N : ℕ) (k : ℕ) : ℝ :=
  √(Nat.gcd (k + 1) r : ℝ) * |F12S.R6.coef w2 h2 ((k + 1) * N : ℕ)| * Ycoef aTL ((k + 1) * L : ℕ)

/-- the same with the multiplier `√K` -/
noncomputable def l8_g (L N : ℕ) (k : ℕ) : ℝ :=
  √((k : ℝ) + 1) * |F12S.R6.coef w2 h2 ((k + 1) * N : ℕ)| * Ycoef aTL ((k + 1) * L : ℕ)

theorem l8_f_nonneg (r L N k : ℕ) : 0 ≤ l8_f r L N k :=
  mul_nonneg (mul_nonneg (Real.sqrt_nonneg _) (abs_nonneg _)) (l8_y_nonneg _)

theorem l8_f_le_g (r L N k : ℕ) : l8_f r L N k ≤ l8_g L N k := by
  unfold l8_f l8_g
  have h : ((Nat.gcd (k + 1) r : ℕ) : ℝ) ≤ (k : ℝ) + 1 := by
    have := Nat.gcd_le_left r (Nat.succ_pos k)
    exact_mod_cast this
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt h) (abs_nonneg _))
    (l8_y_nonneg _)

theorem l8_ne_zero {k N : ℕ} (hN : 1 ≤ N) : ((((k + 1) * N : ℕ) : ℤ)) ≠ 0 := by
  have : (k + 1) * N ≠ 0 := Nat.mul_ne_zero (Nat.succ_ne_zero k) (by omega)
  exact_mod_cast this

theorem l8_cast (k N : ℕ) : ((((k + 1) * N : ℕ) : ℤ) : ℝ) = ((k : ℝ) + 1) * (N : ℝ) := by
  push_cast; ring

/-- `L > 32`: `g_k ≤ (wY/L²)·K^{-3/2}` -/
theorem l8_g_farL {L N : ℕ} (hL : 1 ≤ L) (hN : 1 ≤ N) (k : ℕ) :
    l8_g L N k ≤ (w2 * YTL / (L : ℝ) ^ 2) * (√((k : ℝ) + 1) / ((k : ℝ) + 1) ^ 2) := by
  have hY := l2_YTL_pos
  have hh := l2_h2_pos
  have hw : (0 : ℝ) ≤ w2 := by unfold w2; norm_num
  have hK : (0 : ℝ) < (k : ℝ) + 1 := by positivity
  have hLr : (0 : ℝ) < L := by exact_mod_cast (by omega : 0 < L)
  have hs : 0 ≤ √((k : ℝ) + 1) := Real.sqrt_nonneg _
  have hx := l8_x_le_w hw hh (l8_ne_zero (k := k) hN)
  have hy := l8_y_le (l8_ne_zero (k := k) hL)
  rw [l8_cast] at hy
  unfold l8_g
  calc √((k : ℝ) + 1) * |coef w2 h2 (((k + 1) * N : ℕ) : ℤ)| * Ycoef aTL (((k + 1) * L : ℕ) : ℤ)
      ≤ √((k : ℝ) + 1) * w2 * (YTL / (((k : ℝ) + 1) * (L : ℝ)) ^ 2) :=
        mul_le_mul (mul_le_mul_of_nonneg_left hx hs) hy (l8_y_nonneg _) (by positivity)
    _ = _ := by field_simp <;> ring

/-- any `N ≥ 1`: `g_k ≤ Y/(π²hN²)·K⁻³` -/
theorem l8_g_farN {L N : ℕ} (hL : 1 ≤ L) (hN : 1 ≤ N) (k : ℕ) :
    l8_g L N k ≤ (YTL / (π ^ 2 * h2 * (N : ℝ) ^ 2)) * (1 / ((k : ℝ) + 1) ^ 3) := by
  have hY := l2_YTL_pos
  have hh := l2_h2_pos
  have hk0 : (0 : ℝ) ≤ k := by positivity
  have hK : (1 : ℝ) ≤ (k : ℝ) + 1 := by linarith
  have hK0 : (0 : ℝ) < (k : ℝ) + 1 := by linarith
  have hNr : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hLr : (1 : ℝ) ≤ L := by exact_mod_cast hL
  have hs : √((k : ℝ) + 1) ≤ (k : ℝ) + 1 := by
    rw [Real.sqrt_le_left (by linarith)]; nlinarith
  have hx := coef_abs_le (w := w2) hh (l8_ne_zero (k := k) hN)
  rw [l8_cast] at hx
  have hy := l8_y_le (l8_ne_zero (k := k) hL)
  rw [l8_cast] at hy
  have hy' : YTL / (((k : ℝ) + 1) * (L : ℝ)) ^ 2 ≤ YTL / ((k : ℝ) + 1) ^ 2 := by
    apply div_le_div_of_nonneg_left hY.le (by positivity)
    rw [mul_pow]
    exact le_mul_of_one_le_right (by positivity) (one_le_pow₀ hLr)
  unfold l8_g
  calc √((k : ℝ) + 1) * |coef w2 h2 (((k + 1) * N : ℕ) : ℤ)| * Ycoef aTL (((k + 1) * L : ℕ) : ℤ)
      ≤ ((k : ℝ) + 1) * (1 / (π ^ 2 * h2 * (((k : ℝ) + 1) * (N : ℝ)) ^ 2)) * (YTL / ((k : ℝ) + 1) ^ 2) :=
        mul_le_mul (mul_le_mul hs hx (abs_nonneg _) (by linarith)) (hy.trans hy') (l8_y_nonneg _)
          (by positivity)
    _ = _ := by field_simp <;> ring

/-- `K = k + 129 ≥ 129`: `g ≤ Y/(πL²N)·1/(11K²)` -/
theorem l8_g_tail {L N : ℕ} (hL : 1 ≤ L) (hN : 1 ≤ N) (k : ℕ) :
    l8_g L N (k + 128) ≤ (YTL / (π * (L : ℝ) ^ 2 * N)) * (1 / (11 * ((k : ℝ) + 129) ^ 2)) := by
  have hY := l2_YTL_pos
  have hh := l2_h2_pos
  have hK0 : (0 : ℝ) < (k : ℝ) + 129 := by positivity
  have hNr : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hLr : (0 : ℝ) < L := by exact_mod_cast (by omega : 0 < L)
  have e0 : (((k + 128 : ℕ) : ℝ) + 1) = (k : ℝ) + 129 := by push_cast; ring
  have hx := l8_x_le_inv (w := w2) hh (l8_ne_zero (k := k + 128) hN)
  rw [l8_cast, e0, abs_of_pos (show (0 : ℝ) < ((k : ℝ) + 129) * (N : ℝ) by positivity)] at hx
  have hy := l8_y_le (l8_ne_zero (k := k + 128) hL)
  rw [l8_cast, e0] at hy
  have hs11 : (11 : ℝ) ≤ √((k : ℝ) + 129) := by
    rw [Real.le_sqrt (by norm_num) hK0.le]
    have : (0 : ℝ) ≤ k := by positivity
    linarith
  have hm := Real.mul_self_sqrt hK0.le
  unfold l8_g
  rw [e0]
  calc √((k : ℝ) + 129) * |coef w2 h2 (((k + 128 + 1) * N : ℕ) : ℤ)| *
        Ycoef aTL (((k + 128 + 1) * L : ℕ) : ℤ)
      ≤ √((k : ℝ) + 129) * (1 / (π * (((k : ℝ) + 129) * (N : ℝ)))) *
          (YTL / (((k : ℝ) + 129) * (L : ℝ)) ^ 2) :=
        mul_le_mul (mul_le_mul_of_nonneg_left hx (Real.sqrt_nonneg _)) hy (l8_y_nonneg _) (by positivity)
    _ = (YTL / (π * (L : ℝ) ^ 2 * N)) * (√((k : ℝ) + 129) / ((k : ℝ) + 129) ^ 3) := by
        field_simp <;> ring
    _ ≤ _ := by
        apply mul_le_mul_of_nonneg_left _ (by positivity)
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        have h11 : 11 * √((k : ℝ) + 129) ≤ (k : ℝ) + 129 := by nlinarith [Real.sqrt_nonneg ((k : ℝ) + 129)]
        nlinarith [mul_le_mul_of_nonneg_right h11 (by positivity : (0 : ℝ) ≤ ((k : ℝ) + 129) ^ 2)]

theorem l8_f_summable {r L N : ℕ} (hL : 1 ≤ L) (hN : 1 ≤ N) : Summable (l8_f r L N) := by
  have hY := l2_YTL_pos
  have hh := l2_h2_pos
  have hC : 0 ≤ YTL / (π ^ 2 * h2 * (N : ℝ) ^ 2) := by positivity
  refine summable_of_sum_range_le (c := (YTL / (π ^ 2 * h2 * (N : ℝ) ^ 2)) * (5 / 4))
    (l8_f_nonneg r L N) (fun n => ?_)
  calc ∑ k ∈ range n, l8_f r L N k
      ≤ ∑ k ∈ range n, (YTL / (π ^ 2 * h2 * (N : ℝ) ^ 2)) * (1 / ((k : ℝ) + 1) ^ 3) :=
        sum_le_sum (fun k _ => (l8_f_le_g r L N k).trans (l8_g_farN hL hN k))
    _ = _ * ∑ k ∈ range n, 1 / ((k : ℝ) + 1) ^ 3 := by rw [mul_sum]
    _ ≤ _ := mul_le_mul_of_nonneg_left (l8_ser_cube n) hC

/-- the tail `K ≥ 129` of the line series is at most `line7`'s tail term -/
theorem l8_tail_le {r L N : ℕ} (hL : 1 ≤ L) (hN : 1 ≤ N) :
    ∑' k : ℕ, l8_f r L N (k + 128) ≤ 4 * YTL / (3 * π * (L : ℝ) ^ 2 * N * 128 * 11) := by
  have hY := l2_YTL_pos
  have hNr : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hLr : (0 : ℝ) < L := by exact_mod_cast (by omega : 0 < L)
  have hC : 0 ≤ YTL / (π * (L : ℝ) ^ 2 * N) := by positivity
  have h1 : ∑' k : ℕ, l8_f r L N (k + 128) ≤ (YTL / (π * (L : ℝ) ^ 2 * N)) * (1 / 11 * (1 / 128)) := by
    refine Real.tsum_le_of_sum_range_le (fun k => l8_f_nonneg _ _ _ _) (fun n => ?_)
    calc ∑ k ∈ range n, l8_f r L N (k + 128)
        ≤ ∑ k ∈ range n, (YTL / (π * (L : ℝ) ^ 2 * N)) * (1 / (11 * ((k : ℝ) + 129) ^ 2)) :=
          sum_le_sum (fun k _ => (l8_f_le_g r L N (k + 128)).trans (l8_g_tail hL hN k))
      _ = (YTL / (π * (L : ℝ) ^ 2 * N)) * (1 / 11 * ∑ k ∈ range n, 1 / ((k : ℝ) + 129) ^ 2) := by
          rw [mul_sum, mul_sum]; refine sum_congr rfl (fun k _ => ?_); rw [one_div_mul_one_div]
      _ ≤ _ := mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_left (l8_ser_tail n) (by norm_num)) hC
  have e : 4 * YTL / (3 * π * (L : ℝ) ^ 2 * N * 128 * 11) =
      (4 / 3) * ((YTL / (π * (L : ℝ) ^ 2 * N)) * (1 / 11 * (1 / 128))) := by
    field_simp <;> ring
  rw [e]
  have h0 : 0 ≤ (YTL / (π * (L : ℝ) ^ 2 * N)) * (1 / 11 * (1 / 128)) := by positivity
  linarith

/-- the whole line series is at most `line7 L N G` for a multiplier `G ≥ √gcd(·, r)` on `1 … 128` -/
theorem l8_le_line7 {r L N : ℕ} (hL : 1 ≤ L) (hN : 1 ≤ N) (G : ℕ → ℝ)
    (hG : ∀ k, 1 ≤ k → k ≤ 128 → √(Nat.gcd k r : ℝ) ≤ G k) :
    ∑' k : ℕ, l8_f r L N k ≤ line7 L N G := by
  have hsum := l8_f_summable (r := r) hL hN
  rw [← hsum.sum_add_tsum_nat_add 128]
  unfold line7
  have h1 : ∑ k ∈ range 128, l8_f r L N k ≤
      ∑ k ∈ Icc (1 : ℕ) 128, G k * |coef w2 h2 ((k * N : ℕ) : ℤ)| * (YTL / ((k : ℝ) * L) ^ 2) := by
    rw [l8_Icc_range (fun k => G k * |coef w2 h2 ((k * N : ℕ) : ℤ)| * (YTL / ((k : ℝ) * L) ^ 2)) 128]
    refine sum_le_sum (fun k hk => ?_)
    have hk' : k < 128 := mem_range.mp hk
    have hg := hG (k + 1) (by omega) (by omega)
    have hy := l8_y_le (l8_ne_zero (k := k) hL)
    have ey : ((((k + 1) * L : ℕ) : ℤ) : ℝ) = ((k + 1 : ℕ) : ℝ) * (L : ℝ) := by push_cast; ring
    rw [ey] at hy
    show √(Nat.gcd (k + 1) r : ℝ) * |coef w2 h2 (((k + 1) * N : ℕ) : ℤ)| * Ycoef aTL (((k + 1) * L : ℕ) : ℤ) ≤
      G (k + 1) * |coef w2 h2 (((k + 1) * N : ℕ) : ℤ)| * (YTL / (((k + 1 : ℕ) : ℝ) * L) ^ 2)
    exact mul_le_mul (mul_le_mul_of_nonneg_right hg (abs_nonneg _)) hy (l8_y_nonneg _)
      (mul_nonneg ((Real.sqrt_nonneg _).trans hg) (abs_nonneg _))
  have h2 := l8_tail_le (r := r) hL hN
  linarith

theorem l8_line7_nonneg (L N : ℕ) (G : ℕ → ℝ) (hG : ∀ k, 0 ≤ G k) : 0 ≤ line7 L N G := by
  have hY := l2_YTL_pos
  unfold line7
  apply add_nonneg
  · exact sum_nonneg (fun k _ => mul_nonneg (mul_nonneg (hG k) (abs_nonneg _)) (by positivity))
  · positivity

/-- `capOf` is the cap of the found direction, or of the default `⟨L, N, 0, 0⟩` -/
theorem l8_capOf_eq (rd : Round62) (L N : ℕ) :
    capOf rd L N = ((rd.dirs.find? (fun e => e.L = L ∧ e.N = N)).getD ⟨L, N, 0, 0⟩).cap := by
  unfold capOf
  cases rd.dirs.find? (fun e => e.L = L ∧ e.N = N) <;> rfl

/-- one listed (or default) direction with `L, N ≤ 32`: the exact range and the `√k` range -/
theorem l8_dir_case (e : Dir62) {L N r : ℕ} (hL : 1 ≤ L) (hN : 1 ≤ N) (hr : 1 ≤ r) {μ : ℝ}
    (hμ : μ ≤ (2 / √(r : ℝ)) * ∑' k : ℕ, l8_f r L N k)
    (hex : ∀ r : ℕ, e.cap < r → r ≤ e.rmax → (2 / √(r : ℝ)) * line7 L N (fun k => √(Nat.gcd k r : ℝ)) < μ)
    (hsq : (2 / √((max e.cap e.rmax : ℕ) + 1 : ℝ)) * line7 L N (fun k => √(k : ℝ)) < μ) :
    r ≤ e.cap := by
  by_contra hcon
  push_neg at hcon
  have hr2 : (0 : ℝ) ≤ 2 / √(r : ℝ) := by positivity
  by_cases hrm : r ≤ e.rmax
  · have h1 := hex r hcon hrm
    have h2 := l8_le_line7 (r := r) hL hN (fun k => √(Nat.gcd k r : ℝ)) (fun k _ _ => le_rfl)
    have h3 := mul_le_mul_of_nonneg_left h2 hr2
    linarith
  · push_neg at hrm
    have hmax : ((max e.cap e.rmax : ℕ) : ℝ) + 1 ≤ r := by
      have : max e.cap e.rmax + 1 ≤ r := Nat.succ_le_of_lt (max_lt hcon hrm)
      exact_mod_cast this
    have h2 := l8_le_line7 (r := r) hL hN (fun k => √(k : ℝ))
      (fun k hk _ => Real.sqrt_le_sqrt (by exact_mod_cast Nat.gcd_le_left r hk))
    have hl0 := l8_line7_nonneg L N (fun k => √(k : ℝ)) (fun _ => Real.sqrt_nonneg _)
    have h3 := mul_le_mul_of_nonneg_left h2 hr2
    have h4 : 2 / √(r : ℝ) ≤ 2 / √((max e.cap e.rmax : ℕ) + 1 : ℝ) :=
      div_le_div_of_nonneg_left (by norm_num) (Real.sqrt_pos.mpr (by positivity)) (Real.sqrt_le_sqrt hmax)
    have h5 := mul_le_mul_of_nonneg_right h4 hl0
    linarith

/-! ## B3 -/

/-- B3 `round_caps`: a round's numbers turn a lower bound `μ ≤ (2/√r)·Σ_k √gcd(k, r)·x_{kN}·Y_{kL}` into
`r ≤ cap` (far directions, the exact range `(cap, rmax]`, the `√k` range beyond; the tail `k > 128`) -/
theorem round_caps (rd : Round62) (hOK : rd.OK) {L N r : ℕ} (hL : 1 ≤ L) (hN : 1 ≤ N) (hcop : Nat.Coprime L N)
    (hr : 1 ≤ r)
    (hμ : (rd.mu : ℝ) ≤ (2 / √(r : ℝ)) * ∑' k : ℕ,
      √(Nat.gcd (k + 1) r : ℝ) * |F12S.R6.coef w2 h2 ((k + 1) * N : ℕ)| * Ycoef aTL ((k + 1) * L : ℕ)) :
    r ≤ capOf rd L N := by
  unfold Round62.OK at hOK
  obtain ⟨-, hpos, hfarL, hfarN, hdirs⟩ := hOK
  change (rd.mu : ℝ) ≤ (2 / √(r : ℝ)) * ∑' k : ℕ, l8_f r L N k at hμ
  have hY := l2_YTL_pos
  have hh := l2_h2_pos
  have hr1 : (1 : ℝ) ≤ r := by exact_mod_cast hr
  have hsr : 1 ≤ √(r : ℝ) := by
    rw [show (1 : ℝ) = √1 by simp]
    exact Real.sqrt_le_sqrt hr1
  have hsr0 : 0 < √(r : ℝ) := by linarith
  have h2r : 2 / √(r : ℝ) ≤ 2 := by
    rw [div_le_iff₀ hsr0]; linarith
  have hSnn : 0 ≤ ∑' k : ℕ, l8_f r L N k := tsum_nonneg (l8_f_nonneg r L N)
  have h2S : (2 / √(r : ℝ)) * ∑' k : ℕ, l8_f r L N k ≤ 2 * ∑' k : ℕ, l8_f r L N k :=
    mul_le_mul_of_nonneg_right h2r hSnn
  by_cases hfar : 32 < L ∨ 32 < N
  · exfalso
    rcases hfar with hL32 | hN32
    · -- far `L`
      have hw : (0 : ℝ) ≤ w2 := by unfold w2; norm_num
      have hC : 0 ≤ w2 * YTL / (L : ℝ) ^ 2 := by positivity
      have hS : ∑' k : ℕ, l8_f r L N k ≤ (w2 * YTL / (L : ℝ) ^ 2) * 3 := by
        refine Real.tsum_le_of_sum_range_le (l8_f_nonneg r L N) (fun n => ?_)
        calc ∑ k ∈ range n, l8_f r L N k
            ≤ ∑ k ∈ range n, (w2 * YTL / (L : ℝ) ^ 2) * (√((k : ℝ) + 1) / ((k : ℝ) + 1) ^ 2) :=
              sum_le_sum (fun k _ => (l8_f_le_g r L N k).trans (l8_g_farL hL hN k))
          _ = _ * ∑ k ∈ range n, √((k : ℝ) + 1) / ((k : ℝ) + 1) ^ 2 := by rw [mul_sum]
          _ ≤ _ := mul_le_mul_of_nonneg_left (l8_ser_three n) hC
      have h33 : (33 : ℝ) ≤ L := by exact_mod_cast (show 33 ≤ L by omega)
      have hCL : w2 * YTL / (L : ℝ) ^ 2 ≤ w2 * YTL / 33 ^ 2 :=
        div_le_div_of_nonneg_left (by positivity) (by norm_num) (by nlinarith)
      have e : 2 * w2 * YTL * 3 / 33 ^ 2 = 6 * (w2 * YTL / 33 ^ 2) := by ring
      rw [e] at hfarL
      linarith
    · -- far `N`
      have hC : 0 ≤ YTL / (π ^ 2 * h2 * (N : ℝ) ^ 2) := by positivity
      have hS : ∑' k : ℕ, l8_f r L N k ≤ (YTL / (π ^ 2 * h2 * (N : ℝ) ^ 2)) * (5 / 4) := by
        refine Real.tsum_le_of_sum_range_le (l8_f_nonneg r L N) (fun n => ?_)
        calc ∑ k ∈ range n, l8_f r L N k
            ≤ ∑ k ∈ range n, (YTL / (π ^ 2 * h2 * (N : ℝ) ^ 2)) * (1 / ((k : ℝ) + 1) ^ 3) :=
              sum_le_sum (fun k _ => (l8_f_le_g r L N k).trans (l8_g_farN hL hN k))
          _ = _ * ∑ k ∈ range n, 1 / ((k : ℝ) + 1) ^ 3 := by rw [mul_sum]
          _ ≤ _ := mul_le_mul_of_nonneg_left (l8_ser_cube n) hC
      have h33 : (33 : ℝ) ≤ N := by exact_mod_cast (show 33 ≤ N by omega)
      have hCN : YTL / (π ^ 2 * h2 * (N : ℝ) ^ 2) ≤ YTL / (π ^ 2 * h2 * 33 ^ 2) := by
        apply div_le_div_of_nonneg_left hY.le (by positivity)
        have : (0 : ℝ) < π ^ 2 * h2 := by positivity
        exact mul_le_mul_of_nonneg_left (by nlinarith : (33 : ℝ) ^ 2 ≤ (N : ℝ) ^ 2) this.le
      have hD : 0 ≤ YTL / (π ^ 2 * h2 * 33 ^ 2) := by positivity
      have e : 2 * YTL * (7 / 5) / (π ^ 2 * h2 * 33 ^ 2) = (14 / 5) * (YTL / (π ^ 2 * h2 * 33 ^ 2)) := by
        ring
      rw [e] at hfarN
      linarith
  · push_neg at hfar
    obtain ⟨hL32, hN32⟩ := hfar
    have hd := hdirs L N hL hL32 hN hN32 hcop
    rw [l8_capOf_eq]
    exact l8_dir_case _ hL hN hr hμ hd.1 hd.2

end F12S.R9
