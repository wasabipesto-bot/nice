import F6X.Defs
open Finset F6A F6X

#check @Finset.card_filter
#check @Finset.sum_product
#check @Finset.sum_product_right
#check @Finset.sum_boole
#check @Nat.card_Ico
#check @Finset.card_eq_sum_ones
#check @Finset.card_sigma
#check @Finset.card_biUnion
#check @Finset.filter_filter
#check @Finset.filter_product
#check @Nat.choose_two_right
#check @Int.toNat_of_nonneg
#check @Int.self_le_toNat
#check @Int.toNat_lt
#check @Int.lt_toNat
#check @Int.le_toNat
#check @Int.ediv_mul_le
#check @Int.lt_ediv_add_one_mul_self
#check @Int.ModEq.add_right
#check @Int.modEq_iff_dvd
#check @Int.emod_emod_of_dvd
#check @Int.ModEq.sub_right
#check @Int.modEq_sub
#check @Nat.findGreatest_eq_iff
#check @F6A.ct_basic
#check @F6A.toNat_emod
#check @F6A.cdig_nocarry
#check @F6A.cdig_phase
#check @F6A.inj_T0
#check @F6A.inj_T2
#check @F6A.phT1_pre
#check @F6A.band_order
#check @F6A.ph_S0
#check @F6A.ct_quarter

-- omega on the row windows (the model of mem_IT00 / mem_IT23)
example (x y : ℤ) (s i : ℕ) (h1 : ((x - y) / 6 + 1).toNat ≤ i) : x - 6 * (i : ℤ) < y := by omega
example (x z : ℤ) (s i : ℕ) (h2 : i < min s ((x - z + 5) / 6).toNat) : z < x - 6 * (i : ℤ) ∧ i < s := by omega
example (x y : ℤ) (i : ℕ) (h1 : ((y - x) / 3 + 1).toNat ≤ i) : y < x + 3 * (i : ℤ) := by omega
example (x z : ℤ) (s i : ℕ) (h2 : i < min s ((z - 1 - x) / 3).toNat) : x + 3 * (i : ℤ) + 3 < z ∧ i < s := by omega

-- the row count of one row (the model of card_rowwise)
example (s lo hi : ℕ) (h : hi ≤ s) : ((range s).filter (fun i => lo ≤ i ∧ i < hi)).card = hi - lo := by
  have : (range s).filter (fun i => lo ≤ i ∧ i < hi) = Finset.Ico lo hi := by
    ext i; simp only [mem_filter, mem_range, mem_Ico]; omega
  rw [this, Nat.card_Ico]

-- base00_eq (model): the phase of F6A on a row ≡ 0 (mod 4)
example (k r i : ℕ) (hr : r % 4 = 0) : PhiT0 k i r = base00 k r - 6 * i := by
  unfold PhiT0 base00
  rw [hr, Nat.choose_two_right]
  push_cast
  ring
