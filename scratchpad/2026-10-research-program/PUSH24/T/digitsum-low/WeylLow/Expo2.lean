import Mathlib

/-!
# The exponents of Theorem A′ (BLUEPRINT-T §1.5; stage S2, milestone W3)

`lowExpo d = (a′_d, e′_d, c′_d, f′_d)`: `(0, 0, 0, 1)` at `d = 1`, `(3, 2, 13, 4)` at `d = 2`, and for
`d ≥ 3` the recursion of §1.5 (pattern of `WeylTop/Expo`). The new degree in the recursive case is
`d + 3`, so `d − 1 = d + 2`. `lowExpo 0` is a junk value.

The six step inequalities are named after the entries of the maxima they come from:
`f1`, `c1` (first entries), `ef1`, `ac1` (second entries, the small case `M < X₁′`),
`ef2`, `ac2` (third entries, the small case `M^(d−1) < X₂^(d−1)`).
-/

namespace WeylLow

/-- the exponents of Theorem A′ -/
def lowExpo : ℕ → ℕ × ℕ × ℕ × ℕ
  | 0 => (0, 0, 0, 1)
  | 1 => (0, 0, 0, 1)
  | 2 => (3, 2, 13, 4)
  | d + 3 =>
    let p := lowExpo (d + 2)
    let a := p.1
    let e := p.2.1
    let c := p.2.2.1
    let f := p.2.2.2
    let eD := 4 * e + 2
    let aD := 2 * a + 6 * e + 5 + Nat.clog 2 (d + 3)
    let fD := max (max (2 * f + 2 * e + 2) ((d + 3) * (2 * e + 2) - eD))
      (((d + 3) * (2 * f + 2 * e + 2)) ⌈/⌉ (d + 2) - eD)
    let cD := max (max (a + 3 * e + 3 * f + c + 5) ((d + 3) * (a + 3 * e + 4) - aD))
      (((d + 3) * (a + 3 * e + c + 3 * f + 6)) ⌈/⌉ (d + 2) - aD)
    (aD, eD, cD, fD)

/-- `a′_d` -/
def lowA (d : ℕ) : ℕ := (lowExpo d).1
/-- `e′_d` -/
def lowE (d : ℕ) : ℕ := (lowExpo d).2.1
/-- `c′_d` -/
def lowC (d : ℕ) : ℕ := (lowExpo d).2.2.1
/-- `f′_d` -/
def lowF (d : ℕ) : ℕ := (lowExpo d).2.2.2

/-- The table of §1.5 for `d ≤ 4`. -/
theorem lowExpo_table : lowExpo 2 = (3, 2, 13, 4) ∧ lowExpo 3 = (25, 10, 39, 14) ∧
    lowExpo 4 = (117, 42, 141, 50) := by
  refine ⟨rfl, ?_, ?_⟩ <;> decide

/-! ## The inequalities used in the step (degree `d + 3` from `d + 2`) -/

section step
variable (d : ℕ)

theorem lstep_f1 : 2 * lowF (d + 2) + 2 * lowE (d + 2) + 2 ≤ lowF (d + 3) := sorry

theorem lstep_c1 :
    lowA (d + 2) + 3 * lowE (d + 2) + 3 * lowF (d + 2) + lowC (d + 2) + 5 ≤ lowC (d + 3) := sorry

theorem lstep_ef1 : (d + 3) * (2 * lowE (d + 2) + 2) ≤ lowE (d + 3) + lowF (d + 3) := sorry

theorem lstep_ac1 :
    (d + 3) * (lowA (d + 2) + 3 * lowE (d + 2) + 4) ≤ lowA (d + 3) + lowC (d + 3) := sorry

theorem lstep_ef2 :
    (d + 3) * (2 * lowF (d + 2) + 2 * lowE (d + 2) + 2) ≤ (d + 2) * (lowE (d + 3) + lowF (d + 3)) :=
  sorry

theorem lstep_ac2 :
    (d + 3) * (lowA (d + 2) + 3 * lowE (d + 2) + lowC (d + 2) + 3 * lowF (d + 2) + 6) ≤
      (d + 2) * (lowA (d + 3) + lowC (d + 3)) := sorry

end step

/-- `f′_d ≥ d` for `d ≥ 2`. -/
theorem le_lowF (d : ℕ) (hd : 2 ≤ d) : d ≤ lowF d := sorry

/-- The four properties for `d ≥ 2` (`g′_d := 2e′_d + f′_d`). -/
theorem lowExpo_props (d : ℕ) (hd : 2 ≤ d) :
    5 ≤ 2 * lowE d + lowF d ∧ d ≤ lowF d ∧ lowE d ≤ lowF d ∧ lowA d ≤ lowC d + 1 := sorry

end WeylLow
