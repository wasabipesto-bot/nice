import Mathlib

/-!
# `Conj6.Bonferroni`: order-4 Bonferroni for the number of values hit (BLUEPRINT-6 §5.10; PROOF §7.3)

Milestone S6. Proved at S0 (copied from `scratch-6/Scratch6/Defs2.lean`, `bonferroni4'`): `bonferroni4`.
-/

set_option linter.unusedVariables false

open Finset

namespace Conj6

/-- `Σ_{j=1}^{4} (-1)^{j+1} C(c, j) ≤ 1` for `c ≥ 1` (and `= 0` for `c = 0`) -/
theorem bonferroni4 (c : ℕ) :
    c + c.choose 3 ≤ (if c = 0 then 0 else 1) + c.choose 2 + c.choose 4 := by
  rcases c with _ | c
  · simp
  · have h2 : (c + 1).choose 2 = c.choose 1 + c.choose 2 := Nat.choose_succ_succ' c 1
    have h3 : (c + 1).choose 3 = c.choose 2 + c.choose 3 := Nat.choose_succ_succ' c 2
    have h4 : (c + 1).choose 4 = c.choose 3 + c.choose 4 := Nat.choose_succ_succ' c 3
    rw [Nat.choose_one_right] at h2
    simp only [Nat.succ_ne_zero, ↓reduceIte]
    omega

theorem sum_choose_count {P : Type*} [DecidableEq P] (G : Finset P) (X : ℕ) (val : P → ℕ → ℕ)
    (v j : ℕ) :
    ∑ x ∈ range X, ((G.filter (fun p => val p x = v)).card.choose j)
      = ∑ J ∈ G.powersetCard j, ((range X).filter (fun x => ∀ p ∈ J, val p x = v)).card := sorry

/-- order-4 Bonferroni for the number of values hit (PROOF §7.3), abstract form -/
theorem bonferroni_count {P : Type*} [DecidableEq P] (G : Finset P) (X b : ℕ) (hb : 0 < b)
    (val : P → ℕ → ℕ) (V : Finset ℕ) (ε : ℝ) (hε : 0 ≤ ε)
    (h : ∀ J ∈ G.powerset, 1 ≤ J.card → J.card ≤ 4 → ∀ v ∈ V,
      |(((range X).filter (fun x => ∀ p ∈ J, val p x = v)).card : ℝ) - X * ((b : ℝ)⁻¹) ^ J.card|
        ≤ X * ε) :
    (X : ℝ) * V.card *
        ((G.card : ℝ) / b - (G.card.choose 2 : ℝ) / (b : ℝ) ^ 2 + (G.card.choose 3 : ℝ) / (b : ℝ) ^ 3
          - (G.card.choose 4 : ℝ) / (b : ℝ) ^ 4
          - ε * ((G.card : ℝ) + G.card.choose 2 + G.card.choose 3 + G.card.choose 4))
      ≤ ∑ x ∈ range X, ((V.filter (fun v => ∃ p ∈ G, val p x = v)).card : ℝ) := sorry

end Conj6
