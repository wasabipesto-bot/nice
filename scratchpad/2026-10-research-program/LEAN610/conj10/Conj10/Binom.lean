import Mathlib

/-!
# `Conj10.Binom`: the binomial point probability without Wallis (BLUEPRINT-10 §6.9; Lemmas 8.1, 8.2; D8)

Milestone T4. Proved: `central_sq` (S0, from the scratch package).
-/

set_option linter.unusedVariables false

namespace Conj10

/-- D8 (a): `C(2m, m)²·4m ≥ 16ᵐ` -/
theorem central_sq (m : ℕ) (hm : 1 ≤ m) : 16 ^ m ≤ ((2 * m).choose m) ^ 2 * (4 * m) := by
  induction m, hm using Nat.le_induction with
  | base => decide
  | succ m hm ih =>
    have h := Nat.succ_mul_centralBinom_succ m
    rw [Nat.centralBinom_eq_two_mul_choose, Nat.centralBinom_eq_two_mul_choose] at h
    set c := (2 * m).choose m with hc
    set c' := (2 * (m + 1)).choose (m + 1) with hc'
    have h1 : (m + 1) * (c' ^ 2 * (4 * (m + 1))) = 4 * ((m + 1) * c') ^ 2 := by ring
    have h2 : 4 * ((m + 1) * c') ^ 2 = 16 * (2 * m + 1) ^ 2 * c ^ 2 := by rw [h]; ring
    have h3 : 16 * (4 * m * (m + 1)) * c ^ 2 ≤ 16 * (2 * m + 1) ^ 2 * c ^ 2 := by
      apply Nat.mul_le_mul_right; nlinarith
    have h4 : (m + 1) * 16 ^ (m + 1) ≤ 16 * (4 * m * (m + 1)) * c ^ 2 := by
      calc (m + 1) * 16 ^ (m + 1) = 16 * (m + 1) * 16 ^ m := by ring
        _ ≤ 16 * (m + 1) * (c ^ 2 * (4 * m)) := Nat.mul_le_mul_left _ ih
        _ = 16 * (4 * m * (m + 1)) * c ^ 2 := by ring
    exact Nat.le_of_mul_le_mul_left (by rw [h1, h2]; exact h4.trans h3) (by omega)


theorem choose_ratio (m y : ℕ) (hy : y ^ 2 ≤ m) :
    ((2 * m).choose m : ℤ) * ((m : ℤ) - (y : ℤ) ^ 2) ≤ ((2 * m).choose (m + y) : ℤ) * m := by
  sorry

theorem choose_near_central {m x d : ℕ} (hm : 1 ≤ m) (hd : 2 * d ^ 2 ≤ m) (h1 : m ≤ x + d)
    (h2 : x ≤ m + d) : (4 : ℝ) ^ m / (4 * Real.sqrt m) ≤ ((2 * m).choose x : ℝ) := by
  sorry

end Conj10
