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

/-! ## The recursion, component by component -/

theorem lowE_succ (d : ℕ) : lowE (d + 3) = 4 * lowE (d + 2) + 2 := rfl

theorem lowA_succ (d : ℕ) :
    lowA (d + 3) = 2 * lowA (d + 2) + 6 * lowE (d + 2) + 5 + Nat.clog 2 (d + 3) := rfl

theorem lowF_succ (d : ℕ) :
    lowF (d + 3) = max (max (2 * lowF (d + 2) + 2 * lowE (d + 2) + 2)
        ((d + 3) * (2 * lowE (d + 2) + 2) - lowE (d + 3)))
      (((d + 3) * (2 * lowF (d + 2) + 2 * lowE (d + 2) + 2)) ⌈/⌉ (d + 2) - lowE (d + 3)) := rfl

theorem lowC_succ (d : ℕ) :
    lowC (d + 3) = max (max (lowA (d + 2) + 3 * lowE (d + 2) + 3 * lowF (d + 2) + lowC (d + 2) + 5)
        ((d + 3) * (lowA (d + 2) + 3 * lowE (d + 2) + 4) - lowA (d + 3)))
      (((d + 3) * (lowA (d + 2) + 3 * lowE (d + 2) + lowC (d + 2) + 3 * lowF (d + 2) + 6)) ⌈/⌉ (d + 2)
        - lowA (d + 3)) := rfl

/-! ## The inequalities used in the step (degree `d + 3` from `d + 2`) -/

section step
variable (d : ℕ)

theorem lstep_f1 : 2 * lowF (d + 2) + 2 * lowE (d + 2) + 2 ≤ lowF (d + 3) := by
  rw [lowF_succ]; omega

theorem lstep_c1 :
    lowA (d + 2) + 3 * lowE (d + 2) + 3 * lowF (d + 2) + lowC (d + 2) + 5 ≤ lowC (d + 3) := by
  rw [lowC_succ]; omega

theorem lstep_ef1 : (d + 3) * (2 * lowE (d + 2) + 2) ≤ lowE (d + 3) + lowF (d + 3) := by
  have := lowF_succ d; omega

theorem lstep_ac1 :
    (d + 3) * (lowA (d + 2) + 3 * lowE (d + 2) + 4) ≤ lowA (d + 3) + lowC (d + 3) := by
  have := lowC_succ d; omega

theorem lstep_ef2 :
    (d + 3) * (2 * lowF (d + 2) + 2 * lowE (d + 2) + 2) ≤ (d + 2) * (lowE (d + 3) + lowF (d + 3)) := by
  have h1 := le_smul_ceilDiv (a := d + 2) (b := (d + 3) * (2 * lowF (d + 2) + 2 * lowE (d + 2) + 2))
    (by omega)
  rw [smul_eq_mul] at h1
  have h2 : ((d + 3) * (2 * lowF (d + 2) + 2 * lowE (d + 2) + 2)) ⌈/⌉ (d + 2) ≤
      lowE (d + 3) + lowF (d + 3) := by
    have := lowF_succ d; omega
  exact h1.trans (Nat.mul_le_mul_left _ h2)

theorem lstep_ac2 :
    (d + 3) * (lowA (d + 2) + 3 * lowE (d + 2) + lowC (d + 2) + 3 * lowF (d + 2) + 6) ≤
      (d + 2) * (lowA (d + 3) + lowC (d + 3)) := by
  have h1 := le_smul_ceilDiv (a := d + 2)
    (b := (d + 3) * (lowA (d + 2) + 3 * lowE (d + 2) + lowC (d + 2) + 3 * lowF (d + 2) + 6)) (by omega)
  rw [smul_eq_mul] at h1
  have h2 : ((d + 3) * (lowA (d + 2) + 3 * lowE (d + 2) + lowC (d + 2) + 3 * lowF (d + 2) + 6)) ⌈/⌉
      (d + 2) ≤ lowA (d + 3) + lowC (d + 3) := by
    have := lowC_succ d; omega
  exact h1.trans (Nat.mul_le_mul_left _ h2)

