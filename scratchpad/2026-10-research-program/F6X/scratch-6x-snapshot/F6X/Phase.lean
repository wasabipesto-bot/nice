import F6X.Rows

/-!
# F6X.Phase: the two new families are injective and disjoint from `Gset` and from each other
(BLUEPRINT-F6X §4). The digit formulas are those of `F6A` (`fT0`, `fT2`); only the rows are new.
-/

namespace F6X

open F6A Finset

/-- family T00: no carry, and the phase lies in the gap between bands 2 and 3 of `F6A` -/
theorem ph_T00 {k : ℕ} (h : Side k) (hb : Big k) (t1 : 0 ≤ bT1hi k) {x : ℕ × ℕ} (hx : x ∈ IT00 k) :
    fT0 k x = ((yT0 k x.1 x.2) % pp k).toNat ∧
    ∃ Φ : ℤ, 3 * (fT0 k x : ℤ) ≡ Φ [ZMOD pp k] ∧ bT1hi k < Φ ∧ Φ < bS0lo k := by
  sorry

theorem injOn_T00 {k : ℕ} (h : Side k) (hb : Big k) (t1 : 0 ≤ bT1hi k) :
    Set.InjOn (fT0 k) (IT00 k) := by
  sorry

/-- family T23: the phase, carry included and turned down by `p`, lies between band 1 and the lowest phase of
the odd rows of the middle third -/
theorem ph_T23 {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IT23 k) :
    ∃ Φ : ℤ, 3 * (fT2 k x : ℤ) ≡ Φ [ZMOD pp k] ∧ bS1hi k < Φ ∧ Φ < lowT1 k 1 := by
  sorry

theorem injOn_T23 {k : ℕ} (h : Side k) (hb : Big k) : Set.InjOn (fT2 k) (IT23 k) := by
  sorry

/-- every value of `F6A`'s set has its phase in one of three zones: band 1; the odd rows of the middle third
(above `cutA` and above `lowT1 1`); bands 3 to 8 -/
theorem ph_Gset {k : ℕ} (h : Side k) (hb : Big k) {v : ℕ} (hv : v ∈ Gset k) :
    ∃ Φ : ℤ, 3 * (v : ℤ) ≡ Φ [ZMOD pp k] ∧
      ((bS1lo k ≤ Φ ∧ Φ ≤ bS1hi k) ∨ (cutA k ≤ Φ ∧ lowT1 k 1 ≤ Φ ∧ Φ ≤ bT1hi k)
        ∨ (bS0lo k ≤ Φ ∧ Φ < bS1lo k + pp k)) := by
  sorry

/-- the lowest phase of the odd rows of the middle third is below their top -/
theorem lowT1_le {k : ℕ} (h : Side k) (hb : Big k) : lowT1 k 1 ≤ bT1hi k := by
  sorry

/-- two sets of values are disjoint when their phases are separated (`F6A.disj_of_ph` for sets of values) -/
theorem disj_vals {k : ℕ} {A B : Finset ℕ} (PA PB : ℤ → Prop)
    (hA : ∀ v ∈ A, ∃ Φ : ℤ, 3 * (v : ℤ) ≡ Φ [ZMOD pp k] ∧ PA Φ)
    (hB : ∀ v ∈ B, ∃ Φ : ℤ, 3 * (v : ℤ) ≡ Φ [ZMOD pp k] ∧ PB Φ)
    (hsep : ∀ Φ Φ' : ℤ, PA Φ → PB Φ' → (Φ < Φ' ∧ Φ' < Φ + pp k) ∨ (Φ' < Φ ∧ Φ < Φ' + pp k)) :
    Disjoint A B := by
  rw [Finset.disjoint_left]
  intro v hv hv'
  obtain ⟨Φ, h1, h2⟩ := hA v hv
  obtain ⟨Φ', h1', h2'⟩ := hB v hv'
  rcases hsep Φ Φ' h2 h2' with ⟨a, b⟩ | ⟨a, b⟩
  · exact phase_sep h1 h1' a b rfl
  · exact phase_sep h1' h1 a b rfl

/-- **the seven families are pairwise disjoint and each is injective** -/
theorem GsetX_card {k : ℕ} (h : Side k) (hb : Big k) (t1 : 0 ≤ bT1hi k) :
    (GsetX k).card = (Gset k).card + (IT00 k).card + (IT23 k).card := by
  obtain ⟨o1, o2, o3, o4, o5, o6, o7, o8, o9, o10, o11, o12, o13, o14, o15, o16⟩ := band_order h hb
  have hlow := lowT1_le h hb
  have pG : ∀ v ∈ Gset k, ∃ Φ : ℤ, 3 * (v : ℤ) ≡ Φ [ZMOD pp k] ∧
      ((bS1lo k ≤ Φ ∧ Φ ≤ bS1hi k) ∨ (cutA k ≤ Φ ∧ lowT1 k 1 ≤ Φ ∧ Φ ≤ bT1hi k)
        ∨ (bS0lo k ≤ Φ ∧ Φ < bS1lo k + pp k)) := fun v hv => ph_Gset h hb hv
  have p00 : ∀ v ∈ (IT00 k).image (fT0 k), ∃ Φ : ℤ, 3 * (v : ℤ) ≡ Φ [ZMOD pp k]
      ∧ (bT1hi k < Φ ∧ Φ < bS0lo k) := by
    intro v hv
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hv
    exact (ph_T00 h hb t1 hx).2
  have p23 : ∀ v ∈ (IT23 k).image (fT2 k), ∃ Φ : ℤ, 3 * (v : ℤ) ≡ Φ [ZMOD pp k]
      ∧ (bS1hi k < Φ ∧ Φ < lowT1 k 1) := by
    intro v hv
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hv
    exact ph_T23 h hb hx
  have dG00 : Disjoint (Gset k) ((IT00 k).image (fT0 k)) :=
    disj_vals _ _ pG p00 (by
      rintro Φ Φ' (⟨a1, a2⟩ | ⟨a1, a2, a3⟩ | ⟨a1, a2⟩) ⟨b1, b2⟩
      · exact Or.inl ⟨by linarith, by linarith⟩
      · exact Or.inl ⟨by linarith, by linarith⟩
      · exact Or.inr ⟨by linarith, by linarith⟩)
  have dG23 : Disjoint (Gset k) ((IT23 k).image (fT2 k)) :=
    disj_vals _ _ pG p23 (by
      rintro Φ Φ' (⟨a1, a2⟩ | ⟨a1, a2, a3⟩ | ⟨a1, a2⟩) ⟨b1, b2⟩
      · exact Or.inl ⟨by linarith, by linarith⟩
      · exact Or.inr ⟨by linarith, by linarith⟩
      · exact Or.inr ⟨by linarith, by linarith⟩)
  have d0023 : Disjoint ((IT00 k).image (fT0 k)) ((IT23 k).image (fT2 k)) :=
    disj_vals _ _ p00 p23 (by
      rintro Φ Φ' ⟨a1, a2⟩ ⟨b1, b2⟩
      exact Or.inr ⟨by linarith, by linarith⟩)
  unfold GsetX
  rw [Finset.card_union_of_disjoint (by
        rw [Finset.disjoint_union_left]
        exact ⟨dG23, d0023⟩),
    Finset.card_union_of_disjoint dG00,
    Finset.card_image_of_injOn (injOn_T00 h hb t1), Finset.card_image_of_injOn (injOn_T23 h hb)]

end F6X
