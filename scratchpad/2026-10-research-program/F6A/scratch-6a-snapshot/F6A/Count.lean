import F6A.Inj
import F6A.Params

/-!
# F6A.Count: the five families are injective and pairwise disjoint; the count
(BLUEPRINT-F6A §6; replaces PROOF-v1 §5 and Theorem 7.1). No digit of any number appears here: the objects are
the formula digits `fS0 … fT2` on the index sets.
-/

namespace F6A

open Finset

/-! ## Injectivity inside a family -/

theorem injOn_S0 {k : ℕ} (h : Side k) (hb : Big k) : Set.InjOn (fS0 k) (IS k) := by
  sorry

theorem injOn_S1 {k : ℕ} (h : Side k) (hb : Big k) : Set.InjOn (fS1 k) (IS k) := by
  sorry

theorem injOn_T0 {k : ℕ} (h : Side k) (hb : Big k) : Set.InjOn (fT0 k) (IT02 k) := by
  sorry

theorem injOn_T1 {k : ℕ} (h : Side k) (hb : Big k) : Set.InjOn (fT1 k) (IT1all k) := by
  sorry

theorem injOn_T2 {k : ℕ} (h : Side k) (hb : Big k) : Set.InjOn (fT2 k) (IT02 k) := by
  sorry

/-! ## Phases and bands -/

theorem ph_S0 {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IS k) :
    ∃ Φ : ℤ, 3 * (fS0 k x : ℤ) ≡ Φ [ZMOD pp k] ∧ bS0lo k ≤ Φ ∧ Φ ≤ bS0hi k := by
  sorry

theorem ph_S1 {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IS k) :
    ∃ Φ : ℤ, 3 * (fS1 k x : ℤ) ≡ Φ [ZMOD pp k] ∧ bS1lo k ≤ Φ ∧ Φ ≤ bS1hi k := by
  sorry

/-- third 0 has no carry on its used rows, and its phase lies in one of two bands -/
theorem ph_T0 {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IT02 k) :
    fT0 k x = ((yT0 k x.1 x.2) % pp k).toNat ∧
    ∃ Φ : ℤ, 3 * (fT0 k x : ℤ) ≡ Φ [ZMOD pp k]
      ∧ ((bT0lo k 1 ≤ Φ ∧ Φ ≤ bT0hi k 1) ∨ (bT0lo k 2 ≤ Φ ∧ Φ ≤ bT0hi k 2)) := by
  sorry

theorem ph_T2 {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IT02 k) :
    ∃ Φ : ℤ, 3 * (fT2 k x : ℤ) ≡ Φ [ZMOD pp k]
      ∧ ((bT2lo k 1 ≤ Φ ∧ Φ ≤ bT2hi k 1) ∨ (bT2lo k 2 ≤ Φ ∧ Φ ≤ bT2hi k 2)) := by
  sorry

theorem ph_T1 {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IT1 k) :
    ∃ Φ : ℤ, 3 * (fT1 k x : ℤ) ≡ Φ [ZMOD pp k]
      ∧ ((cutA k ≤ Φ ∧ Φ ≤ bT1hi k) ∨ (cutBlo k ≤ Φ ∧ Φ ≤ cutBhi k + 3)) := by
  sorry

/-- the pre-carry phase of the middle third: `3 yT1 ≡ PhiT1`, and its range on rows of each parity -/
theorem phT1_pre {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IT1all k) :
    3 * yT1 k x.1 x.2 ≡ PhiT1 k x.1 x.2 [ZMOD pp k]
      ∧ lowT1 k (x.2 % 2) ≤ PhiT1 k x.1 x.2
      ∧ (x.2 % 2 = 0 → PhiT1 k x.1 x.2 ≤ (pp k : ℤ) - 3 * aa k - 3 * cc k + (VV k : ℤ) ^ 2 - 6 * ss k - 6) := by
  sorry

/-! ## The count -/

/-- the five families are pairwise disjoint and each is injective -/
theorem Gset_card {k : ℕ} (h : Side k) (hb : Big k) :
    (Gset k).card = 2 * (IS k).card + 2 * (IT02 k).card + (IT1 k).card := by
  sorry

/-- the cuts of the middle third cost at most `3 Λ` positions -/
theorem card_IT1 {k : ℕ} (h : Side k) (hb : Big k) : (IT1all k).card ≤ (IT1 k).card + 3 * Lam k := by
  sorry

theorem card_rows {k : ℕ} (h : Side k) :
    mm k ≤ (rowsS k).card + 16
      ∧ mm k ≤ 2 * ((rowsC k).filter (fun r => r % 4 = 1 ∨ r % 4 = 2)).card + 72
      ∧ mm k ≤ ((rowsC k).filter (fun r => 1 ≤ r)).card + 37 := by
  sorry

/-- **the count**: at least `3 b / 4` formula digits -/
theorem count_main {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : 3 * 2 ^ k ≤ 4 * (Gset k).card := by
  have h := side_of_ge hk h4
  have hb := big_of_ge hk h4
  have hG := Gset_card h hb
  have h1 := card_IT1 h hb
  obtain ⟨r1, r2, r3⟩ := card_rows h
  have hf := final_ineq hk h4
  have cS : (IS k).card = ss k * (rowsS k).card := by
    unfold IS; rw [Finset.card_product, Finset.card_range]
  have c02 : (IT02 k).card = ss k * ((rowsC k).filter (fun r => r % 4 = 1 ∨ r % 4 = 2)).card := by
    unfold IT02; rw [Finset.card_product, Finset.card_range]
  have c1 : (IT1all k).card = ss k * ((rowsC k).filter (fun r => 1 ≤ r)).card := by
    unfold IT1all; rw [Finset.card_product, Finset.card_range]
  have e1 : ss k * mm k ≤ (IS k).card + 16 * ss k := by
    rw [cS]; nlinarith [Nat.mul_le_mul_left (ss k) r1]
  have e2 : ss k * mm k ≤ 2 * (IT02 k).card + 72 * ss k := by
    rw [c02]; nlinarith [Nat.mul_le_mul_left (ss k) r2]
  have e3 : ss k * mm k ≤ (IT1all k).card + 37 * ss k := by
    rw [c1]; nlinarith [Nat.mul_le_mul_left (ss k) r3]
  rw [hG]
  omega

end F6A
