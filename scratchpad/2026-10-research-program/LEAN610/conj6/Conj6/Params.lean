import Mathlib

/-!
# `Conj6.Params`: the parameters as functions of `b` (BLUEPRINT-6 §2.1, §5.11; PROOF §7.2, §7.4, §7.5)

Milestone S6. Proved at S0 (copied from `scratch-6`): `big_ell`, `big_b`, `numerics`; at S6: `params_ok`,
`good_spec` (both `omega` with `ℓ = Nat.log 2 b` as an atom and `big_b`), helper `card_good`.
`good_spec` carries `lam b ≤ LL b - 1` (BLUEPRINT-6-CHECK, finding J4; used by `Res_congr` in `Main`).
-/

set_option linter.unusedVariables false

open Finset

namespace Conj6

/-- `⌊log₂ b⌋` -/
def ell (b : ℕ) : ℕ := Nat.log 2 b
/-- the number of free low digits (the prefix) -/
def lam (b : ℕ) : ℕ := 800 * (ell b + 1)
/-- `2^80 · δ^(-26) ≤ b^kap` for `δ = b^(-14)`, `b ≥ 2^80` -/
def kap : ℕ := 365
/-- the number of digits of a root -/
def LL (b : ℕ) : ℕ := (b + 3) / 5
/-- the number of digits of the low part -/
def ss (b : ℕ) : ℕ := (LL b - 1 - lam b - kap) / 2
/-- the number of free middle digits; `X = b ^ TT b` -/
def TT (b : ℕ) : ℕ := LL b - 1 - ss b
/-- the good positions `(e, t)` -/
def good (b : ℕ) : Finset (ℕ × ℕ) :=
  ({2} : Finset ℕ) ×ˢ Icc (ss b + lam b) (2 * LL b - kap - 4) ∪
    ({3} : Finset ℕ) ×ˢ Icc (ss b + lam b) (3 * LL b - kap - 5)
/-- the positions counted in `n ^ 2` -/
def P2 (b : ℕ) : Finset ℕ := Ico (lam b) (ss b) ∪ Icc (ss b + lam b) (2 * LL b - kap - 4)
/-- the positions counted in `n ^ 3` -/
def P3 (b : ℕ) : Finset ℕ := Ico (lam b) (ss b) ∪ Icc (ss b + lam b) (3 * LL b - kap - 5)

theorem big_ell (l : ℕ) (hl : 100 ≤ l) : 8 * 10 ^ 8 * (l + 1) ≤ 2 ^ l := by
  induction l, hl using Nat.le_induction with
  | base => norm_num
  | succ l hl ih =>
    rw [pow_succ 2 l]
    linarith

theorem big_b {b : ℕ} (hb : 2 ^ 100 ≤ b) : 8 * 10 ^ 8 * (Nat.log 2 b + 1) ≤ b := by
  have hb0 : b ≠ 0 := by
    have : 0 < 2 ^ 100 := by positivity
    omega
  have hl : 100 ≤ Nat.log 2 b := Nat.le_log_of_pow_le (by norm_num) hb
  exact (big_ell _ hl).trans (Nat.pow_log_le_self 2 hb0)

/-- the number of good positions (helper for `params_ok`) -/
theorem card_good (b : ℕ) :
    (good b).card = (2 * LL b - kap - 4 + 1 - (ss b + lam b)) + (3 * LL b - kap - 5 + 1 - (ss b + lam b)) := by
  unfold good
  rw [card_union_of_disjoint]
  · simp only [card_product, card_singleton, Nat.card_Icc, one_mul]
  · rw [disjoint_left]
    intro p hp hq
    simp only [mem_product, mem_singleton] at hp hq
    omega

