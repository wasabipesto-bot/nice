import DigitSumCore
import DigitSumCrude

/-! Audit C9 (independent): axioms, statements, definitions, toy checks. -/

open Finset WeylTop Polynomial DigitSum

-- Part 1: axioms
#print axioms DigitSum.crude_C
#print axioms DigitSum.crude_C_tendsto
#print axioms DigitSum.core_main
#print axioms DigitSum.core_B
#print axioms DigitSum.core_rel
#print axioms DigitSum.compare
#print axioms DigitSum.inversion
#print axioms DigitSum.transfer
#print axioms DigitSum.U_flat

-- statements
set_option pp.parens true in
#check @DigitSum.crude_C
set_option pp.parens true in
#check @DigitSum.crude_C_tendsto
#check @DigitSum.core_main
#check @DigitSum.core_B
#check @DigitSum.core_rel
#check @DigitSum.compare
#check @DigitSum.inversion
#check @DigitSum.transfer
#check @DigitSum.U_flat

-- definitions
#print DigitSum.U
#print DigitSum.nu
#print DigitSum.RP
#print DigitSum.Dcr
#print DigitSum.gE
#print DigitSum.dsum
#print DigitSum.digit
#print DigitSum.prob
#print DigitSum.avg
#print DigitSum.PolyData
#print DigitSum.CoreHyp
#print DigitSum.Ebig
#print DigitSum.sP
#print DigitSum.pval
#print DigitSum.sEdge
#print WeylTop.InvTop
#print WeylTop.expA
#print WeylTop.expE
#print WeylTop.expC
#print WeylTop.expF

-- Part 2: toy checks of the definitions

-- the digit sum used in crude_C is Mathlib's Nat.digits sum: base 10, 4761 -> 18
example : (Nat.digits 10 4761).sum = 18 := by norm_num
-- the core's padded digit sum agrees
example : dsum 10 4 4761 = 18 := by decide
example : dsum 10 7 4761 = 18 := by decide
-- base 2: 13 = 1101b -> 3
example : (Nat.digits 2 13).sum = 3 := by norm_num

-- the count of crude_C, toy: base 10, P = X^2, n in [0,10), digit sum 9: n = 3, 6, 9 (9, 36, 81)
example : ((Ico 0 (0 + 10)).filter fun n : ℕ =>
    ((Nat.digits 10 ((X ^ 2 : ℤ[X]).eval (n : ℤ)).toNat).sum : ℤ) = 9).card = 3 := by
  simp only [eval_pow, eval_X]
  decide

-- U at b = 2, N = 2: strings 00,01,10,11; sums 0,1,1,2
example : U 2 2 1 = 1 / 2 := by
  unfold U
  rw [show (univ.filter fun f : Fin 2 → Fin 2 => (∑ i, ((f i : ℕ) : ℤ)) = 1).card = 2 by decide]
  norm_num
example : U 2 2 0 = 1 / 4 := by
  unfold U
  rw [show (univ.filter fun f : Fin 2 → Fin 2 => (∑ i, ((f i : ℕ) : ℤ)) = 0).card = 1 by decide]
  norm_num
-- U at b = 3, N = 2: sum 2 from 02, 11, 20 -> 3/9
example : U 3 2 2 = 1 / 3 := by
  unfold U
  rw [show (univ.filter fun f : Fin 2 → Fin 3 => (∑ i, ((f i : ℕ) : ℤ)) = 2).card = 3 by decide]
  norm_num
-- U outside [0, N(b-1)] is 0
example : U 3 2 5 = 0 := by
  unfold U
  rw [show (univ.filter fun f : Fin 2 → Fin 3 => (∑ i, ((f i : ℕ) : ℤ)) = 5).card = 0 by decide]
  norm_num
example : U 3 2 (-1) = 0 := by
  unfold U
  rw [show (univ.filter fun f : Fin 2 → Fin 3 => (∑ i, ((f i : ℕ) : ℤ)) = -1).card = 0 by decide]
  norm_num

-- RP: b = 4 (mod 3), P = X^2: x in {0,1,2}, x^2 = 0,1,4 ≡ 0,1,1; s = 1 -> 2, s = 0 -> 1, s = 2 -> 0
example : RP 4 (X ^ 2) 1 = 2 := by
  unfold RP
  simp only [eval_pow, eval_X, Int.ModEq]
  decide
