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

theorem injOn_T00 {k : ℕ} (h : Side k) (hb : Big k) (t1 : 0 ≤ bT1hi k) :
    Set.InjOn (fT0 k) (IT00 k) := by
  rintro ⟨i, r⟩ hx ⟨i', r'⟩ hx' he
  have hx0 : (i, r) ∈ IT00 k := mem_coe.1 hx
  have hx0' : (i', r') ∈ IT00 k := mem_coe.1 hx'
  have h1 := (ph_T00 h hb t1 hx0).1
  have h2 := (ph_T00 h hb t1 hx0').1
  rw [h1, h2] at he
  dsimp only at he
  obtain ⟨hi, hrC, -, -, -⟩ := mem_IT00 hx0
  obtain ⟨hi', hrC', -, -, -⟩ := mem_IT00 hx0'
  dsimp only at hi hrC hi' hrC'
  have hr : r < mm k := mem_rowsC_lt hrC
  have hr' : r' < mm k := mem_rowsC_lt hrC'
  obtain ⟨hp1, he2, h21, h10, -, -, -⟩ := ct_basic h hb
  have hm : yT0 k i r % (pp k : ℤ) = yT0 k i' r' % (pp k : ℤ) := by
    rw [← (toNat_emod hp1 (yT0 k i r)).1, ← (toNat_emod hp1 (yT0 k i' r')).1, he]
  have h12 : 12 * (v0 k : ℤ) = pp k + e0 k := by unfold e0; ring
  obtain ⟨rfl, rfl⟩ := inj_T0 (a := (aa k : ℤ)) h12 (e_facts h).1 hb.e0lb (by linarith) hb.sz
    hi hi' hr hr' hm
  rfl

/-- family T23: the phase, carry included and turned down by `p`, lies between band 1 and the lowest phase of
the odd rows of the middle third -/
theorem ph_T23 {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IT23 k) :
    ∃ Φ : ℤ, 3 * (fT2 k x : ℤ) ≡ Φ [ZMOD pp k] ∧ bS1hi k < Φ ∧ Φ < lowT1 k 1 := by
  obtain ⟨hi, hrC, hr4, hlo, hhi⟩ := mem_IT23 hx
  obtain ⟨i, r⟩ := x
  dsimp only at hi hrC hr4 hlo hhi ⊢
  obtain ⟨hp1, -, -, -, -, -, -⟩ := ct_basic h hb
  obtain ⟨cy, hc0, hc1, hc⟩ := cdig_phase hp1 (yT2 k i r) (lT2 k r)
  have hr4' : (r : ℤ) = 4 * ((r / 4 : ℕ) : ℤ) + ((r % 4 : ℕ) : ℤ) := by
    exact_mod_cast (Nat.div_add_mod r 4).symm
  -- the representative is the phase with its carry, one turn down
  refine ⟨PhiT2 k i r + 3 * cy - pp k,
    hc.trans (Int.modEq_iff_dvd.2 ⟨-((r / 4 : ℕ) : ℤ) - 1, ?_⟩), ?_, ?_⟩
  · unfold PhiT2 yT2 e2
    linear_combination (-3 * (v2 k : ℤ)) * hr4'
  · linarith
  · linarith

theorem injOn_T23 {k : ℕ} (h : Side k) (hb : Big k) : Set.InjOn (fT2 k) (IT23 k) := by
  rintro ⟨i, r⟩ hx ⟨i', r'⟩ hx' he
  obtain ⟨hi, hrC, hr4, -, -⟩ := mem_IT23 (mem_coe.1 hx)
  obtain ⟨hi', hrC', hr4', -, -⟩ := mem_IT23 (mem_coe.1 hx')
  dsimp only at hi hrC hr4 hi' hrC' hr4'
  have hr : r < mm k := mem_rowsC_lt hrC
  have hr' : r' < mm k := mem_rowsC_lt hrC'
  obtain ⟨hp1, h12, hlb, he2, hsz⟩ := ct_T2 h hb
  have he' : cdig (pp k) ((cc k : ℤ) + i + r * v2 k + r.choose 2) (lT2 k r)
      = cdig (pp k) ((cc k : ℤ) + i' + r' * v2 k + r'.choose 2) (lT2 k r') := he
  obtain ⟨rfl, rfl⟩ := inj_T2 (lT2 k) hp1 h12 hlb he2 hsz hi hi' hr hr' (by omega) (by omega) he'
  rfl

