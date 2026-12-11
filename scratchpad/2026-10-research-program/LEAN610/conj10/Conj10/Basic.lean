import DigitSumCore.Basic

/-!
# `Conj10.Basic`: counting digits below `b/2`, the data of `I_b` (BLUEPRINT-10 §1.3, §6.1)

Milestone T2. Proved: `lowc_succ` (S0, from the scratch package).
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum

namespace Conj10

/-- the number of the `w` lowest base-`b` digits of `N` that are `< b/2` -/
def lowc (b w N : ℕ) : ℕ := ∑ i ∈ range w, if digit b i N < b / 2 then 1 else 0

/-- the same over the `2D` edge positions `[0, D) ∪ [w − D, w)` -/
def lowcE (b w D N : ℕ) : ℕ :=
  ∑ i ∈ range D ∪ Ico (w - D) w, if digit b i N < b / 2 then 1 else 0

/-- the arithmetic data: `I_b = {N₁ + t : t < M}`, lengths `w₂`, `w₃` -/
structure Setup (b w₂ w₃ N₁ M : ℕ) : Prop where
  hw : w₂ + w₃ = b
  hw2 : b ≤ 3 * w₂
  hw3 : b ≤ 3 * w₃
  hM : 1 ≤ M
  hN : N₁ ≤ M + 1
  r2 : ∀ t < M, (N₁ + t) ^ 2 < b ^ w₂
  r3 : ∀ t < M, (N₁ + t) ^ 3 < b ^ w₃
  s2 : b ^ w₂ ≤ b ^ 2 * M ^ 2
  s3 : b ^ w₃ ≤ b ^ 2 * M ^ 3

/-- `S(n)` for `n = N₁ + t` -/
def Scnt (b w₂ w₃ N₁ t : ℕ) : ℕ := lowc b w₂ ((N₁ + t) ^ 2) + lowc b w₃ ((N₁ + t) ^ 3)

/-- `S_edge(n)` for `n = N₁ + t` -/
def Sedge (b w₂ w₃ D N₁ t : ℕ) : ℕ :=
  lowcE b w₂ D ((N₁ + t) ^ 2) + lowcE b w₃ D ((N₁ + t) ^ 3)

/-- the congruence of `A_b` for `n = N₁ + t` -/
def Cong (b N₁ t : ℕ) : Prop := (b - 1) ∣ (N₁ + t) ^ 2 + (N₁ + t) ^ 3

instance (b N₁ : ℕ) : DecidablePred (Cong b N₁) := fun _ =>
  inferInstanceAs (Decidable (_ ∣ _))

theorem lowc_succ (b w N : ℕ) :
    lowc b (w + 1) N = (if N % b < b / 2 then 1 else 0) + lowc b w (N / b) := by
  unfold lowc
  rw [Finset.sum_range_succ', add_comm]
  congr 1
  · simp [digit]
  · refine Finset.sum_congr rfl fun i _ => ?_
    rw [digit_succ]

theorem lowc_le (b w N : ℕ) : lowc b w N ≤ w := by
  sorry

theorem Scnt_le {b w₂ w₃ N₁ : ℕ} (hw : w₂ + w₃ = b) (t : ℕ) : Scnt b w₂ w₃ N₁ t ≤ b := by
  sorry

theorem Sedge_le (b w₂ w₃ D N₁ t : ℕ) : Sedge b w₂ w₃ D N₁ t ≤ 4 * D := by
  sorry

end Conj10
