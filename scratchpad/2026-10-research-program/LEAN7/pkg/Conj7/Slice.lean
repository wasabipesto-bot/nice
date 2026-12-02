/-
  Conj7.Slice: conditioning on the position `i` of the digit 0 (PROOF.md Lemma 1), the
  reindexing of one slice to embeddings `Fin n ↪ Fin n` along an ordering `ρ` of the other
  positions, and the bound for one slice (stages A–C with the dense-set bound).
-/
import Conj7.Bridge
import Conj7.Peel

open Finset

namespace Conj7

/-- The non-leading positions. -/
def NL (b s : ℕ) : Finset (Fin b) :=
  univ.filter (fun k : Fin b => (k : ℕ) ≠ s - 1 ∧ (k : ℕ) ≠ b - 1)

/-- The slice of assignments that put the digit 0 at position `i`. -/
noncomputable def slice {b : ℕ} (i : Fin b) : Finset (Fin b ↪ Fin b) := univ.filter (fun σ => (σ i : ℕ) = 0)

/-- Lemma 1: split 𝒫 by the position of 0. -/
theorem sum_Pset_split (b s : ℕ) (hs : 1 ≤ s) (hsb : s < b) {M : Type*} [AddCommMonoid M]
    (f : (Fin b ↪ Fin b) → M) :
    ∑ σ ∈ Pset b s, f σ = ∑ i ∈ NL b s, ∑ σ ∈ slice i, f σ := by
  sorry

/-- One slice, reindexed along `ρ` (an enumeration of the positions other than `i`). -/
theorem slice_sum (n : ℕ) (i : Fin (n + 1)) (ρ : Fin n ↪ Fin (n + 1)) (hρ : ∀ c, ρ c ≠ i)
    (w : Fin (n + 1) → ℝ) :
    ∑ σ ∈ slice i, ee (phaseSum w σ) =
      ∑ t : Fin n ↪ Fin n, ee (∑ c, (((t c : ℕ) : ℝ) + 1) * w (ρ c)) := by
  sorry

theorem card_slice (n : ℕ) (i : Fin (n + 1)) : (slice i).card = n.factorial := by
  sorry

theorem card_Pset (b s : ℕ) (hs : 1 ≤ s) (hsb : s < b) :
    (Pset b s).card = (NL b s).card * (b - 1).factorial := by
  sorry

/-- The bound for one slice. `ρ` lists the positions other than `i`, the first `m` pairs
`(ρ(2j), ρ(2j+1))` being far. -/
theorem slice_bound (n : ℕ) (hn : 1 ≤ n) (i : Fin (n + 1)) (ρ : Fin n ↪ Fin (n + 1))
    (hρ : ∀ c, ρ c ≠ i) (w : Fin (n + 1) → ℝ) (m : ℕ) (h2m : 2 * m ≤ n) (hcap : 32 * m ≤ n)
    (hfar : ∀ j : Fin m, Far (n + 1) (w (ρ (pL h2m j))) (w (ρ (pR h2m j)))) :
    ‖∑ σ ∈ slice i, ee (phaseSum w σ)‖ ≤ (n.factorial : ℝ) * (7 / 8 : ℝ) ^ m := by
  sorry

end Conj7
