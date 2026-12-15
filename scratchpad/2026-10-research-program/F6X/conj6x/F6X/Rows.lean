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
  have key : ∀ r ∈ R, ((range s).filter (fun i => lo r ≤ i ∧ i < hi r)).card = hi r - lo r := by
    intro r hr
    have : (range s).filter (fun i => lo r ≤ i ∧ i < hi r) = Finset.Ico (lo r) (hi r) := by
      ext i
      simp only [mem_filter, mem_range, mem_Ico]
      have := h r hr
      omega
    rw [this, Nat.card_Ico]
  rw [Finset.card_filter, Finset.sum_product_right]
  refine Finset.sum_congr rfl (fun r hr => ?_)
  rw [← key r hr, Finset.card_filter]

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
  obtain ⟨i, r⟩ := x
  unfold IT00 rows00 at hx
  simp only [mem_filter, mem_product, mem_range] at hx
  obtain ⟨⟨hi, hr, hr4⟩, hlo, hhi⟩ := hx
  refine ⟨hi, hr, hr4, ?_, ?_⟩
  · show bT1hi k < PhiT0 k i r
    rw [base00_eq i hr4]
    unfold hi00 at hhi
    generalize base00 k r = X at *
    generalize bT1hi k = T at *
    omega
  · show PhiT0 k i r < bS0lo k
    rw [base00_eq i hr4]
    unfold lo00 at hlo
    generalize base00 k r = X at *
    generalize bS0lo k = S at *
    omega

/-- the blocks of family T23: the phase (carry included) lies strictly between the lower square half and the
odd rows of the middle third, one turn up -/
theorem mem_IT23 {k : ℕ} {x : ℕ × ℕ} (hx : x ∈ IT23 k) :
    x.1 < ss k ∧ x.2 ∈ rowsC k ∧ x.2 % 4 = 3
      ∧ bS1hi k + pp k < PhiT2 k x.1 x.2 ∧ PhiT2 k x.1 x.2 + 3 < lowT1 k 1 + pp k := by
  obtain ⟨i, r⟩ := x
  unfold IT23 rows23 at hx
  simp only [mem_filter, mem_product, mem_range] at hx
  obtain ⟨⟨hi, hr, hr4⟩, hlo, hhi⟩ := hx
  refine ⟨hi, hr, hr4, ?_, ?_⟩
  · show bS1hi k + pp k < PhiT2 k i r
    rw [base23_eq i hr4]
    unfold lo23 at hlo
    generalize base23 k r = X at *
    generalize bS1hi k = S at *
    omega
  · show PhiT2 k i r + 3 < lowT1 k 1 + pp k
    rw [base23_eq i hr4]
    unfold hi23 at hhi
    generalize base23 k r = X at *
    generalize lowT1 k 1 = T at *
    omega

theorem card_IT00 (k : ℕ) : (IT00 k).card = ∑ r ∈ rows00 k, (hi00 k r - lo00 k r) := by
  unfold IT00
  exact card_rowwise _ _ _ _ (fun r _ => by unfold hi00; exact Nat.min_le_left _ _)

theorem card_IT23 (k : ℕ) : (IT23 k).card = ∑ r ∈ rows23 k, (hi23 k r - lo23 k r) := by
  unfold IT23
  exact card_rowwise _ _ _ _ (fun r _ => by unfold hi23; exact Nat.min_le_left _ _)

end F6X
