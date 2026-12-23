import R6Check69SoundC
import R6Split

/-!
# Round 6: the tail conjunct of N5 (`R6Check69SoundT`), builder B

`tail_core`: for an encoded row `r` with its two coefficient tables, ANY `Z₀ > 0` whose root certificates
`A1 ≥ D·Z₀^(−1/4)`, `V3 ≥ D·(32³/(4Z₀²))^(1/6)` hold, and the checker's `qle (tailU tx ty r) (tailUb, D)`:
`∀ Z R, Z₀ ≤ Z → IsCoprime R Z → outEx (decP r) Z₀ I₀ Z R ≤ tailUb/D`. Z₀ enters only through `0 < Z₀` and the two
certificates (so the scale M does not matter: round 7 uses it with `Z0M Mc r`). `tail_sound` (builder D's goals
section) is the corollary with `Z₀ = (decode pp r).Z₀`.
Ingredients: F2 `out_le` (`R6Split`), T2 `coef_abs_le`, `int_tail`, `tele_sum` (`R6Trap`), the table facts
`TailTab` (builder D's extension of `TabFacts`, stated as he wrote it; a hypothesis here), `sqOK`.
-/

set_option linter.unusedVariables false
set_option linter.unusedTactic false

namespace F12S.R6.C69

open Real Finset F12S F12S.R6 F12S.R6.Enc

/-- the table facts the tail needs (builder D's new fields of `TabFacts`, goals section of `NOTES-D.md`;
list access with `!` so that no index proof is needed) -/
structure TailTab (sq : List ℕ) (t : Tab69) : Prop where
  len : t.xs.length = 4096
  col : ∀ i (hi : i < t.xs.length),
    |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) ((1 + i : ℕ) : ℤ)| ≤ (t.xs[i] : ℝ) / (D : ℕ)
  sxq : t.sxq = (List.zipWith (· * ·) t.xs sq).sum
  sx33 : t.sx33 = (t.xs.drop 32).sum
  sx : t.sx = t.xs.sum
  bmlen : t.bm.length = 127
  bmslen : t.bms.length = 127
  bm : ∀ b j, b < 127 → j < 32 → t.xs[32 + 32 * b + j]! ≤ t.bm[b]!
  bms : ∀ b j, b < 127 → j < 32 → t.xs[32 + 32 * b + j]! * sq[32 + 32 * b + j]! ≤ t.bms[b]!
  sbm : t.sbm = t.bm.sum
  sbms : t.sbms = t.bms.sum

/-! ## Elementary steps -/

theorem tl_Dpos : (0 : ℝ) < ((D : ℕ) : ℝ) := D_pos

theorem tl_step2 {x y : ℝ} (hx : 0 < x) (hxy : x < y) : 1 / y ^ 2 ≤ 1 / (y - x) * (1 / x - 1 / y) := by
  have hy : 0 < y := by linarith
  have e : 1 / (y - x) * (1 / x - 1 / y) = 1 / (x * y) := by
    field_simp [(by linarith : y - x ≠ 0)]; try ring
  rw [e]
  apply one_div_le_one_div_of_le (by positivity)
  nlinarith

theorem tl_step32 {x y : ℝ} (hx : 0 < x) (hxy : x < y) :
    1 / (y * Real.sqrt y) ≤ 2 / (y - x) * (1 / Real.sqrt x - 1 / Real.sqrt y) := by
  have hy : 0 < y := by linarith
  set a := Real.sqrt x with ha
  set b := Real.sqrt y with hb
  have ha0 : 0 < a := Real.sqrt_pos.mpr hx
  have hb0 : 0 < b := Real.sqrt_pos.mpr hy
  have ha2 : a ^ 2 = x := Real.sq_sqrt hx.le
  have hb2 : b ^ 2 = y := Real.sq_sqrt hy.le
  have hab : a < b := Real.sqrt_lt_sqrt hx.le hxy
  have e1 : y - x = (b - a) * (b + a) := by rw [← ha2, ← hb2]; ring
  have e2 : 2 / (y - x) * (1 / a - 1 / b) = 2 / (a * b * (a + b)) := by
    rw [e1]; field_simp [(by linarith : b - a ≠ 0)]; try ring
  rw [e2, ← hb2]
  have : 2 / (a * b * (a + b)) ≥ 2 / (b * b * (2 * b)) := by
    apply div_le_div_of_nonneg_left (by norm_num) (by positivity)
    have h1 : a * b ≤ b * b := by nlinarith
    have h2 : a + b ≤ 2 * b := by linarith
    calc a * b * (a + b) ≤ b * b * (a + b) := by nlinarith
      _ ≤ b * b * (2 * b) := by nlinarith
  calc 1 / (b ^ 2 * b) = 2 / (b * b * (2 * b)) := by field_simp; try ring
    _ ≤ _ := this

