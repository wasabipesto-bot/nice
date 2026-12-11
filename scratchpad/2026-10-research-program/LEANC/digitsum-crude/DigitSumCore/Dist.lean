import DigitSumCore.Basic

/-!
# The distance to the nearest integer (BLUEPRINT §3.2; PROOF §0.1, A6, A10)

`WeylTop.distInt x = |x - round x|` is package A's.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

theorem distInt_neg (x : ℝ) : distInt (-x) = distInt x := sorry

theorem distInt_sub_int (x : ℝ) (z : ℤ) : distInt (x - z) = distInt x := sorry

theorem distInt_le_abs (x : ℝ) : distInt x ≤ |x| := by
  simpa using distInt_le x 0

theorem distInt_add_le (x y : ℝ) : distInt (x + y) ≤ distInt x + distInt y := sorry

theorem distInt_ge_sub (x y : ℝ) : distInt x - |y| ≤ distInt (x + y) := sorry

theorem distInt_eq_abs (x : ℝ) (n : ℤ) (h : |x - n| ≤ 1 / 2) : distInt x = |x - n| := sorry

/-- (A10) a non-integer with denominator dividing `q` is at distance `≥ 1/q` from the integers -/
theorem distInt_rat_ge (x : ℝ) (q : ℕ) (hq : 0 < q) (hx : ∃ n : ℤ, x * q = n)
    (hnot : ¬ ∃ z : ℤ, x = z) : 1 / (q : ℝ) ≤ distInt x := sorry

/-- (A6) the geometric sum -/
theorem norm_geom_ee_le (t : ℝ) (k : ℕ) (ht : 0 < distInt t) :
    ‖∑ a ∈ range k, ee (-(a : ℝ) * t)‖ ≤ 1 / (2 * distInt t) := sorry

end DigitSum
