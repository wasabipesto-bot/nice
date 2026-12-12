import WeylLow
import DigitSumLow

/-! Auditor's file (not part of the package). Run in the audit checkout with `lake env lean Audit.lean`. -/

open DigitSum WeylLow

-- axioms of the twelve statements named in the audit brief
#print axioms DigitSum.low_B
#print axioms DigitSum.low_C_gen
#print axioms DigitSum.low_C_written
#print axioms DigitSum.low_C
#print axioms DigitSum.low_C_dy
#print axioms DigitSum.low_C_gen_dy
#print axioms WeylLow.invTopLow
#print axioms WeylLow.invTop_two
#print axioms WeylLow.vinogradov2
#print axioms WeylLow.lowExpo_props
#print axioms DigitSum.transfer_dy
#print axioms DigitSum.level_mass_dy
#print axioms DigitSum.low_B_dy

-- the statements as compiled
set_option pp.parens true in
#check @DigitSum.low_C_written
set_option pp.parens true in
#check @DigitSum.low_C
set_option pp.parens true in
#check @DigitSum.low_C_dy
#check @DigitSum.low_B
#check @DigitSum.low_C_gen
#check @DigitSum.low_C_gen_dy
#check @WeylLow.invTopLow
#check @WeylLow.invTop_two
#check @WeylLow.vinogradov2
#check @WeylLow.lowExpo_props
#check @DigitSum.transfer_dy
#check @DigitSum.level_mass_dy
#print DigitSum.lowParams
#print DigitSum.lowParamsD
#print DigitSum.gL
#print DigitSum.gD
#print DigitSum.gE
#print WeylTop.InvTop

-- the exponents g of the three stages
example : gE 2 = 10 ∧ gE 3 = 46 ∧ gE 4 = 218 := by decide
example : gL 2 = 8 ∧ gL 3 = 34 ∧ gL 4 = 134 := by decide
example : gD 2 = 6 ∧ gD 3 = 24 ∧ gD 4 = 92 := by decide
-- the separate hypotheses on b
example : 2 * lowA 2 + lowC 2 + 4 = 23 ∧ 2 * lowA 3 + lowC 3 + 4 = 93 ∧
    2 * lowA 4 + lowC 4 + 4 = 379 := by decide
example : 2 * WeylTop.expA 2 + WeylTop.expC 2 + 4 = 32 ∧ 2 * WeylTop.expA 3 + WeylTop.expC 3 + 4 = 140 ∧
    2 * WeylTop.expA 4 + WeylTop.expC 4 + 4 = 665 := by decide

-- one row of D from the Lean definition: stage 2, d = 2, k = 4, b = 2^59, a' = 0, κ₀ = 1, A = 1
example : (lowParams (lowE 2) (lowF 2) 4 (2 ^ 59) 0 1 1).D = 316 := by
  have h1 : lam (2 ^ 59) = 1 := lam_prime_pow Nat.prime_two (by norm_num)
  have hL : Nat.log 2 (2 ^ 59) = 59 := Nat.log_pow (by norm_num) 59
  have he : lowE 2 = 2 := rfl
  have hf : lowF 2 = 4 := rfl
  simp only [lowParams, h1, hL, he, hf, one_mul]
  norm_num

example : (lowParams (lowE 2) (lowF 2) 4 (2 ^ 59) 0 1 1).W = 2 * 316 + 17 * 59 * 28 * 60 := by
  have h1 : lam (2 ^ 59) = 1 := lam_prime_pow Nat.prime_two (by norm_num)
  have hL : Nat.log 2 (2 ^ 59) = 59 := Nat.log_pow (by norm_num) 59
  have he : lowE 2 = 2 := rfl
  have hf : lowF 2 = 4 := rfl
  simp only [lowParams, h1, hL, he, hf, one_mul]
  norm_num

-- stage 3, d = 2, k = 4, b = 2^40
example : (lowParamsD (lowE 2) (lowF 2) 4 (2 ^ 40) 0 1 1).D = 1119 := by
  have h1 : lam (2 ^ 40) = 1 := lam_prime_pow Nat.prime_two (by norm_num)
  have hL : Nat.log 2 (2 ^ 40) = 40 := Nat.log_pow (by norm_num) 40
  have he : lowE 2 = 2 := rfl
  have hf : lowF 2 = 4 := rfl
  simp only [lowParamsD, h1, hL, he, hf, one_mul]
  norm_num

-- the stage-2 threshold hypothesis holds at b = 2^59, k = 4, d = 2 (ln b = 40.89 ≥ 40.49)
example : (Real.log ((2 ^ 59 : ℕ) : ℝ) + 4) ^ (4 * gL 2) ≤ ((2 ^ 59 : ℕ) : ℝ) ^ (4 - 1) := by
  have hg : gL 2 = 8 := by decide
  have hc : ((2 ^ 59 : ℕ) : ℝ) = (2 : ℝ) ^ 59 := by rw [Nat.cast_pow, Nat.cast_ofNat]
  rw [hg, hc, Real.log_pow]
  have h2 := Real.log_two_lt_d9
  have h0 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hx : (59 : ℕ) * Real.log 2 + 4 ≤ 44.8957 := by push_cast; linarith
  calc ((59 : ℕ) * Real.log 2 + 4) ^ (4 * 8) ≤ (44.8957 : ℝ) ^ (4 * 8) :=
        pow_le_pow_left₀ (by positivity) hx _
    _ ≤ ((2 : ℝ) ^ 59) ^ (4 - 1) := by norm_num
