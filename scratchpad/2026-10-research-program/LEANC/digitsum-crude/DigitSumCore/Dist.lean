import DigitSumCore.Basic

/-!
# The distance to the nearest integer (BLUEPRINT §3.2; PROOF §0.1, A6, A10)

`WeylTop.distInt x = |x - round x|` is package A's.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

theorem distInt_neg (x : ℝ) : distInt (-x) = distInt x := by
  apply le_antisymm
  · have := distInt_le (-x) (-round x)
    rw [show -x - ((-round x : ℤ) : ℝ) = -(x - round x) by push_cast; ring, abs_neg] at this
    exact this
  · have := distInt_le x (-round (-x))
    rw [show x - ((-round (-x) : ℤ) : ℝ) = -(-x - round (-x)) by push_cast; ring, abs_neg] at this
    exact this

theorem distInt_sub_int (x : ℝ) (z : ℤ) : distInt (x - z) = distInt x := by
  have := distInt_add_int (x - z) z
  rw [sub_add_cancel] at this
  exact this.symm

theorem distInt_le_abs (x : ℝ) : distInt x ≤ |x| := by
  simpa using distInt_le x 0

theorem distInt_add_le (x y : ℝ) : distInt (x + y) ≤ distInt x + distInt y := by
  have h := distInt_le (x + y) (round x + round y)
  rw [show x + y - ((round x + round y : ℤ) : ℝ) = (x - round x) + (y - round y) by push_cast; ring] at h
  exact h.trans (abs_add_le _ _)

theorem distInt_ge_sub (x y : ℝ) : distInt x - |y| ≤ distInt (x + y) := by
  have h := distInt_add_le (x + y) (-y)
  rw [add_neg_cancel_right] at h
  have := distInt_le_abs (-y)
  rw [abs_neg] at this
  linarith

theorem distInt_eq_abs (x : ℝ) (n : ℤ) (h : |x - n| ≤ 1 / 2) : distInt x = |x - n| := by
  apply le_antisymm (distInt_le x n)
  by_cases hr : round x = n
  · unfold distInt; rw [hr]
  · have h1 : (1 : ℝ) ≤ |((round x - n : ℤ) : ℝ)| := by
      rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs (sub_ne_zero.mpr hr)
    have h2 : ((round x - n : ℤ) : ℝ) = (x - n) - (x - round x) := by push_cast; ring
    rw [h2] at h1
    have h3 := abs_sub (x - n) (x - round x)
    have : distInt x = |x - round x| := rfl
    linarith

/-- (A10) a non-integer with denominator dividing `q` is at distance `≥ 1/q` from the integers -/
theorem distInt_rat_ge (x : ℝ) (q : ℕ) (hq : 0 < q) (hx : ∃ n : ℤ, x * q = n)
    (hnot : ¬ ∃ z : ℤ, x = z) : 1 / (q : ℝ) ≤ distInt x := by
  obtain ⟨n, hn⟩ := hx
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have hne : n - round x * (q : ℤ) ≠ 0 := by
    intro h0
    apply hnot
    refine ⟨round x, ?_⟩
    have : (n : ℝ) = round x * q := by exact_mod_cast sub_eq_zero.mp h0
    rw [← hn] at this
    exact mul_right_cancel₀ hq'.ne' this
  have h1 : (1 : ℝ) ≤ |((n - round x * (q : ℤ) : ℤ) : ℝ)| := by
    rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hne
  have h2 : ((n - round x * (q : ℤ) : ℤ) : ℝ) = (x - round x) * q := by push_cast; rw [← hn]; ring
  rw [h2, abs_mul, abs_of_pos hq'] at h1
  rw [div_le_iff₀ hq']
  exact h1

/-- (A6) the geometric sum -/
theorem norm_geom_ee_le (t : ℝ) (k : ℕ) (ht : 0 < distInt t) :
    ‖∑ a ∈ range k, ee (-(a : ℝ) * t)‖ ≤ 1 / (2 * distInt t) := by
  have hpow : ∀ a : ℕ, ee (-(a : ℝ) * t) = ee (-t) ^ a := by
    intro a
    induction a with
    | zero => simp [ee]
    | succ a ih =>
      rw [pow_succ, ← ih, ← ee_add]; congr 1; push_cast; ring
  simp_rw [hpow]
  have hz : 4 * distInt t ≤ ‖ee (-t) - 1‖ := by
    have := four_distInt_le_norm_ee_sub_one (-t); rwa [distInt_neg] at this
  have hne : ee (-t) ≠ 1 := by
    intro h; rw [h, sub_self, norm_zero] at hz; linarith
  rw [geom_sum_eq hne, norm_div]
  have hnum : ‖ee (-t) ^ k - 1‖ ≤ 2 := by
    refine (norm_sub_le _ _).trans ?_
    rw [norm_pow, norm_ee, one_pow, norm_one]; norm_num
  have hpos : 0 < ‖ee (-t) - 1‖ := by linarith
  rw [div_le_div_iff₀ hpos (by linarith)]
  nlinarith [norm_nonneg (ee (-t) ^ k - 1)]

end DigitSum
