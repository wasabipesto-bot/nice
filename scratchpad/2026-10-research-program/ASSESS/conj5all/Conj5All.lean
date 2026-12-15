import F5B.Main

/-!
# CONJ5-ALL: target statements (assessment, 2026-12-15)

Compiled against the pinned definitions (`Niceness.KFeasible`, `Niceness.KNice`, `Niceness.conj5`) and the
audited package `conj5b` (`F5B.theoremA`, b ≥ 216). The targets carry `sorry`; every bridge below is proved.
-/

namespace Conj5All

/-- the explicit-threshold statement for a set of bases, written out against the pin -/
def HoldsFrom (b₀ : ℕ) : Prop :=
  ∀ b : ℕ, b₀ ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → Niceness.KFeasible b k → ∃ n, Niceness.KNice b k n

/-- the statement for the bases in `[lo, hi)` only -/
def HoldsOn (lo hi : ℕ) : Prop :=
  ∀ b : ℕ, lo ≤ b → b < hi → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → Niceness.KFeasible b k → ∃ n, Niceness.KNice b k n

/-- **target (main)**: every base b ≥ 2 (contributed written proof, PR 20) -/
theorem theoremA_all : ∀ b : ℕ, 2 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → Niceness.KFeasible b k →
    ∃ n, Niceness.KNice b k n := by
  sorry

/-- **target (fallback)**: every base b ≥ 20 (contributed written proof, PR 18) -/
theorem theoremA_20 : ∀ b : ℕ, 20 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → Niceness.KFeasible b k →
    ∃ n, Niceness.KNice b k n := by
  sorry

/-- the sufficiency form proved by PR 20 (its (11)): the elementary criterion, not `KFeasible` -/
theorem sufficiency_all : ∀ b : ℕ, 2 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k →
    k * b % 5 ≠ 1 → (b % 4 ≠ 3 ∨ k % 2 = 0) → ∃ n, Niceness.KNice b k n := by
  sorry

/-- necessity of the criterion (V2 Lemma 0.1 (a), (b)), for every k -/
theorem feasible_criterion {b k : ℕ} (hb : 2 ≤ b) (h : Niceness.KFeasible b k) :
    k * b % 5 ≠ 1 ∧ (b % 4 ≠ 3 ∨ k % 2 = 0) := by
  sorry

/-! ### Bridges (proved, no `sorry`) -/

/-- the two sufficiency/necessity statements give the main target -/
theorem theoremA_all_of_parts
    (hs : ∀ b : ℕ, 2 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k →
      k * b % 5 ≠ 1 → (b % 4 ≠ 3 ∨ k % 2 = 0) → ∃ n, Niceness.KNice b k n)
    (hn : ∀ {b k : ℕ}, 2 ≤ b → Niceness.KFeasible b k → k * b % 5 ≠ 1 ∧ (b % 4 ≠ 3 ∨ k % 2 = 0)) :
    HoldsFrom 2 := by
  intro b hb
  obtain ⟨K, hK⟩ := hs b hb
  exact ⟨K, fun k hk hf => (hK k hk (hn hb hf).1 (hn hb hf).2)⟩

/-- the audited result already covers b ≥ 216 -/
theorem holdsFrom_216 : HoldsFrom 216 := F5B.theoremA

/-- only the window below 216 is new: b ≥ 2 -/
theorem holdsFrom_2_of_window (h : HoldsOn 2 216) : HoldsFrom 2 := by
  intro b hb
  by_cases h216 : 216 ≤ b
  · exact F5B.theoremA b h216
  · exact h b hb (by omega)

/-- only the window below 216 is new: b ≥ 20 -/
theorem holdsFrom_20_of_window (h : HoldsOn 20 216) : HoldsFrom 20 := by
  intro b hb
  by_cases h216 : 216 ≤ b
  · exact F5B.theoremA b h216
  · exact h b hb (by omega)

/-- the targets are the `HoldsFrom` statements -/
example : HoldsFrom 2 := theoremA_all
example : HoldsFrom 20 := theoremA_20
example : HoldsFrom 2 := theoremA_all_of_parts sufficiency_all feasible_criterion

/-- monotone in the threshold -/
theorem holdsFrom_mono {b₀ b₁ : ℕ} (h : b₀ ≤ b₁) (H : HoldsFrom b₀) : HoldsFrom b₁ :=
  fun b hb => H b (le_trans h hb)

/-- the pinned `conj5` is already proved (b₀ = 216); the new statements only lower the witness -/
example : Niceness.conj5 := F5B.conj5_holds
example : Niceness.conj5 := ⟨2, theoremA_all⟩
example : Niceness.conj5 ↔ ∃ b₀, HoldsFrom b₀ := Iff.rfl

/-- the new target implies the audited one -/
example : HoldsFrom 216 := holdsFrom_mono (by norm_num) theoremA_all

end Conj5All
