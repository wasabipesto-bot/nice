import F6X.Phase

/-! model proofs for leg P (a feasibility probe of the designer for the riskiest statement, `ph_T00`, and for
`lowT1_le`; NOT part of the skeleton: the statements in `F6X/Phase.lean` keep their `sorry`).
`ph_T00'` is `F6A.ct_ph_T0` (Count.lean l. 114–181) with the band replaced by the window of `mem_IT00`. -/

namespace F6X
open F6A Finset

theorem lowT1_le' {k : ℕ} (h : Side k) (hb : Big k) : lowT1 k 1 ≤ bT1hi k := by
  obtain ⟨hp1, he2, h21, h10, -, -, -⟩ := ct_basic h hb
  have hM : (0 : ℤ) ≤ ((mm k / 2 : ℕ) : ℤ) := by positivity
  have hm0 : (0 : ℤ) ≤ mm k := by positivity
  have hs0 : (0 : ℤ) ≤ ss k := by positivity
  have h1 : 0 ≤ ((mm k / 2 : ℕ) : ℤ) * (e1 k + 6 * mm k) := mul_nonneg hM (by linarith)
  unfold lowT1 bT1hi
  simp only [Nat.cast_one]
  linarith

theorem ph_T00' {k : ℕ} (h : Side k) (hb : Big k) (t1 : 0 ≤ bT1hi k) {x : ℕ × ℕ} (hx : x ∈ IT00 k) :
    fT0 k x = ((yT0 k x.1 x.2) % pp k).toNat ∧
    ∃ Φ : ℤ, 3 * (fT0 k x : ℤ) ≡ Φ [ZMOD pp k] ∧ bT1hi k < Φ ∧ Φ < bS0lo k := by
  obtain ⟨hi, hrC, hr4, hlo, hhi⟩ := mem_IT00 hx
  obtain ⟨i, r⟩ := x
  dsimp only at hi hrC hr4 hlo hhi ⊢
  have hr : r < mm k := mem_rowsC_lt hrC
  obtain ⟨o1, o2, o3, o4, o5, o6, o7, o8, o9, o10, o11, o12, o13, o14, o15, o16⟩ := band_order h hb
  obtain ⟨hp1, he2, h21, h10, -, -, hm4⟩ := ct_basic h hb
  have hr4' : (r : ℤ) = 4 * ((r / 4 : ℕ) : ℤ) + ((r % 4 : ℕ) : ℤ) := by
    exact_mod_cast (Nat.div_add_mod r 4).symm
  obtain ⟨hYc, hYp⟩ := toNat_emod hp1 (yT0 k i r)
  set Y := (yT0 k i r % (pp k : ℤ)).toNat with hY
  have hmod : 3 * (Y : ℤ) ≡ PhiT0 k i r [ZMOD pp k] := by
    have h1 : (Y : ℤ) ≡ yT0 k i r [ZMOD pp k] := by rw [hYc]; exact Int.mod_modEq _ _
    refine (h1.mul_left 3).trans (Int.modEq_iff_dvd.2 ⟨-((r / 4 : ℕ) : ℤ), ?_⟩)
    unfold PhiT0 yT0 e0
    linear_combination (-3 * (v0 k : ℤ)) * hr4'
  -- no carry: `3 Y ≤ Φ + 2p` (the phase is positive by `t1`), then `car` through the chain of the bands
  obtain ⟨j, hj⟩ := Int.modEq_iff_dvd.1 hmod
  have hp0 : (0 : ℤ) < pp k := by exact_mod_cast hp1
  have hYp' : (Y : ℤ) < pp k := by exact_mod_cast hYp
  have hY0 : (0 : ℤ) ≤ Y := by positivity
  have hjl : -2 ≤ j := by
    by_contra hjc
    have : (pp k : ℤ) * j ≤ (pp k : ℤ) * (-3) := mul_le_mul_of_nonneg_left (by omega) hp0.le
    linarith
  have h3Y : 3 * (Y : ℤ) ≤ PhiT0 k i r + 2 * pp k := by
    have : (pp k : ℤ) * (-2) ≤ (pp k : ℤ) * j := mul_le_mul_of_nonneg_left hjl hp0.le
    linarith
  have hcar := hb.car
  have hrm : (r : ℤ) + 1 ≤ mm k := by omega
  have hYz : (Y : ℤ) + v0 k + r + 2 ≤ pp k := by linarith
  have hYA : Y + (v0 k + r) + 2 ≤ pp k := by omega
  have hnc : pp k ^ 2 * Y + (pp k + 1) * lT0 k r < pp k ^ 3 := by
    unfold lT0
    have h1 : pp k ^ 2 * (Y + (v0 k + r) + 2) ≤ pp k ^ 2 * pp k := Nat.mul_le_mul_left _ hYA
    have h2 : pp k * ((v0 k + r) + 2) ≤ pp k * pp k := Nat.mul_le_mul_left _ (by omega)
    nlinarith
  have hf : fT0 k (i, r) = Y := cdig_nocarry hnc
  refine ⟨hf, PhiT0 k i r, ?_, hlo, hhi⟩
  rw [hf]; exact hmod

end F6X
