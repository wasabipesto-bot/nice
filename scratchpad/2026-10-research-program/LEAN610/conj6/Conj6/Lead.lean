import Conj6.Params

/-!
# `Conj6.Lead`: roots with one leading digit (BLUEPRINT-6 §4 D1, §5.1; replaces PROOF Lemma 1.1, Cor. 1.2)

Milestone S6. Imports `Conj6.Params` for `LL` (the blueprint allows a local definition or the import).
Proved at S6 as in §4 D1: helper `lead_reduce` (the reduction to (R)), then the four cases of `(b + 3) % 5`
with `r = Nat.sqrt b ≥ 8` (BLUEPRINT-6-CHECK J1: the table needs r ≥ 5 and r ≥ 8).
-/

set_option linter.unusedVariables false

namespace Conj6

/-- the reduction of D1 to the inequalities (R) on the leading digit (helper for `lead_ok`) -/
theorem lead_reduce {b c m f₂ f₃ : ℕ} (R1 : b ^ f₂ ≤ c ^ 2) (R2 : (c + 1) ^ 2 ≤ b ^ (f₂ + 1))
    (R3 : b ^ f₃ ≤ c ^ 3) (R4 : (c + 1) ^ 3 ≤ b ^ (f₃ + 1)) (n : ℕ) (h1 : c * b ^ m ≤ n)
    (h2 : n < (c + 1) * b ^ m) :
    b ^ (2 * m + f₂ + 1) ≤ b * n ^ 2 ∧ n ^ 2 < b ^ (2 * m + f₂ + 1) ∧
      b ^ (3 * m + f₃ + 1) ≤ b * n ^ 3 ∧ n ^ 3 < b ^ (3 * m + f₃ + 1) := by
  have e2 : b ^ (2 * m + f₂ + 1) = b * (b ^ f₂ * (b ^ m) ^ 2) := by ring
  have e2' : b ^ (2 * m + f₂ + 1) = b ^ (f₂ + 1) * (b ^ m) ^ 2 := by ring
  have e3 : b ^ (3 * m + f₃ + 1) = b * (b ^ f₃ * (b ^ m) ^ 3) := by ring
  have e3' : b ^ (3 * m + f₃ + 1) = b ^ (f₃ + 1) * (b ^ m) ^ 3 := by ring
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [e2]
    apply Nat.mul_le_mul_left
    calc b ^ f₂ * (b ^ m) ^ 2 ≤ c ^ 2 * (b ^ m) ^ 2 := Nat.mul_le_mul_right _ R1
      _ = (c * b ^ m) ^ 2 := by ring
      _ ≤ n ^ 2 := Nat.pow_le_pow_left h1 2
  · rw [e2']
    calc n ^ 2 < ((c + 1) * b ^ m) ^ 2 := Nat.pow_lt_pow_left h2 (by norm_num)
      _ = (c + 1) ^ 2 * (b ^ m) ^ 2 := by ring
      _ ≤ _ := Nat.mul_le_mul_right _ R2
  · rw [e3]
    apply Nat.mul_le_mul_left
    calc b ^ f₃ * (b ^ m) ^ 3 ≤ c ^ 3 * (b ^ m) ^ 3 := Nat.mul_le_mul_right _ R3
      _ = (c * b ^ m) ^ 3 := by ring
      _ ≤ n ^ 3 := Nat.pow_le_pow_left h1 3
  · rw [e3']
    calc n ^ 3 < ((c + 1) * b ^ m) ^ 3 := Nat.pow_lt_pow_left h2 (by norm_num)
      _ = (c + 1) ^ 3 * (b ^ m) ^ 3 := by ring
      _ ≤ _ := Nat.mul_le_mul_right _ R4

/-- the leading digit `c₀` and the lengths `ℓ₂ + ℓ₃ = b` of every root `c₀ · b^(L-1) ≤ n < (c₀+1) · b^(L-1)` -/
theorem lead_ok {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    ∃ c₀ ℓ₂ ℓ₃ : ℕ, ℓ₂ + ℓ₃ = b ∧ 1 ≤ c₀ ∧ c₀ < b ∧ 2 * LL b - 1 ≤ ℓ₂ ∧ 3 * LL b - 2 ≤ ℓ₃ ∧
      ∀ n : ℕ, c₀ * b ^ (LL b - 1) ≤ n → n < (c₀ + 1) * b ^ (LL b - 1) →
        b ^ ℓ₂ ≤ b * n ^ 2 ∧ n ^ 2 < b ^ ℓ₂ ∧ b ^ ℓ₃ ≤ b * n ^ 3 ∧ n ^ 3 < b ^ ℓ₃ := by
  have hb81 : 81 ≤ b := le_trans (by norm_num) hb
  obtain ⟨r, hr1, hr2⟩ : ∃ r, r * r ≤ b ∧ b < (r + 1) * (r + 1) :=
    ⟨Nat.sqrt b, Nat.sqrt_le b, Nat.lt_succ_sqrt b⟩
  have hr8 : 8 ≤ r := by
    by_contra h
    have : r + 1 ≤ 8 := by omega
    have : (r + 1) * (r + 1) ≤ 8 * 8 := Nat.mul_le_mul this this
    omega
  unfold LL
  have ht : (b + 3) % 5 = 0 ∨ (b + 3) % 5 = 1 ∨ (b + 3) % 5 = 2 ∨ (b + 3) % 5 = 3 := by omega
  rcases ht with ht | ht | ht | ht
  · -- t = 0: c₀ = 1
    refine ⟨1, 2 * ((b + 3) / 5 - 1) + 0 + 1, 3 * ((b + 3) / 5 - 1) + 0 + 1, by omega, le_rfl,
      by omega, by omega, by omega, fun n h1 h2 =>
        lead_reduce (m := (b + 3) / 5 - 1) (f₂ := 0) (f₃ := 0) ?_ ?_ ?_ ?_ n h1 h2⟩ <;> norm_num <;>
      omega
  · -- t = 1: c₀ = r - 1
    obtain ⟨q, rfl⟩ : ∃ q, r = q + 1 := ⟨r - 1, by omega⟩
    refine ⟨q, 2 * ((b + 3) / 5 - 1) + 0 + 1, 3 * ((b + 3) / 5 - 1) + 1 + 1, by omega, by omega,
      by nlinarith, by omega, by omega, fun n h1 h2 =>
      lead_reduce (m := (b + 3) / 5 - 1) (f₂ := 0) (f₃ := 1) ?_ ?_ ?_ ?_ n h1 h2⟩
    · simp only [pow_zero]; nlinarith
    · simp only [zero_add, pow_one]; nlinarith
    · simp only [pow_one]; nlinarith
    · have hq : q + 1 ≤ b := by nlinarith
      calc (q + 1) ^ 3 = (q + 1) * ((q + 1) * (q + 1)) := by ring
        _ ≤ b * b := Nat.mul_le_mul hq hr1
        _ = b ^ (1 + 1) := by ring
  · -- t = 2: c₀ = r + 1
    refine ⟨r + 1, 2 * ((b + 3) / 5 - 1) + 1 + 1, 3 * ((b + 3) / 5 - 1) + 1 + 1, by omega, by omega,
      by nlinarith, by omega, by omega, fun n h1 h2 =>
      lead_reduce (m := (b + 3) / 5 - 1) (f₂ := 1) (f₃ := 1) ?_ ?_ ?_ ?_ n h1 h2⟩
    · simp only [pow_one]; nlinarith
    · have : r + 1 + 1 ≤ b := by nlinarith
      exact Nat.pow_le_pow_left this 2
    · simp only [pow_one]; nlinarith
    · have h2r : r + 1 + 1 ≤ 2 * r := by omega
      calc (r + 1 + 1) ^ 3 ≤ (2 * r) ^ 3 := Nat.pow_le_pow_left h2r 3
        _ = 8 * r * (r * r) := by ring
        _ ≤ (r * r) * (r * r) := Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ hr8)
        _ ≤ b * b := Nat.mul_le_mul hr1 hr1
        _ = b ^ (1 + 1) := by ring
  · -- t = 3: c₀ = b - 1
    obtain ⟨c, rfl⟩ : ∃ c, b = c + 1 := ⟨b - 1, by omega⟩
    refine ⟨c, 2 * ((c + 1 + 3) / 5 - 1) + 1 + 1, 3 * ((c + 1 + 3) / 5 - 1) + 2 + 1, by omega,
      by omega, by omega, by omega, by omega, fun n h1 h2 =>
      lead_reduce (m := (c + 1 + 3) / 5 - 1) (f₂ := 1) (f₃ := 2) ?_ ?_ ?_ ?_ n h1 h2⟩
    · simp only [pow_one]; nlinarith
    · exact le_refl _
    · nlinarith
    · exact le_refl _


end Conj6
