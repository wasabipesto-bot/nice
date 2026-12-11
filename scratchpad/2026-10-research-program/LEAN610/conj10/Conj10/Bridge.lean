import Conj10.Basic
import NicenessConjectures.Statements
import NicenessConjectures.Lemmas

/-!
# `Conj10.Bridge`: from his definitions to the data of T₁₀ (BLUEPRINT-10 §1, §6.2; D1)

Milestone T2. Proved: `countP_digits`, `structure_arith`, `lens_arith` (S0, from the scratch package).
His names are always written in full (`Niceness.len`, …); `Niceness` is never opened.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum

namespace Conj10

/-! ## The six bridge lemmas of §1.3 -/

/-- the bridge's digit lemma -/
theorem countP_digits {b : ℕ} (hb : 2 ≤ b) (N : ℕ) :
    (Nat.digits b N).countP (fun d => decide (d < b / 2)) = lowc b (Niceness.len b N) N := by
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    rcases Nat.eq_zero_or_pos N with rfl | hN
    · simp [Niceness.len, lowc]
    · have hd := Nat.digits_def' (by omega : 1 < b) hN
      have ih' := ih (N / b) (Nat.div_lt_self hN (by omega))
      unfold Niceness.len at ih' ⊢
      rw [hd, List.countP_cons, List.length_cons, lowc_succ, ih']
      simp [add_comm]

theorem lowHalfCount_eq {b n w₂ w₃ : ℕ} (hb : 2 ≤ b) (h2 : Niceness.len b (n ^ 2) = w₂)
    (h3 : Niceness.len b (n ^ 3) = w₃) :
    Niceness.lowHalfCount b n = lowc b w₂ (n ^ 2) + lowc b w₃ (n ^ 3) := by
  sorry

theorem two_pow_mod_five {k : ℕ} (hk : ¬ 4 ∣ k) : 2 ^ k % 5 ≠ 1 := by
  sorry

theorem digitSumOK_iff {b n : ℕ} (hb : 2 ≤ b) (he : 2 ∣ b) :
    Niceness.DigitSumOK b 2 3 n ↔ (b - 1) ∣ n ^ 2 + n ^ 3 := by
  sorry

theorem card_filter_shift (N₁ M : ℕ) (p : ℕ → Prop) [DecidablePred p] :
    ((Ico N₁ (N₁ + M)).filter p).card = ((range M).filter (fun t => p (N₁ + t))).card := by
  sorry

/-! ## Helpers for `I_structure` (D1) -/

theorem len_eq_iff {b : ℕ} (hb : 2 ≤ b) (x w : ℕ) (hw : 1 ≤ w) :
    Niceness.len b x = w ↔ b ^ (w - 1) ≤ x ∧ x < b ^ w := by
  sorry

theorem sq_lt_iff_six (n b w : ℕ) : n ^ 2 < b ^ w ↔ n ^ 6 < b ^ (3 * w) := by
  sorry

theorem le_sq_iff_six (n b w : ℕ) : b ^ w ≤ n ^ 2 ↔ b ^ (3 * w) ≤ n ^ 6 := by
  sorry

theorem cube_lt_iff_six (n b w : ℕ) : n ^ 3 < b ^ w ↔ n ^ 6 < b ^ (2 * w) := by
  sorry

theorem le_cube_iff_six (n b w : ℕ) : b ^ w ≤ n ^ 3 ↔ b ^ (2 * w) ≤ n ^ 6 := by
  sorry

/-- D1 (b) -/
theorem lens_iff_six {b : ℕ} (hb : 2 ≤ b) (n w₂ w₃ : ℕ) (h2 : 1 ≤ w₂) (h3 : 1 ≤ w₃) :
    (Niceness.len b (n ^ 2) = w₂ ∧ Niceness.len b (n ^ 3) = w₃) ↔
      b ^ max (3 * w₂ - 3) (2 * w₃ - 2) ≤ n ^ 6 ∧ n ^ 6 < b ^ min (3 * w₂) (2 * w₃) := by
  sorry

/-- the last step of D1 (c) (the scratch package's `example`, named here) -/
theorem lens_arith (b l : ℕ) (hb : 64 ≤ b) (h5 : b % 5 ≠ 1) (hl : l ≤ b)
    (h1 : 3 * l < 2 * (b - l) + 3) (h2 : 2 * (b - l) < 3 * l + 2) : l = (2 * b + 3) / 5 := by
  have h : b % 5 = 0 ∨ b % 5 = 2 ∨ b % 5 = 3 ∨ b % 5 = 4 := by omega
  rcases h with h | h | h | h <;> omega

/-- D1 (c) -/
theorem lens_of_sum {b n : ℕ} (hb : 64 ≤ b) (h5 : b % 5 ≠ 1)
    (h : Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = b) :
    Niceness.len b (n ^ 2) = (2 * b + 3) / 5 ∧
      Niceness.len b (n ^ 3) = b - (2 * b + 3) / 5 := by
  sorry

/-- the least `n` with `x ≤ n⁶` -/
theorem sixth_root_interval (x : ℕ) : ∃ N : ℕ, ∀ n, N ≤ n ↔ x ≤ n ^ 6 := by
  sorry

/-- D1 (a): `omega` after a case split on `b % 5` (plain `omega` fails) -/
theorem structure_arith (b : ℕ) (hb : 64 ≤ b) (h5 : b % 5 ≠ 1) :
    max (3 * ((2 * b + 3) / 5) - 3) (2 * (b - (2 * b + 3) / 5) - 2) + 1
        ≤ min (3 * ((2 * b + 3) / 5)) (2 * (b - (2 * b + 3) / 5)) ∧
      3 * ((2 * b + 3) / 5) ≤ min (3 * ((2 * b + 3) / 5)) (2 * (b - (2 * b + 3) / 5)) + 2 ∧
      2 * (b - (2 * b + 3) / 5) ≤ min (3 * ((2 * b + 3) / 5)) (2 * (b - (2 * b + 3) / 5)) + 1 ∧
      b ≤ 3 * ((2 * b + 3) / 5) ∧ b ≤ 3 * (b - (2 * b + 3) / 5) ∧
      (2 * b + 3) / 5 + (b - (2 * b + 3) / 5) = b := by
  have h : b % 5 = 0 ∨ b % 5 = 2 ∨ b % 5 = 3 ∨ b % 5 = 4 := by omega
  rcases h with h | h | h | h <;> omega

/-- Lemma 1.1 in natural numbers (D1) -/
theorem I_structure {b : ℕ} (hb : 64 ≤ b) (h5 : b % 5 ≠ 1) :
    ∃ N₁ M : ℕ, Setup b ((2 * b + 3) / 5) (b - (2 * b + 3) / 5) N₁ M ∧
      (∀ n, n ∈ Niceness.I b ↔ N₁ ≤ n ∧ n < N₁ + M) ∧
      (∀ t < M, Niceness.len b ((N₁ + t) ^ 2) = (2 * b + 3) / 5 ∧
        Niceness.len b ((N₁ + t) ^ 3) = b - (2 * b + 3) / 5) := by
  sorry

end Conj10
