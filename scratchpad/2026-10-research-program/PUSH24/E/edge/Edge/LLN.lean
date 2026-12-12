import Edge.Occupancy
import Edge.Roots

/-! # Edge.LLN: the law of large numbers over `Niceness.I b` (BLUEPRINT-E §1.5, §5.9)

`paramsL_five` (the first five conjuncts of `paramsL`) proved (scratch `Try2.paramsL'`); the sixth
conjunct of `paramsL`, `LLN_cov`, `LLN`, `almost_all_lower` with `sorry` (M4). -/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Edge

set_option maxRecDepth 20000 in
/-- the first five conjuncts of `paramsL` (scratch `paramsL'`) -/
theorem paramsL_five {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    3 * lamL b + kapL b + 2 ≤ Conj6.LL b ∧ (midL b).card ≤ b ∧
      b ≤ (midL b).card + 6 * lamL b + 2 * kapL b + 12 ∧
      12 * lamL b + 4 * kapL b + 25 ≤ 4000 * (Nat.log 2 b + 1) ^ 2 ∧
      (∀ p ∈ midL b, (p.1 = 2 ∧ p.2 < 2 * Conj6.LL b - 1) ∨ (p.1 = 3 ∧ p.2 < 3 * Conj6.LL b - 2)) := by
  have hb0 : b ≠ 0 := by
    have : 0 < 2 ^ 100 := by positivity
    omega
  have hl : 100 ≤ Nat.log 2 b := Nat.le_log_of_pow_le (by norm_num) hb
  have h1 := (big_ell2 _ hl).trans (Nat.pow_log_le_self 2 hb0)
  have hb' : 1267650600228229401496703205376 ≤ b := by norm_num at hb; exact hb
  have hlam : lamL b = 322 * (Nat.log 2 b + 1) ^ 2 + 1076 * (Nat.log 2 b + 1) := by
    unfold lamL lamE KL; ring
  have hkap : kapL b = 156 * (Nat.log 2 b + 1) + 521 := by unfold kapL kapE KL; ring
  have hq : 101 * (Nat.log 2 b + 1) ≤ (Nat.log 2 b + 1) ^ 2 := by nlinarith
  unfold midL
  rw [card_midE]
  simp only [midE, mem_union, mem_product, mem_singleton, mem_Icc]
  rw [hlam, hkap]
  unfold Conj6.LL
  generalize (Nat.log 2 b + 1) ^ 2 = q at *
  generalize Nat.log 2 b = l at *
  refine ⟨by omega, by omega, by omega, by omega, ?_⟩
  rintro ⟨e, t⟩ hp
  simp only at hp ⊢
  omega

set_option maxRecDepth 20000 in
/-- the parameters of the law of large numbers (D4.8) -/
theorem paramsL {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    3 * lamL b + kapL b + 2 ≤ Conj6.LL b ∧ (midL b).card ≤ b ∧
      b ≤ (midL b).card + 6 * lamL b + 2 * kapL b + 12 ∧
      12 * lamL b + 4 * kapL b + 25 ≤ 4000 * (Nat.log 2 b + 1) ^ 2 ∧
      (∀ p ∈ midL b, (p.1 = 2 ∧ p.2 < 2 * Conj6.LL b - 1) ∨ (p.1 = 3 ∧ p.2 < 3 * Conj6.LL b - 2)) ∧
      ∀ H a : ℕ, a % b ^ lamL b ∉ excE b (KL b) 2 1 →
        GoodFibre b (KL b) 2 1 (lamL b) (Conj6.LL b - 2 - lamL b)
          (H * b ^ (lamL b + (Conj6.LL b - 2 - lamL b)) + a) (midL b) := by
  obtain ⟨h1, h2, h3, h4, h5'⟩ := paramsL_five hb h5
  exact ⟨h1, h2, h3, h4, h5', sorry⟩

/-- **the law of large numbers** for the number of distinct digit values among all digits of `n²`, `n³` -/
theorem LLN {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) {t : ℝ} (ht : 0 < t) :
    (((Niceness.I b).filter (fun n =>
        t * Real.sqrt b + 4000 * ((Nat.log 2 b : ℝ) + 1) ^ 2
          < |(Niceness.distinctLetters b n : ℝ) - (1 - Real.exp (-1)) * b|)).card : ℝ)
      ≤ 3 / t ^ 2 * (Niceness.I b).card := sorry

/-- the same, with the uncovered roots shown: the form the proof gives before the two cases on `t` -/
theorem LLN_cov {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) {t : ℝ} (ht : 0 < t) :
    (((Niceness.I b).filter (fun n =>
        t * Real.sqrt b + 4000 * ((Nat.log 2 b : ℝ) + 1) ^ 2
          < |(Niceness.distinctLetters b n : ℝ) - (1 - Real.exp (-1)) * b|)).card : ℝ)
      ≤ (3 / 2 / t ^ 2 + 3 / b) * (Niceness.I b).card := sorry

/-- the law of large numbers read from below: almost every root has at least `(1 - 1/e - ε) b` distinct
digit values -/
theorem almost_all_lower {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) {ε : ℝ} (hε : 0 < ε)
    (hεb : 8000 * ((Nat.log 2 b : ℝ) + 1) ^ 2 ≤ ε * b) :
    (((Niceness.I b).filter (fun n =>
        (Niceness.distinctLetters b n : ℝ) < (1 - Real.exp (-1) - ε) * b)).card : ℝ)
      ≤ 12 / (ε ^ 2 * b) * (Niceness.I b).card := sorry

end Edge
