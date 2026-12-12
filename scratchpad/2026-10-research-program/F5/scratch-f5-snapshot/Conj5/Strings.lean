import Conj5.Macro

/-!
# Strings (BLUEPRINT-F5 §4.8, module `Strings`; PROOF Lemma 4.1)
-/

namespace Conj5

open Finset

/-- the number of positions `i < m` where the string shows `r` -/
def symCount (a : ℕ → ℕ) (m r : ℕ) : ℕ := ((range m).filter (fun i => a i = r)).card

/-- the number of `i ∈ [1, m)` with difference `a_{i−1} − a_i ≡ δ (mod p)` -/
def diffCount (p : ℕ) (a : ℕ → ℕ) (m δ : ℕ) : ℕ :=
  ((Ico 1 m).filter (fun i => (a (i - 1) + p - a i) % p = δ)).card

/-- **Lemma 4.1** with the consequences used in Lemma 7.3: symbol counts within `p − 2` of `m v`; the difference
histogram is within `ℓ¹`-distance `2p − 1` of `2M₀` copies of every non-zero residue (one deletion, at most
`p − 1` changes) -/
theorem strings_exist {p M₀ : ℕ} (hp : 3 ≤ p) (hM : 1 ≤ M₀) (v : ℕ → ℚ)
    (hv : ∀ r < p, 1 / (2 * ((p : ℚ) - 1)) ≤ v r) (hsum : ∑ r ∈ range p, v r = 1) :
    ∃ a : ℕ → ℕ, (∀ i, a i < p) ∧
      (∀ r < p, |(symCount a (2 * (p - 1) * M₀) r : ℚ) - (2 * (p - 1) * M₀ : ℕ) * v r| < (p : ℚ) - 2) ∧
      (∑ δ ∈ Ico 1 p, |(diffCount p a (2 * (p - 1) * M₀) δ : ℤ) - 2 * M₀|)
        + diffCount p a (2 * (p - 1) * M₀) 0 ≤ 2 * p - 1 := by
  sorry

/-- a chosen string per marginal (`Classical.choose`, defaulting to `0` when the hypotheses fail) -/
noncomputable def strOf (p M₀ : ℕ) (v : ℕ → ℚ) : ℕ → ℕ := by
  classical
  exact if h : 3 ≤ p ∧ 1 ≤ M₀ ∧ (∀ r < p, 1 / (2 * ((p : ℚ) - 1)) ≤ v r) ∧ ∑ r ∈ range p, v r = 1 then
    Classical.choose (strings_exist h.1 h.2.1 v h.2.2.1 h.2.2.2) else fun _ => 0

theorem strOf_spec {p M₀ : ℕ} (hp : 3 ≤ p) (hM : 1 ≤ M₀) (v : ℕ → ℚ)
    (hv : ∀ r < p, 1 / (2 * ((p : ℚ) - 1)) ≤ v r) (hsum : ∑ r ∈ range p, v r = 1) :
    (∀ i, strOf p M₀ v i < p) ∧
      (∀ r < p, |(symCount (strOf p M₀ v) (2 * (p - 1) * M₀) r : ℚ) - (2 * (p - 1) * M₀ : ℕ) * v r|
        < (p : ℚ) - 2) ∧
      (∑ δ ∈ Ico 1 p, |(diffCount p (strOf p M₀ v) (2 * (p - 1) * M₀) δ : ℤ) - 2 * M₀|)
        + diffCount p (strOf p M₀ v) (2 * (p - 1) * M₀) 0 ≤ 2 * p - 1 := by
  sorry

/-- the design's strings: state `l` uses the marginal `A^{(l)}` (Definition 5.2) -/
noncomputable def designStrs (b M₀ : ℕ) : Strs := fun l => strOf (b - 1) M₀ (Amarg b l)

/-- the marginals are probability vectors under IC -/
theorem Amarg_prob {b : ℕ} (hb : 20 ≤ b) (hic : IC b) (l : ℕ) :
    (∀ r < b - 1, 1 / (2 * (((b - 1 : ℕ) : ℚ) - 1)) ≤ Amarg b l r) ∧ ∑ r ∈ range (b - 1), Amarg b l r = 1 := by
  sorry

end Conj5