/-- the envelope of the coefficients -/
theorem tl_env {w h : ℝ} (hh : 0 < h) {n : ℤ} (hn : n ≠ 0) :
    |coef w h n| ≤ 1 / (π ^ 2 * h) * (1 / ((n.natAbs : ℕ) : ℝ) ^ 2) := by
  have := coef_abs_le (w := w) hh hn
  have e : ((n.natAbs : ℕ) : ℝ) ^ 2 = (n : ℝ) ^ 2 := by rw [Nat.cast_natAbs, Int.cast_abs, sq_abs]
  rw [e]; calc _ ≤ _ := this
    _ = _ := by field_simp

theorem tl_coef_natAbs (w h : ℝ) (n : ℤ) : |coef w h n| = |coef w h ((n.natAbs : ℕ) : ℤ)| := by
  rcases Int.natAbs_eq n with h1 | h1
  · rw [← h1]
  · conv_lhs => rw [h1]
    rw [coef_neg]

/-! ## The five bounds for one table (w = wn/wd, h = hn/hd) -/

section Bounds

variable {sq : List ℕ} {t : Tab69}

/-- `Σ_{j=1}^{4096} |coef j| ≤ sx/D` -/
theorem tl_sum1 (f : TailTab sq t) :
    ∑ j ∈ Icc (1 : ℕ) 4096, |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) (j : ℤ)| ≤ (t.sx : ℝ) / (D : ℕ) := by
  have := sum_le_list (fun j => |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) (j : ℤ)|) _ tl_Dpos t.xs 1
    (fun i hi => by have := f.col i hi; simpa [add_comm] using this)
  rw [f.len] at this
  rw [f.sx, show Icc (1 : ℕ) 4096 = Ico 1 (1 + 4096) from rfl]
  exact this

/-- `Σ_{j=1}^{4096} √j |coef j| ≤ sxq/D²` -/
theorem tl_sumq (f : TailTab sq t) (hsq : sqOK sq = true) :
    ∑ j ∈ Icc (1 : ℕ) 4096, Real.sqrt (j : ℝ) * |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) (j : ℤ)| ≤
      (t.sxq : ℝ) / ((D : ℕ) * (D : ℕ)) := by
  unfold sqOK at hsq
  simp only [Bool.and_eq_true, Nat.beq_eq] at hsq
  obtain ⟨hl, hs⟩ := hsq
  rw [lenN_eq] at hl
  have hlen : (List.zipWith (· * ·) t.xs sq).length = 4096 := by simp [f.len, hl]
  have := sum_le_list (fun j => Real.sqrt (j : ℝ) * |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) (j : ℤ)|)
    (((D : ℕ) : ℝ) * (D : ℕ)) (by have := tl_Dpos; positivity) (List.zipWith (· * ·) t.xs sq) 1 (fun i hi => by
      have hi' : i < 4096 := by rw [hlen] at hi; exact hi
      have hx := f.col i (by rw [f.len]; exact hi')
      have hs' := sqOKAux_sound sq 1 hs i (by rw [hl]; exact hi')
      rw [List.getElem_zipWith]
      rw [show ((t.xs[i] * sq[i] : ℕ) : ℝ) / (((D : ℕ) : ℝ) * (D : ℕ)) =
        ((sq[i] : ℝ) / (D : ℕ)) * ((t.xs[i] : ℝ) / (D : ℕ)) by push_cast; field_simp]
      exact mul_le_mul hs' hx (abs_nonneg _) (by positivity))
  rw [hlen] at this
  rw [f.sxq, show Icc (1 : ℕ) 4096 = Ico 1 (1 + 4096) from rfl]
  exact this

/-- `Σ_{j=33}^{4096} |coef j| ≤ sx33/D` -/
theorem tl_sum33 (f : TailTab sq t) :
    ∑ j ∈ Ico (33 : ℕ) (33 + 4064), |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) (j : ℤ)| ≤
      (t.sx33 : ℝ) / (D : ℕ) := by
  have hlen : (t.xs.drop 32).length = 4064 := by simp [f.len]
  have := sum_le_list (fun j => |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) (j : ℤ)|) _ tl_Dpos
    (t.xs.drop 32) 33 (fun i hi => by
      have hi' : i < 4064 := by rw [hlen] at hi; exact hi
      have hx := f.col (32 + i) (by rw [f.len]; omega)
      rw [List.getElem_drop]
      simpa [show 1 + (32 + i) = 33 + i by ring] using hx)
  rw [hlen] at this
  rw [f.sx33]; exact this

end Bounds

end F12S.R6.C69
