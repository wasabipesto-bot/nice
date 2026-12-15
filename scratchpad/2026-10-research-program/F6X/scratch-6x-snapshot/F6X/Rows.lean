import F6X.Defs

/-!
# F6X.Rows: the two new index sets, row by row (BLUEPRINT-F6X §3)
Membership in `IT00`, `IT23` in terms of the phases of `F6A`, and their cardinalities as sums over rows.
No hypothesis on `k` is needed in this module.
-/

namespace F6X

open F6A Finset

/-- a set of pairs `(i, r)` cut out row by row by `lo r ≤ i < hi r` has `∑ (hi r - lo r)` elements -/
theorem card_rowwise (s : ℕ) (R : Finset ℕ) (lo hi : ℕ → ℕ) (h : ∀ r ∈ R, hi r ≤ s) :
    ((range s ×ˢ R).filter (fun x => lo x.2 ≤ x.1 ∧ x.1 < hi x.2)).card = ∑ r ∈ R, (hi r - lo r) := by
  sorry

/-- on rows `≡ 0 (mod 4)` the phase of third 0 is `base00 - 6 i` -/
theorem base00_eq {k r : ℕ} (i : ℕ) (hr : r % 4 = 0) : PhiT0 k i r = base00 k r - 6 * i := by
  unfold PhiT0 base00
  rw [hr, Nat.choose_two_right]
  push_cast
  ring

/-- on rows `≡ 3 (mod 4)` the phase of third 2 is `base23 + 3 i` -/
theorem base23_eq {k r : ℕ} (i : ℕ) (hr : r % 4 = 3) : PhiT2 k i r = base23 k r + 3 * i := by
  unfold PhiT2 base23
  rw [hr, Nat.choose_two_right]
  push_cast
  ring

/-- the blocks of family T00 are exactly those whose phase lies strictly between the odd rows of the middle
third and the upper square half -/
theorem mem_IT00 {k : ℕ} {x : ℕ × ℕ} (hx : x ∈ IT00 k) :
    x.1 < ss k ∧ x.2 ∈ rowsC k ∧ x.2 % 4 = 0
      ∧ bT1hi k < PhiT0 k x.1 x.2 ∧ PhiT0 k x.1 x.2 < bS0lo k := by
  sorry

/-- the blocks of family T23: the phase (carry included) lies strictly between the lower square half and the
odd rows of the middle third, one turn up -/
theorem mem_IT23 {k : ℕ} {x : ℕ × ℕ} (hx : x ∈ IT23 k) :
    x.1 < ss k ∧ x.2 ∈ rowsC k ∧ x.2 % 4 = 3
      ∧ bS1hi k + pp k < PhiT2 k x.1 x.2 ∧ PhiT2 k x.1 x.2 + 3 < lowT1 k 1 + pp k := by
  sorry

theorem card_IT00 (k : ℕ) : (IT00 k).card = ∑ r ∈ rows00 k, (hi00 k r - lo00 k r) := by
  sorry

theorem card_IT23 (k : ℕ) : (IT23 k).card = ∑ r ∈ rows23 k, (hi23 k r - lo23 k r) := by
  sorry

end F6X
