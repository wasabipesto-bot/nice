/-
  Conj7.Matching: a list of disjoint far pairs whose unmatched positions lie in one arc
  (PROOF.md Lemma 6, crude form), the slice pair lists, and the orderings `ρ`.
-/
import Conj7.Basic

open Finset

namespace Conj7

variable {α : Type*}

/-- The positions covered by a list of pairs, in order `p₀, q₀, p₁, q₁, …`. -/
def flat (L : List (α × α)) : List α := L.flatMap (fun p => [p.1, p.2])

lemma length_flat (L : List (α × α)) : (flat L).length = 2 * L.length := by
  sorry

lemma flat_getElem_left (L : List (α × α)) (j : ℕ) (hj : j < L.length) (h : 2 * j < (flat L).length) :
    (flat L)[2 * j] = L[j].1 := by
  sorry

lemma flat_getElem_right (L : List (α × α)) (j : ℕ) (hj : j < L.length)
    (h : 2 * j + 1 < (flat L).length) :
    (flat L)[2 * j + 1] = L[j].2 := by
  sorry

/-- A valid matching: disjoint pairs, each far. -/
def Valid {b : ℕ} (w : Fin b → ℝ) (L : List (Fin b × Fin b)) : Prop :=
  (flat L).Nodup ∧ ∀ p ∈ L, Far b (w p.1) (w p.2)

lemma Valid.sublist {b : ℕ} {w : Fin b → ℝ} {L L' : List (Fin b × Fin b)} (h : Valid w L)
    (h' : L'.Sublist L) : Valid w L' := by
  sorry

/-- Lemma 6, crude: a valid matching such that all unmatched positions lie in one arc of
length `8/b`, hence of length `W ≥ 8/b`; so at most `2·|L|` positions are outside. -/
theorem matching_exists (b : ℕ) (hb : 9 ≤ b) (w : Fin b → ℝ) (W : ℝ) (hW : 8 / (b : ℝ) ≤ W) :
    ∃ L : List (Fin b × Fin b), Valid w L ∧
      ∃ α : ℝ, (univ.filter (fun k : Fin b => ¬ Int.fract (w k - α) ≤ W)).card ≤ 2 * L.length := by
  sorry

/-- The pairs used in the slice of `i`: the first `m'` pairs, minus the one containing `i`. -/
def slicePairs {b : ℕ} (L : List (Fin b × Fin b)) (m' : ℕ) (i : Fin b) : List (Fin b × Fin b) :=
  (L.take m').filter (fun p => p.1 ≠ i ∧ p.2 ≠ i)

lemma not_mem_flat_slicePairs {b : ℕ} (L : List (Fin b × Fin b)) (m' : ℕ) (i : Fin b) :
    i ∉ flat (slicePairs L m' i) := by
  sorry

lemma length_slicePairs_of_not_mem {b : ℕ} (L : List (Fin b × Fin b)) (m' : ℕ) (i : Fin b)
    (hi : i ∉ flat (L.take m')) : (slicePairs L m' i).length = (L.take m').length := by
  sorry

lemma length_slicePairs_ge {b : ℕ} (L : List (Fin b × Fin b)) (hL : (flat L).Nodup) (m' : ℕ)
    (i : Fin b) : (L.take m').length ≤ (slicePairs L m' i).length + 1 := by
  sorry

/-- An ordering of the positions other than `i` that starts with the pairs of `P`. -/
theorem ordering_exists (n : ℕ) (i : Fin (n + 1)) (P : List (Fin (n + 1) × Fin (n + 1)))
    (hP : (flat P).Nodup) (hi : i ∉ flat P) :
    2 * P.length ≤ n ∧ ∃ ρ : Fin n ↪ Fin (n + 1), (∀ c, ρ c ≠ i) ∧
      ∀ j (hj : j < P.length) (h1 : 2 * j < n) (h2 : 2 * j + 1 < n),
        ρ ⟨2 * j, h1⟩ = P[j].1 ∧ ρ ⟨2 * j + 1, h2⟩ = P[j].2 := by
  sorry

end Conj7