end step

/-- `f′_d ≥ d` for `d ≥ 2`, from the recursion alone (`f′_{d+3} ≥ 2f′_{d+2} + 2`). -/
theorem le_lowF (d : ℕ) (hd : 2 ≤ d) : d ≤ lowF d := by
  induction d, hd using Nat.le_induction with
  | base => decide
  | succ n hn ih =>
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 2 := ⟨n - 2, by omega⟩
    have := lstep_f1 m
    show m + 3 ≤ lowF (m + 3)
    omega

/-- `e′_d ≤ f′_d` for `d ≥ 2` (`e′_{d+3} = 4e + 2 ≤ 2f + 2e + 2`). -/
theorem lowE_le_lowF (d : ℕ) (hd : 2 ≤ d) : lowE d ≤ lowF d := by
  induction d, hd using Nat.le_induction with
  | base => decide
  | succ n hn ih =>
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 2 := ⟨n - 2, by omega⟩
    have h1 := lstep_f1 m
    have h2 := lowE_succ m
    show lowE (m + 3) ≤ lowF (m + 3)
    omega

/-- `6 ≤ e′_d + f′_d` for `d ≥ 2` (the fact `6 ≤ gD d` of stage 3; CHECK.md gap 2: `e + f ≥ 6`). -/
theorem six_le_lowE_add_lowF (d : ℕ) (hd : 2 ≤ d) : 6 ≤ lowE d + lowF d := by
  obtain ⟨m, rfl⟩ : ∃ m, d = m + 2 := ⟨d - 2, by omega⟩
  rcases m with _ | m
  · decide
  · have h1 := lstep_f1 m
    have h2 := le_lowF (m + 2) (by omega)
    show 6 ≤ lowE (m + 3) + lowF (m + 3)
    omega

/-- `a′_d ≤ c′_d + 1` for `d ≥ 2`: the table at `d = 2, 3`, the second entry of `c′_d` from `d = 4`. -/
theorem lowA_le_lowC (d : ℕ) (hd : 2 ≤ d) : lowA d ≤ lowC d + 1 := by
  obtain ⟨m, rfl⟩ : ∃ m, d = m + 2 := ⟨d - 2, by omega⟩
  rcases m with _ | m
  · decide
  rcases m with _ | m
  · decide
  -- degree `m + 4 = (m + 1) + 3`
  have hac := lstep_ac1 (m + 1)
  have hA := lowA_succ (m + 1)
  have hlog : Nat.clog 2 (m + 1 + 3) ≤ m + 3 :=
    Nat.clog_le_of_le_pow (by have := Nat.lt_two_pow_self (n := m + 3); omega)
  set X := lowA (m + 1 + 2) + 3 * lowE (m + 1 + 2) + 4 with hX
  have hmul : 4 * X + 4 * m ≤ (m + 1 + 3) * X := by
    have : 4 * m ≤ m * X := by
      rw [mul_comm 4 m]; exact Nat.mul_le_mul_left m (show 4 ≤ X by omega)
    nlinarith
  show lowA (m + 1 + 3) ≤ lowC (m + 1 + 3) + 1
  omega

/-- The four properties for `d ≥ 2` (`g′_d := 2e′_d + f′_d`). -/
theorem lowExpo_props (d : ℕ) (hd : 2 ≤ d) :
    5 ≤ 2 * lowE d + lowF d ∧ d ≤ lowF d ∧ lowE d ≤ lowF d ∧ lowA d ≤ lowC d + 1 := by
  have h1 := six_le_lowE_add_lowF d hd
  have h2 := lowE_le_lowF d hd
  exact ⟨by omega, le_lowF d hd, h2, lowA_le_lowC d hd⟩

end WeylLow
