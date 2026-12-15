import F6X.Phase

/-!
# F6X.Count: the count of the extended set from one evaluated inequality (BLUEPRINT-F6X §5)
-/

namespace F6X

open F6A Finset

/-- `F6A`'s count with the exact numbers of rows (no estimate of the rows, no size class) -/
theorem Gset_lower {k : ℕ} (h : Side k) (hb : Big k) :
    ss k * (2 * (rowsS k).card + 2 * ((rowsC k).filter (fun r => r % 4 = 1 ∨ r % 4 = 2)).card
        + ((rowsC k).filter (fun r => 1 ≤ r)).card) ≤ (Gset k).card + 3 * Lam k := by
  have hG := Gset_card h hb
  have h1 := card_IT1 h hb
  have cS : (IS k).card = ss k * (rowsS k).card := by
    unfold IS; rw [Finset.card_product, Finset.card_range]
  have c02 : (IT02 k).card = ss k * ((rowsC k).filter (fun r => r % 4 = 1 ∨ r % 4 = 2)).card := by
    unfold IT02; rw [Finset.card_product, Finset.card_range]
  have c1 : (IT1all k).card = ss k * ((rowsC k).filter (fun r => 1 ≤ r)).card := by
    unfold IT1all; rw [Finset.card_product, Finset.card_range]
  have e : ss k * (2 * (rowsS k).card + 2 * ((rowsC k).filter (fun r => r % 4 = 1 ∨ r % 4 = 2)).card
        + ((rowsC k).filter (fun r => 1 ≤ r)).card)
      = 2 * (IS k).card + 2 * (IT02 k).card + (IT1all k).card := by
    rw [cS, c02, c1]; ring
  rw [e, hG]
  omega

/-- **the count**: an evaluated certificate gives at least `3 b / 4` digit values -/
theorem count_X {k : ℕ} (c : Cert k) : 3 * 2 ^ k ≤ 4 * (GsetX k).card := by
  have h1 := GsetX_card c.side c.big c.t1
  have h2 := Gset_lower c.side c.big
  have h3 := card_IT00 k
  have h4 := card_IT23 k
  have h5 := c.cnt
  unfold boundX at h5
  rw [h1, h3, h4]
  omega

end F6X