/-- everything `Main` needs to know about the parameters -/
theorem params_ok {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    1 ≤ lam b ∧ lam b ≤ ss b ∧ ss b + lam b + kap ≤ TT b ∧ ss b + TT b = LL b - 1 ∧
      10 * (ss b - lam b) ≤ b ∧ b ≤ 5 * LL b ∧ 3 * LL b ≤ b ∧
      (good b).card = 5 * LL b - 2 * ss b - 2 * lam b - 2 * kap - 7 ∧
      1996 * b ≤ 10000 * (2 * (ss b - lam b)) ∧ 2 * (ss b - lam b) ≤ b ∧
      7999 * b + 30000 ≤ 10000 * (good b).card ∧ 10 * (good b).card ≤ 8 * b := by
  have h := big_b hb
  have hb' : 1267650600228229401496703205376 ≤ b := by norm_num at hb; exact hb
  rw [card_good]
  unfold TT ss LL lam kap
  unfold ell at *
  generalize Nat.log 2 b = l at *
  omega

/-- the facts about the good positions and the counted positions used in `Main` (blueprint §5.11, last
paragraph); the first conjunct `lam b ≤ LL b - 1` is BLUEPRINT-6-CHECK J4 (`b ^ lam ∣ b ^ (L - 1)`, so the root
and the low part have the same prefix) -/
theorem good_spec {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    lam b ≤ LL b - 1 ∧
      (∀ p ∈ good b, (p.1 = 2 ∨ p.1 = 3) ∧ ss b + lam b ≤ p.2 ∧
        (p.1 = 2 → p.2 + kap + 2 ≤ 2 * ss b + 2 * TT b) ∧
        (p.1 = 3 → p.2 + kap + 2 ≤ 3 * ss b + 3 * TT b) ∧ p.2 + 1 ≤ b ∧
        (p.1 = 2 → p.2 ∈ P2 b) ∧ (p.1 = 3 → p.2 ∈ P3 b)) ∧
      (∀ i ∈ P2 b, i < 2 * LL b - 1) ∧ (∀ i ∈ P3 b, i < 3 * LL b - 2) := by
  have h := big_b hb
  have hb' : 1267650600228229401496703205376 ≤ b := by norm_num at hb; exact hb
  simp only [good, P2, P3, mem_union, mem_product, mem_singleton, mem_Icc, mem_Ico]
  unfold TT ss LL lam kap
  unfold ell at *
  generalize Nat.log 2 b = l at *
  refine ⟨by omega, ?_, ?_, ?_⟩
  · rintro ⟨e, t⟩ hp
    simp only at hp ⊢
    omega
  · intro i hi; omega
  · intro i hi; omega

/-- the final inequality: `y = 2(s-λ)/b`, `G = g/b` -/
theorem numerics {y G β : ℝ} (hy : (1996 : ℝ) / 10000 ≤ y) (hy1 : y ≤ 1)
    (hG : (7999 : ℝ) / 10000 ≤ G - β) (hG1 : G ≤ 8 / 10) (hβ : 0 ≤ β) (hβ1 : β ≤ 1 / 10000) :
    (637 : ℝ) / 1000 ≤ y + (1 - y) * (G - G ^ 2 / 2 + (G - β) ^ 3 / 6 - G ^ 4 / 24 - β) := by
  have hG0 : 0 ≤ G := by linarith
  have h2 : G ^ 2 ≤ (8 / 10 : ℝ) ^ 2 := pow_le_pow_left₀ hG0 hG1 2
  have h4 : G ^ 4 ≤ (8 / 10 : ℝ) ^ 4 := pow_le_pow_left₀ hG0 hG1 4
  have h3 : (7999 / 10000 : ℝ) ^ 3 ≤ (G - β) ^ 3 := pow_le_pow_left₀ (by norm_num) hG 3
  have hbr : (5481 : ℝ) / 10000 ≤ G - G ^ 2 / 2 + (G - β) ^ 3 / 6 - G ^ 4 / 24 - β := by
    norm_num at h2 h3 h4
    linarith
  have := mul_le_mul_of_nonneg_left hbr (sub_nonneg.2 hy1)
  linarith

end Conj6
