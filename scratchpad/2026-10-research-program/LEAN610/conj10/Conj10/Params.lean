import Conj10.Compare
import DigitSumCrude.Params

/-!
# `Conj10.Params`: the constants (BLUEPRINT-10 §6.10; PROOF §9; §5)

Milestone T6. Nothing proved yet. Keep `Hyp10`/`Ebig10` terms with these numerals out of the
context of `linarith`, `nlinarith`, `positivity` (BLUEPRINT-10 Appendix A).
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum

namespace Conj10

/-- `G = 2(⌊log₂ b⌋ + 5)` -/
noncomputable def G10 (b : ℕ) : ℝ := 2 * ((Nat.log 2 b : ℝ) + 5)

/-- the levels `T(j) = (b³·2^j)²`; `T₀ = b⁶` -/
def T10 (b j : ℕ) : ℕ := (b ^ 3 * 2 ^ j) ^ 2

theorem stabIndex_two_pow (k K : ℕ) : StabIndex (2 ^ k) K K := by
  sorry

theorem G10_eq {b k : ℕ} (hb : b = 2 ^ k) : G10 b = 2 * ((k : ℝ) + 5) := by
  sorry

theorem G10_pow_le {b k : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) : G10 b ^ 1600 ≤ (b : ℝ) := by
  sorry

theorem T10_strictMono {b : ℕ} (hb : 1 ≤ b) : StrictMono (T10 b) := by
  sorry

theorem hsmall_term {b k : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) (j : ℕ) :
    8 * G10 b ^ (2 * (pT b 257 84 1 (T10 b (j + 1)) + sT b (707 + 2) 232 2 (T10 b (j + 1))))
        / (T10 b j : ℝ)
      ≤ 16 * G10 b ^ 14 / (b : ℝ) ^ 3 * (1 / 2 : ℝ) ^ j := by
  sorry

theorem hyp10 {b k w₂ w₃ : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) (hw2 : b ≤ 3 * w₂)
    (hw3 : b ≤ 3 * w₃) :
    Hyp10 b w₂ w₃ 1500 257 84 707 232 506 1395 (b ^ 6) (G10 b) (T10 b)
      (32 * G10 b ^ 14 / (b : ℝ) ^ 3) := by
  sorry

theorem eta10_le {b k w : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) (hw : w ≤ b) (hw3 : b ≤ 3 * w) :
    eta10 b w 1500 506 1395 ≤ 3 / (b : ℝ) ^ 8 := by
  sorry

theorem eadd10 {b k w₂ w₃ : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) (hw : w₂ + w₃ = b)
    (hw2 : b ≤ 3 * w₂) (hw3 : b ≤ 3 * w₃) :
    32 * G10 b ^ 14 / (b : ℝ) ^ 3 + Ebig10 b w₂ w₃ 1500 257 84 707 232 506 1395 (b ^ 6) (G10 b)
      ≤ 1 / (b : ℝ) ^ 2 := by
  sorry

end Conj10