/-- every value of `F6A`'s set has its phase in one of three zones: band 1; the odd rows of the middle third
(above `cutA` and above `lowT1 1`); bands 3 to 8 -/
theorem ph_Gset {k : ℕ} (h : Side k) (hb : Big k) {v : ℕ} (hv : v ∈ Gset k) :
    ∃ Φ : ℤ, 3 * (v : ℤ) ≡ Φ [ZMOD pp k] ∧
      ((bS1lo k ≤ Φ ∧ Φ ≤ bS1hi k) ∨ (cutA k ≤ Φ ∧ lowT1 k 1 ≤ Φ ∧ Φ ≤ bT1hi k)
        ∨ (bS0lo k ≤ Φ ∧ Φ < bS1lo k + pp k)) := by
  obtain ⟨o1, o2, o3, o4, o5, o6, o7, o8, o9, o10, o11, o12, o13, o14, o15, o16⟩ := band_order h hb
  unfold Gset at hv
  simp only [Finset.mem_union, Finset.mem_image] at hv
  rcases hv with ((((⟨x, hx, rfl⟩ | ⟨x, hx, rfl⟩) | ⟨x, hx, rfl⟩) | ⟨x, hx, rfl⟩) | ⟨x, hx, rfl⟩)
  · -- S0: bands 3
    obtain ⟨Φ, hm, a, b⟩ := ph_S0 h hb hx
    exact ⟨Φ, hm, Or.inr (Or.inr ⟨a, by linarith⟩)⟩
  · -- S1: band 1
    obtain ⟨Φ, hm, a, b⟩ := ph_S1 h hb hx
    exact ⟨Φ, hm, Or.inl ⟨a, b⟩⟩
  · -- T0: bands 4 and 7
    obtain ⟨Φ, hm, hb'⟩ := (ph_T0 h hb hx).2
    refine ⟨Φ, hm, Or.inr (Or.inr ?_)⟩
    rcases hb' with ⟨a, b⟩ | ⟨a, b⟩ <;> constructor <;> linarith
  · -- T1: `ph_T1`'s proof, keeping the lower end `lowT1 k 1` on odd rows
    unfold IT1 at hx
    have hx' : x ∈ IT1all k := (mem_filter.1 hx).1
    have hsel : selT1 k x := (mem_filter.1 hx).2
    obtain ⟨hmod, hlow, -⟩ := phT1_pre h hb hx'
    obtain ⟨i, r⟩ := x
    dsimp only at hmod hlow
    unfold IT1all rowsC at hx'
    simp only [mem_product, mem_range, mem_filter] at hx'
    obtain ⟨hi, ⟨hr, -, -, -⟩, -⟩ := hx'
    obtain ⟨hp1, he2, h21, -, -, -, -⟩ := ct_basic h hb
    have he1 : 0 ≤ e1 k := le_trans he2 h21
    obtain ⟨cy, hc0, hc1, hc⟩ := cdig_phase hp1 (yT1 k i r) (lT1 k r)
    refine ⟨PhiT1 k i r + 3 * cy, hc.trans (Int.ModEq.add_right _ hmod), ?_⟩
    unfold selT1 at hsel
    dsimp only at hsel
    split_ifs at hsel with hodd
    · right; left
      rw [hodd] at hlow
      refine ⟨by linarith, by linarith, ?_⟩
      have hqe0 : 0 ≤ ((r / 2 : ℕ) : ℤ) * e1 k := mul_nonneg (by positivity) he1
      have hC0 : (0 : ℤ) ≤ ((r.choose 2 : ℕ) : ℤ) := by positivity
      have hi' : (i : ℤ) + 1 ≤ ss k := by omega
      unfold bT1hi PhiT1
      rw [hodd]
      simp only [Nat.cast_one]
      linarith
    · right; right
      exact ⟨by linarith [hsel.1], by linarith [hsel.2]⟩
  · -- T2: bands 5 and 8
    obtain ⟨Φ, hm, hb'⟩ := ph_T2 h hb hx
    refine ⟨Φ, hm, Or.inr (Or.inr ?_)⟩
    rcases hb' with ⟨a, b⟩ | ⟨a, b⟩ <;> constructor <;> linarith

/-- the lowest phase of the odd rows of the middle third is below their top -/
theorem lowT1_le {k : ℕ} (h : Side k) (hb : Big k) : lowT1 k 1 ≤ bT1hi k := by
  obtain ⟨hp1, he2, h21, h10, -, -, -⟩ := ct_basic h hb
  have hM : (0 : ℤ) ≤ ((mm k / 2 : ℕ) : ℤ) := by positivity
  have hm0 : (0 : ℤ) ≤ mm k := by positivity
  have hs0 : (0 : ℤ) ≤ ss k := by positivity
  have h1 : 0 ≤ ((mm k / 2 : ℕ) : ℤ) * (e1 k + 6 * mm k) := mul_nonneg hM (by linarith)
  unfold lowT1 bT1hi
  simp only [Nat.cast_one]
  linarith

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
