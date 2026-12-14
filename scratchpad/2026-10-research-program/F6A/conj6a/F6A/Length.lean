import F6A.Expand

/-!
# F6A.Length: `root k ∈ I (2^k)` and the used positions are digits
(BLUEPRINT-F6A §1.2; PROOF-v1 Lemma 1.2). `len_eq`, `mem_I` are copied from `LEAN610/conj6/Conj6/Bridge.lean`.
-/

namespace F6A

open Finset

/-- digit length from two inequalities (conj6 `Bridge.len_eq`) -/
theorem len_eq {b x ℓ : ℕ} (hb : 2 ≤ b) (h1 : b ^ ℓ ≤ b * x) (h2 : x < b ^ ℓ) :
    Niceness.len b x = ℓ := by
  sorry

/-- the range in `I b` loses nothing (conj6 `Bridge.mem_I`) -/
theorem mem_I {b n : ℕ} (hb : 2 ≤ b) (h : Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = b) :
    n ∈ Niceness.I b := by
  sorry

/-- the size of the root: `c* p² b^(L-3) ≤ n < (c* + 2) p² b^(L-3)` (PROOF Lemma 1.2, first lines) -/
theorem root_bounds {k : ℕ} (h : Side k) :
    cstar k * pp k ^ 2 * 2 ^ (k * (LL k - 3)) ≤ root k
      ∧ root k < (cstar k + 2) * pp k ^ 2 * 2 ^ (k * (LL k - 3)) := by
  sorry

/-- the two lengths, by residue of `k` modulo 4 -/
theorem root_lens {k : ℕ} (h : Side k) (hh : HeadOK k) :
    Niceness.len (2 ^ k) (root k ^ 2) = (if k % 4 = 2 then 2 * LL k else 2 * LL k - 1)
      ∧ Niceness.len (2 ^ k) (root k ^ 3) = (if k % 4 = 1 then 3 * LL k - 2 else 3 * LL k - 1) := by
  sorry

theorem root_len {k : ℕ} (h : Side k) (hh : HeadOK k) :
    Niceness.len (2 ^ k) (root k ^ 2) + Niceness.len (2 ^ k) (root k ^ 3) = 2 ^ k := by
  sorry

/-- every used position is below the length -/
theorem pos_lt {k : ℕ} (h : Side k) (hh : HeadOK k) {i r : ℕ} (hi : i < ss k) (hr : r < mm k) :
    (∀ a, a < 3 → posC k a i r < Niceness.len (2 ^ k) (root k ^ 3))
      ∧ ∀ a, a < 2 → posS k a i r < Niceness.len (2 ^ k) (root k ^ 2) := by
  sorry

end F6A