example : RP 4 (X ^ 2) 2 = 0 := by
  unfold RP
  simp only [eval_pow, eval_X, Int.ModEq]
  decide
-- RP depends on s only mod b - 1: s = 4 ≡ 1, s = -2 ≡ 1
example : RP 4 (X ^ 2) 4 = 2 := by
  unfold RP
  simp only [eval_pow, eval_X, Int.ModEq]
  decide
example : RP 4 (X ^ 2) (-2) = 2 := by
  unfold RP
  simp only [eval_pow, eval_X, Int.ModEq]
  decide
-- b = 11 (mod 10), P = X^2: squares mod 10 are 0,1,4,5,6,9 with multiplicities 1,2,2,1,2,2
example : RP 11 (X ^ 2) 4 = 2 := by
  unfold RP
  simp only [eval_pow, eval_X, Int.ModEq]
  decide
example : RP 11 (X ^ 2) 3 = 0 := by
  unfold RP
  simp only [eval_pow, eval_X, Int.ModEq]
  decide

-- nu: proportion of n in {m₁, ..., m₁+M-1} with P(n) ≡ s mod b-1.
-- b = 4, P = X^2, m₁ = 0, M = 3: P = 0,1,4 ≡ 0,1,1 (mod 3); s = 1 -> 2/3
example : nu 4 (X ^ 2) 0 3 1 = 2 / 3 := by
  unfold nu prob
  simp only [eval_pow, eval_X, Int.ModEq]
  rw [show ((range 3).filter fun t : ℕ => (((0 : ℤ) + (t : ℤ)) ^ 2) % ((4 : ℕ) - 1 : ℤ)
      = (1 : ℤ) % ((4 : ℕ) - 1 : ℤ)).card = 2 by decide]
  norm_num
-- m₁ = 1, M = 3: n = 1,2,3: P = 1,4,9 ≡ 1,1,0; s = 0 -> 1/3
example : nu 4 (X ^ 2) 1 3 0 = 1 / 3 := by
  unfold nu prob
  simp only [eval_pow, eval_X, Int.ModEq]
  rw [show ((range 3).filter fun t : ℕ => (((1 : ℤ) + (t : ℤ)) ^ 2) % ((4 : ℕ) - 1 : ℤ)
      = (0 : ℤ) % ((4 : ℕ) - 1 : ℤ)).card = 1 by decide]
  norm_num

-- exponents and thresholds at d = 2, 3, 4
example : gE 2 = 10 ∧ gE 3 = 46 ∧ gE 4 = 218 := by decide
example : 2 * gE 2 * (2 * Nat.clog 2 (gE 2) + 3) = 220 ∧ 2 * expA 2 + expC 2 + 4 = 32 := by decide
example : 2 * gE 3 * (2 * Nat.clog 2 (gE 3) + 3) = 1380 ∧ 2 * expA 3 + expC 3 + 4 = 140 := by decide
example : 2 * gE 4 * (2 * Nat.clog 2 (gE 4) + 3) = 8284 ∧ 2 * expA 4 + expC 4 + 4 = 665 := by decide

-- non-vacuity instance: d = 2, b = 2^220, a' = 0, A = 1 -> D = 26640
example : Dcr 2 (2 ^ 220) 0 1 = 26640 := by
  unfold Dcr
  rw [show Nat.log 2 (2 ^ 220) = 220 from Nat.log_pow (by norm_num) 220]
  decide
-- A = max 1 (clog b w) = 1 for every 2 ≤ w ≤ b
example (w : ℕ) (hw : w ≤ 2 ^ 220) : max 1 (Nat.clog (2 ^ 220) w) = 1 := by
  have : Nat.clog (2 ^ 220) w ≤ 1 := (Nat.clog_le_iff_le_pow (by norm_num)).2 (by simpa using hw)
  omega
-- P = X^2, m = b^k: w = 2k+1 digits; with k = 4·10^20, w = 8·10^20 + 1 ≥ 10^12·26640^2
example : 10 ^ 12 * 26640 ^ 2 ≤ 8 * 10 ^ 20 + 1 ∧ 8 * 10 ^ 20 + 1 ≤ 2 ^ 220 := by norm_num
