import F6X.Rows

/-! model proofs for leg R (a feasibility probe of the designer; NOT part of the skeleton: the statements in
`F6X/Rows.lean` keep their `sorry`). If this file compiles, the leg may copy from it. -/

namespace F6X
open F6A Finset

theorem card_rowwise' (s : ℕ) (R : Finset ℕ) (lo hi : ℕ → ℕ) (h : ∀ r ∈ R, hi r ≤ s) :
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

theorem mem_IT00' {k : ℕ} {x : ℕ × ℕ} (hx : x ∈ IT00 k) :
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

theorem mem_IT23' {k : ℕ} {x : ℕ × ℕ} (hx : x ∈ IT23 k) :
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

theorem card_IT00' (k : ℕ) : (IT00 k).card = ∑ r ∈ rows00 k, (hi00 k r - lo00 k r) := by
  unfold IT00
  exact card_rowwise' _ _ _ _ (fun r _ => by unfold hi00; exact Nat.min_le_left _ _)

end F6X
