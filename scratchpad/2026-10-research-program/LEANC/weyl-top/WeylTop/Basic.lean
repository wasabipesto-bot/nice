import Mathlib

/-!
# Basic notions: `‖x‖` (distance to the nearest integer), `e(x)`, Dirichlet, counting integers

PROOF.md §0.1 and Lemma 1.1.
-/

open Finset

namespace WeylTop

/-- distance of a real number to the nearest integer, `‖x‖` of PROOF.md -/
noncomputable def distInt (x : ℝ) : ℝ := |x - round x|

/-- `e(x) = exp(2πix)` -/
noncomputable def ee (x : ℝ) : ℂ := Complex.exp (2 * Real.pi * Complex.I * (x : ℂ))

/-! ## `distInt` -/

theorem distInt_nonneg (x : ℝ) : 0 ≤ distInt x := abs_nonneg _

theorem distInt_le_half (x : ℝ) : distInt x ≤ 1 / 2 := abs_sub_round x

theorem distInt_le (x : ℝ) (z : ℤ) : distInt x ≤ |x - z| := round_le x z

theorem distInt_add_int (x : ℝ) (z : ℤ) : distInt (x + z) = distInt x := by
  unfold distInt
  rw [round_add_intCast]
  push_cast
  ring_nf

theorem distInt_intCast (z : ℤ) : distInt z = 0 := by
  have h := distInt_le (z : ℝ) z
  simp only [sub_self, abs_zero] at h
  exact le_antisymm h (distInt_nonneg _)

/-! ## `e(x)` -/

theorem ee_eq (x : ℝ) : ee x = Complex.exp (Complex.I * ((2 * Real.pi * x : ℝ) : ℂ)) := by
  unfold ee; congr 1; push_cast; ring

theorem norm_ee (x : ℝ) : ‖ee x‖ = 1 := by
  sorry

theorem ee_mul_conj (x y : ℝ) : ee x * (starRingEnd ℂ) (ee y) = ee (x - y) := by
  sorry

theorem ee_add (x y : ℝ) : ee (x + y) = ee x * ee y := by
  unfold ee; rw [← Complex.exp_add]; congr 1; push_cast; ring

/-- `4‖x‖ ≤ |e(x) − 1|` (the chord bound; `|e(x) − 1| = 2|sin πx|` and Jordan's inequality) -/
theorem four_distInt_le_norm_ee_sub_one (x : ℝ) : 4 * distInt x ≤ ‖ee x - 1‖ := by
  sorry

/-! ## Lemma 1.1 (Dirichlet), from Mathlib -/

/-- Lemma 1.1: for real `γ` and `N ≥ 1` some integer `1 ≤ Q ≤ N` has `‖Qγ‖ ≤ 1/(N+1)`. -/
theorem dirichlet (γ : ℝ) (N : ℕ) (hN : 1 ≤ N) :
    ∃ Q : ℕ, 1 ≤ Q ∧ Q ≤ N ∧ distInt (Q * γ) ≤ 1 / (N + 1) := by
  sorry

/-! ## Counting integers in an interval -/

/-- A finite set of integers within distance `r` of a real `c` has at most `2r + 1` elements. -/
theorem card_int_le (s : Finset ℤ) (c r : ℝ) (hr : 0 ≤ r) (h : ∀ z ∈ s, |(z : ℝ) - c| ≤ r) :
    (s.card : ℝ) ≤ 2 * r + 1 := by
  sorry

/-- The same for natural numbers. -/
theorem card_nat_le (s : Finset ℕ) (c r : ℝ) (hr : 0 ≤ r) (h : ∀ u ∈ s, |(u : ℝ) - c| ≤ r) :
    (s.card : ℝ) ≤ 2 * r + 1 := by
  sorry

/-- An arithmetic progression `x₀ + uν`, `0 ≤ u ≤ n`, `ν ≠ 0`, comes within `ε` of an integer for at
most `(|ν|n + 2ε + 1)(2ε/|ν| + 1)` values of `u` (the counting step of Lemma 1.2). -/
theorem card_ap_near_int (x₀ ν ε : ℝ) (hν : ν ≠ 0) (hε : 0 ≤ ε) (n : ℕ) :
    (((range (n + 1)).filter (fun u : ℕ => distInt (x₀ + u * ν) ≤ ε)).card : ℝ) ≤
      (|ν| * n + 2 * ε + 1) * (2 * ε / |ν| + 1) := by
  sorry

end WeylTop
