import F6A.Inj
import F6A.Params

/-!
# F6A.Count: the five families are injective and pairwise disjoint; the count
(BLUEPRINT-F6A §6; replaces PROOF-v1 §5 and Theorem 7.1). No digit of any number appears here: the objects are
the formula digits `fS0 … fT2` on the index sets.
-/

namespace F6A

open Finset

/-! ## Auxiliary facts (leg C) -/

/-- `p ≥ 1`, `0 ≤ e₂ ≤ e₁ ≤ e₀`, `m ≥ 40`, `s ≥ 2`, `4 ∣ m` (auxiliary, leg C) -/
theorem ct_basic {k : ℕ} (h : Side k) (hb : Big k) :
    1 ≤ pp k ∧ 0 ≤ e2 k ∧ e2 k ≤ e1 k ∧ e1 k ≤ e0 k ∧ 40 ≤ mm k ∧ 2 ≤ ss k ∧ 4 ∣ mm k := by
  obtain ⟨-, h2, h1, -⟩ := e_facts h
  have hV : (0 : ℤ) ≤ VV k := by positivity
  exact ⟨(pp_basic h).1, hb.e2nn, by rw [h2, h1]; linarith, by rw [h1]; linarith, (m_dvd h).2, h.s2,
    (m_dvd h).1⟩

/-- `⌊r/4⌋ ≤ m/4` and `3 C(r, 2) ≤ (m/4)(6m)` for `r < m`, `4 ∣ m` (auxiliary, leg C) -/
theorem ct_quarter {r m : ℕ} (hr : r < m) (h4 : 4 ∣ m) :
    ((r / 4 : ℕ) : ℤ) ≤ ((m / 4 : ℕ) : ℤ) ∧ 3 * ((r.choose 2 : ℕ) : ℤ) ≤ ((m / 4 : ℕ) : ℤ) * (6 * m) := by
  obtain ⟨M, rfl⟩ := h4
  have hM : 4 * M / 4 = M := by omega
  rw [hM]
  have hc : 2 * r.choose 2 ≤ r * r := by
    rw [Nat.choose_two_right]
    have : r * (r - 1) ≤ r * r := Nat.mul_le_mul_left _ (Nat.sub_le _ _)
    omega
  have hrr : r * r ≤ 4 * M * (4 * M) := Nat.mul_le_mul hr.le hr.le
  constructor
  · exact_mod_cast (by omega : r / 4 ≤ M)
  · have : 3 * r.choose 2 ≤ M * (6 * (4 * M)) := by nlinarith
    exact_mod_cast this

/-- `⌊r/2⌋ ≤ m/2` and `6 C(r, 2) ≤ (m/2)(6m)` for `r < m`, `4 ∣ m` (auxiliary, leg C) -/
theorem ct_half {r m : ℕ} (hr : r < m) (h4 : 4 ∣ m) :
    ((r / 2 : ℕ) : ℤ) ≤ ((m / 2 : ℕ) : ℤ) ∧ 6 * ((r.choose 2 : ℕ) : ℤ) ≤ ((m / 2 : ℕ) : ℤ) * (6 * m) := by
  obtain ⟨M, rfl⟩ := h4
  have hM : 4 * M / 2 = 2 * M := by omega
  rw [hM]
  have hc : 2 * r.choose 2 ≤ r * r := by
    rw [Nat.choose_two_right]
    have : r * (r - 1) ≤ r * r := Nat.mul_le_mul_left _ (Nat.sub_le _ _)
    omega
  have hrr : r * r ≤ 4 * M * (4 * M) := Nat.mul_le_mul hr.le hr.le
  constructor
  · exact_mod_cast (by omega : r / 2 ≤ 2 * M)
  · have : 6 * r.choose 2 ≤ 2 * M * (6 * (4 * M)) := by nlinarith
    exact_mod_cast this

/-- the hypotheses of `inj_T1`, `inj_T1y` for the parameters of `k` (auxiliary, leg C) -/
theorem ct_T1 {k : ℕ} (h : Side k) (hb : Big k) :
    1 ≤ pp k ∧ 6 * ((v0 k + v2 k : ℕ) : ℤ) = pp k + e1 k ∧ (ss k : ℤ) ≤ e1 k + 30 ∧ 0 ≤ e1 k
      ∧ (mm k : ℤ) * (e1 k + 12 * mm k) + 6 * ss k + 6 < pp k := by
  obtain ⟨hp1, he2, h21, h10, -, hs2, -⟩ := ct_basic h hb
  have hm := mul_le_mul_of_nonneg_left h10 (by positivity : (0 : ℤ) ≤ mm k)
  have hs : (2 : ℤ) ≤ ss k := by exact_mod_cast hs2
  have := hb.sz
  refine ⟨hp1, by unfold e1; push_cast; ring, hb.e1lb, by linarith, ?_⟩
  linarith

/-- the hypotheses of `inj_T2` for the parameters of `k` (auxiliary, leg C) -/
theorem ct_T2 {k : ℕ} (h : Side k) (hb : Big k) :
    1 ≤ pp k ∧ 12 * (v2 k : ℤ) = pp k + e2 k ∧ (ss k : ℤ) ≤ e2 k + 66 ∧ 0 ≤ e2 k
      ∧ (mm k : ℤ) * (e2 k + 12 * mm k) + 12 * ss k + 12 < pp k := by
  obtain ⟨hp1, he2, h21, h10, -, hs2, -⟩ := ct_basic h hb
  have hm := mul_le_mul_of_nonneg_left (le_trans h21 h10) (by positivity : (0 : ℤ) ≤ mm k)
  have hs : (2 : ℤ) ≤ ss k := by exact_mod_cast hs2
  have := hb.sz
  refine ⟨hp1, by unfold e2; ring, hb.e2lb, he2, ?_⟩
  linarith

/-- `yT1` with `w = v₀ + v₂` as one natural number (auxiliary, leg C) -/
theorem yT1_w (k i r : ℕ) :
    yT1 k i r = dd k + i - r * ((v0 k + v2 k : ℕ) : ℤ) - 2 * r.choose 2 := by
  unfold yT1; push_cast; ring

/-! ## Injectivity inside a family -/

theorem injOn_S0 {k : ℕ} (h : Side k) (hb : Big k) : Set.InjOn (fS0 k) (IS k) := by
  rintro ⟨i, r⟩ hx ⟨i', r'⟩ hx' he
  unfold IS rowsS at hx hx'
  simp only [mem_coe, mem_product, mem_range, mem_filter] at hx hx'
  obtain ⟨hi, hr, -, -⟩ := hx
  obtain ⟨hi', hr', -, -⟩ := hx'
  have hp1 := (pp_basic h).1
  obtain ⟨hJ, -, hst⟩ := J_st h
  have hsz : ss k * mm k + 3 * mm k < pp k := by have := hb.szS; unfold EE at this; exact this
  have he' : sdig (pp k) (yS0 k i r) 1 = sdig (pp k) (yS0 k i' r') 1 := he
  have hy := sdig_inj hp1 he'
  obtain ⟨rfl, rfl⟩ := inj_S0 (y0 := 2 * (hh k : ℤ)) hp1 hst hJ hsz hi hi' hr hr' hy
  rfl

theorem injOn_S1 {k : ℕ} (h : Side k) (hb : Big k) : Set.InjOn (fS1 k) (IS k) := by
  rintro ⟨i, r⟩ hx ⟨i', r'⟩ hx' he
  unfold IS rowsS at hx hx'
  simp only [mem_coe, mem_product, mem_range, mem_filter] at hx hx'
  obtain ⟨hi, hr, -, -⟩ := hx
  obtain ⟨hi', hr', -, -⟩ := hx'
  have hp1 := (pp_basic h).1
  obtain ⟨hJ, -, hst⟩ := J_st h
  have hsz : ss k * mm k + 3 * mm k < pp k := by have := hb.szS; unfold EE at this; exact this
  have he' : sdig (pp k) (yS1 k i r) (pp k - 1) = sdig (pp k) (yS1 k i' r') (pp k - 1) := he
  have hy := sdig_inj hp1 he'
  obtain ⟨rfl, rfl⟩ := inj_S1 (y0 := (y10 k : ℤ)) hp1 hst hJ hsz hi hi' hr hr' hy
  rfl

/-- the statement of `ph_T0`, proved here because `injOn_T0` uses it (auxiliary, leg C) -/
theorem ct_ph_T0 {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IT02 k) :
    fT0 k x = ((yT0 k x.1 x.2) % pp k).toNat ∧
    ∃ Φ : ℤ, 3 * (fT0 k x : ℤ) ≡ Φ [ZMOD pp k]
      ∧ ((bT0lo k 1 ≤ Φ ∧ Φ ≤ bT0hi k 1) ∨ (bT0lo k 2 ≤ Φ ∧ Φ ≤ bT0hi k 2)) := by
  obtain ⟨i, r⟩ := x
  dsimp only
  unfold IT02 rowsC at hx
  simp only [mem_product, mem_range, mem_filter] at hx
  obtain ⟨hi, ⟨hr, -, -, -⟩, hq⟩ := hx
  obtain ⟨hp1, he2, h21, h10, -, -, hm4⟩ := ct_basic h hb
  have he0 : 0 ≤ e0 k := by linarith
  obtain ⟨hqM, hC⟩ := ct_quarter hr hm4
  have hqe : ((r / 4 : ℕ) : ℤ) * e0 k ≤ ((mm k / 4 : ℕ) : ℤ) * e0 k :=
    mul_le_mul_of_nonneg_right hqM he0
  have hqe0 : 0 ≤ ((r / 4 : ℕ) : ℤ) * e0 k := mul_nonneg (by positivity) he0
  have hC0 : (0 : ℤ) ≤ ((r.choose 2 : ℕ) : ℤ) := by positivity
  have hi' : (i : ℤ) + 1 ≤ ss k := by omega
  have hi0 : (0 : ℤ) ≤ i := by positivity
  have hv0 : (0 : ℤ) ≤ v0 k := by positivity
  have hr4 : (r : ℤ) = 4 * ((r / 4 : ℕ) : ℤ) + ((r % 4 : ℕ) : ℤ) := by
    exact_mod_cast (Nat.div_add_mod r 4).symm
  -- the band of the phase
  have hband : (bT0lo k 1 ≤ PhiT0 k i r ∧ PhiT0 k i r ≤ bT0hi k 1)
      ∨ (bT0lo k 2 ≤ PhiT0 k i r ∧ PhiT0 k i r ≤ bT0hi k 2) := by
    rcases hq with hρ | hρ
    · left; unfold bT0lo bT0hi PhiT0; rw [hρ]; simp only [Nat.cast_one, Nat.cast_ofNat]; constructor <;> linarith
    · right; unfold bT0lo bT0hi PhiT0; rw [hρ]; simp only [Nat.cast_one, Nat.cast_ofNat]; constructor <;> linarith
  have hlo : bT0lo k 1 ≤ PhiT0 k i r ∧ PhiT0 k i r ≤ bT0hi k 2 := by
    have a1 : bT0lo k 1 ≤ bT0lo k 2 := by unfold bT0lo; simp only [Nat.cast_one, Nat.cast_ofNat]; linarith
    have a2 : bT0hi k 1 ≤ bT0hi k 2 := by unfold bT0hi; simp only [Nat.cast_one, Nat.cast_ofNat]; linarith
    rcases hband with ⟨b1, b2⟩ | ⟨b1, b2⟩ <;> constructor <;> linarith
  have hpos : 0 < bT0lo k 1 := by
    have := hb.c3
    unfold bS0hi at this
    have : (0 : ℤ) ≤ EE k := by positivity
    have : (0 : ℤ) ≤ mm k := by positivity
    linarith
  obtain ⟨hYc, hYp⟩ := toNat_emod hp1 (yT0 k i r)
  set Y := (yT0 k i r % (pp k : ℤ)).toNat with hY
  have hmod : 3 * (Y : ℤ) ≡ PhiT0 k i r [ZMOD pp k] := by
    have h1 : (Y : ℤ) ≡ yT0 k i r [ZMOD pp k] := by rw [hYc]; exact Int.mod_modEq _ _
    refine (h1.mul_left 3).trans (Int.modEq_iff_dvd.2 ⟨-((r / 4 : ℕ) : ℤ), ?_⟩)
    unfold PhiT0 yT0 e0
    linear_combination (-3 * (v0 k : ℤ)) * hr4
  -- no carry: `3 Y ≤ Φ + 2p`, then `car`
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
  refine ⟨hf, PhiT0 k i r, ?_, hband⟩
  rw [hf]; exact hmod

theorem injOn_T0 {k : ℕ} (h : Side k) (hb : Big k) : Set.InjOn (fT0 k) (IT02 k) := by
  rintro ⟨i, r⟩ hx ⟨i', r'⟩ hx' he
  have h1 := (ct_ph_T0 h hb (mem_coe.1 hx)).1
  have h2 := (ct_ph_T0 h hb (mem_coe.1 hx')).1
  rw [h1, h2] at he
  dsimp only at he
  unfold IT02 rowsC at hx hx'
  simp only [mem_coe, mem_product, mem_range, mem_filter] at hx hx'
  obtain ⟨hi, ⟨hr, -, -, -⟩, -⟩ := hx
  obtain ⟨hi', ⟨hr', -, -, -⟩, -⟩ := hx'
  obtain ⟨hp1, he2, h21, h10, -, -, -⟩ := ct_basic h hb
  have hm : yT0 k i r % (pp k : ℤ) = yT0 k i' r' % (pp k : ℤ) := by
    rw [← (toNat_emod hp1 (yT0 k i r)).1, ← (toNat_emod hp1 (yT0 k i' r')).1, he]
  have h12 : 12 * (v0 k : ℤ) = pp k + e0 k := by unfold e0; ring
  obtain ⟨rfl, rfl⟩ := inj_T0 (a := (aa k : ℤ)) h12 (e_facts h).1 hb.e0lb (by linarith) hb.sz
    hi hi' hr hr' hm
  rfl

theorem injOn_T1 {k : ℕ} (h : Side k) (hb : Big k) : Set.InjOn (fT1 k) (IT1all k) := by
  rintro ⟨i, r⟩ hx ⟨i', r'⟩ hx' he
  unfold IT1all rowsC at hx hx'
  simp only [mem_coe, mem_product, mem_range, mem_filter] at hx hx'
  obtain ⟨hi, ⟨hr, -, -, -⟩, hr1⟩ := hx
  obtain ⟨hi', ⟨hr', -, -, -⟩, hr1'⟩ := hx'
  obtain ⟨hp1, h6, hlb, he1, hsz⟩ := ct_T1 h hb
  have he' : cdig (pp k) (dd k + i - r * ((v0 k + v2 k : ℕ) : ℤ) - 2 * r.choose 2) (lT1 k r)
      = cdig (pp k) (dd k + i' - r' * ((v0 k + v2 k : ℕ) : ℤ) - 2 * r'.choose 2) (lT1 k r') := by
    rw [← yT1_w, ← yT1_w]; exact he
  obtain ⟨rfl, rfl⟩ := inj_T1 (lT1 k) hp1 h6 hlb he1 hsz hi hi' hr hr' hr1 hr1' he'
  rfl

theorem injOn_T2 {k : ℕ} (h : Side k) (hb : Big k) : Set.InjOn (fT2 k) (IT02 k) := by
  rintro ⟨i, r⟩ hx ⟨i', r'⟩ hx' he
  unfold IT02 rowsC at hx hx'
  simp only [mem_coe, mem_product, mem_range, mem_filter] at hx hx'
  obtain ⟨hi, ⟨hr, -, -, -⟩, hq⟩ := hx
  obtain ⟨hi', ⟨hr', -, -, -⟩, hq'⟩ := hx'
  obtain ⟨hp1, h12, hlb, he2, hsz⟩ := ct_T2 h hb
  have he' : cdig (pp k) ((cc k : ℤ) + i + r * v2 k + r.choose 2) (lT2 k r)
      = cdig (pp k) ((cc k : ℤ) + i' + r' * v2 k + r'.choose 2) (lT2 k r') := he
  obtain ⟨rfl, rfl⟩ := inj_T2 (lT2 k) hp1 h12 hlb he2 hsz hi hi' hr hr' (by omega) (by omega) he'
  rfl

/-! ## Phases and bands -/

theorem ph_S0 {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IS k) :
    ∃ Φ : ℤ, 3 * (fS0 k x : ℤ) ≡ Φ [ZMOD pp k] ∧ bS0lo k ≤ Φ ∧ Φ ≤ bS0hi k := by
  obtain ⟨i, r⟩ := x
  unfold IS rowsS at hx
  simp only [mem_product, mem_range, mem_filter] at hx
  obtain ⟨hi, hr, -, -⟩ := hx
  have hp1 := (pp_basic h).1
  obtain ⟨cy, hc0, hc1, hc⟩ := sdig_phase hp1 (yS0 k i r) 1
  obtain ⟨u, hu⟩ := (hz_dvd h).1
  have hst : (3 * st k : ℤ) = mm k + 2 * JJ k * pp k := by exact_mod_cast (J_st h).2.2
  have h1 : (i + 1) * mm k ≤ EE k := Nat.mul_le_mul_right (mm k) hi
  have hiE : ((i : ℤ) + 1) * mm k ≤ EE k := by exact_mod_cast h1
  have hrm : (r : ℤ) + 1 ≤ mm k := by omega
  refine ⟨PhiS0 k i r + 3 * cy, ?_, ?_, ?_⟩
  · refine hc.trans (Int.modEq_iff_dvd.2 ⟨-2 * u - 2 * i * JJ k, ?_⟩)
    unfold PhiS0 yS0
    linear_combination (-2 : ℤ) * hu - (i : ℤ) * hst
  · unfold bS0lo PhiS0
    have : (0 : ℤ) ≤ i * mm k := by positivity
    have : (0 : ℤ) ≤ r := by positivity
    linarith
  · unfold bS0hi PhiS0
    linarith

theorem ph_S1 {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IS k) :
    ∃ Φ : ℤ, 3 * (fS1 k x : ℤ) ≡ Φ [ZMOD pp k] ∧ bS1lo k ≤ Φ ∧ Φ ≤ bS1hi k := by
  obtain ⟨i, r⟩ := x
  unfold IS rowsS at hx
  simp only [mem_product, mem_range, mem_filter] at hx
  obtain ⟨hi, hr, -, -⟩ := hx
  have hp1 := (pp_basic h).1
  have hs := h.s2
  have hm := (m_dvd h).2
  obtain ⟨cy, hc0, hc1, hc⟩ := sdig_phase hp1 (yS1 k i r) (pp k - 1)
  obtain ⟨u, hu⟩ := (hz_dvd h).2
  have hst : (3 * st k : ℤ) = mm k + 2 * JJ k * pp k := by exact_mod_cast (J_st h).2.2
  have hy10 : (y10 k : ℤ) = 2 * (zz k : ℤ) + ((ss k : ℤ) - 1) * st k + mm k - 1 := by
    unfold y10
    rw [Nat.cast_sub (by omega)]
    push_cast [Nat.cast_sub (by omega : 1 ≤ ss k)]
    ring
  have hE : (EE k : ℤ) = ss k * mm k := by unfold EE; push_cast; ring
  have h1 : (i + 1) * mm k ≤ EE k := Nat.mul_le_mul_right (mm k) hi
  have hiE : ((i : ℤ) + 1) * mm k ≤ EE k := by exact_mod_cast h1
  have hrm : (r : ℤ) + 1 ≤ mm k := by omega
  refine ⟨PhiS1 k i r + 3 * cy, ?_, ?_, ?_⟩
  · refine hc.trans (Int.modEq_iff_dvd.2 ⟨-2 * u - 2 * JJ k * ((ss k : ℤ) - 1 - i), ?_⟩)
    unfold PhiS1 yS1
    linear_combination (-2 : ℤ) * hu + (1 - (ss k : ℤ) + i) * hst - 3 * hy10 + hE
  · unfold bS1lo PhiS1
    linarith
  · unfold bS1hi PhiS1
    have : (0 : ℤ) ≤ i * mm k := by positivity
    have : (0 : ℤ) ≤ r := by positivity
    linarith

/-- third 0 has no carry on its used rows, and its phase lies in one of two bands -/
theorem ph_T0 {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IT02 k) :
    fT0 k x = ((yT0 k x.1 x.2) % pp k).toNat ∧
    ∃ Φ : ℤ, 3 * (fT0 k x : ℤ) ≡ Φ [ZMOD pp k]
      ∧ ((bT0lo k 1 ≤ Φ ∧ Φ ≤ bT0hi k 1) ∨ (bT0lo k 2 ≤ Φ ∧ Φ ≤ bT0hi k 2)) :=
  ct_ph_T0 h hb hx

theorem ph_T2 {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IT02 k) :
    ∃ Φ : ℤ, 3 * (fT2 k x : ℤ) ≡ Φ [ZMOD pp k]
      ∧ ((bT2lo k 1 ≤ Φ ∧ Φ ≤ bT2hi k 1) ∨ (bT2lo k 2 ≤ Φ ∧ Φ ≤ bT2hi k 2)) := by
  obtain ⟨i, r⟩ := x
  unfold IT02 rowsC at hx
  simp only [mem_product, mem_range, mem_filter] at hx
  obtain ⟨hi, ⟨hr, -, -, -⟩, hq⟩ := hx
  obtain ⟨hp1, he2, -, -, -, -, hm4⟩ := ct_basic h hb
  obtain ⟨cy, hc0, hc1, hc⟩ := cdig_phase hp1 (yT2 k i r) (lT2 k r)
  obtain ⟨hqM, hC⟩ := ct_quarter hr hm4
  have hqe : ((r / 4 : ℕ) : ℤ) * e2 k ≤ ((mm k / 4 : ℕ) : ℤ) * e2 k :=
    mul_le_mul_of_nonneg_right hqM he2
  have hqe0 : 0 ≤ ((r / 4 : ℕ) : ℤ) * e2 k := mul_nonneg (by positivity) he2
  have hC0 : (0 : ℤ) ≤ ((r.choose 2 : ℕ) : ℤ) := by positivity
  have hi' : (i : ℤ) + 1 ≤ ss k := by omega
  have hi0 : (0 : ℤ) ≤ i := by positivity
  have hr4 : (r : ℤ) = 4 * ((r / 4 : ℕ) : ℤ) + ((r % 4 : ℕ) : ℤ) := by
    exact_mod_cast (Nat.div_add_mod r 4).symm
  refine ⟨PhiT2 k i r + 3 * cy, hc.trans (Int.modEq_iff_dvd.2 ⟨-((r / 4 : ℕ) : ℤ), ?_⟩), ?_⟩
  · unfold PhiT2 yT2 e2
    linear_combination (-3 * (v2 k : ℤ)) * hr4
  · rcases hq with hρ | hρ
    · left; unfold bT2lo bT2hi PhiT2; rw [hρ]; simp only [Nat.cast_one, Nat.cast_ofNat]; constructor <;> linarith
    · right; unfold bT2lo bT2hi PhiT2; rw [hρ]; simp only [Nat.cast_one, Nat.cast_ofNat]; constructor <;> linarith

/-- the pre-carry phase of the middle third: `3 yT1 ≡ PhiT1`, and its range on rows of each parity -/
theorem phT1_pre {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IT1all k) :
    3 * yT1 k x.1 x.2 ≡ PhiT1 k x.1 x.2 [ZMOD pp k]
      ∧ lowT1 k (x.2 % 2) ≤ PhiT1 k x.1 x.2
      ∧ (x.2 % 2 = 0 → PhiT1 k x.1 x.2 ≤ (pp k : ℤ) - 3 * aa k - 3 * cc k + (VV k : ℤ) ^ 2 - 6 * ss k - 6) := by
  obtain ⟨i, r⟩ := x
  dsimp only
  unfold IT1all rowsC at hx
  simp only [mem_product, mem_range, mem_filter] at hx
  obtain ⟨hi, ⟨hr, -, -, -⟩, -⟩ := hx
  obtain ⟨hp1, he2, h21, -, -, -, hm4⟩ := ct_basic h hb
  have he1 : 0 ≤ e1 k := le_trans he2 h21
  obtain ⟨u, hu⟩ := (dd_facts h).2
  have hr2 : (r : ℤ) = 2 * ((r / 2 : ℕ) : ℤ) + ((r % 2 : ℕ) : ℤ) := by
    exact_mod_cast (Nat.div_add_mod r 2).symm
  obtain ⟨hqM, hC⟩ := ct_half hr hm4
  have hqe : ((r / 2 : ℕ) : ℤ) * e1 k ≤ ((mm k / 2 : ℕ) : ℤ) * e1 k :=
    mul_le_mul_of_nonneg_right hqM he1
  have hqe0 : 0 ≤ ((r / 2 : ℕ) : ℤ) * e1 k := mul_nonneg (by positivity) he1
  have hC0 : (0 : ℤ) ≤ ((r.choose 2 : ℕ) : ℤ) := by positivity
  have hi' : (i : ℤ) + 1 ≤ ss k := by omega
  have hi0 : (0 : ℤ) ≤ i := by positivity
  refine ⟨Int.modEq_iff_dvd.2 ⟨1 - u + ((r / 2 : ℕ) : ℤ), ?_⟩, ?_, ?_⟩
  · unfold PhiT1 yT1 e1
    linear_combination (-1 : ℤ) * hu + 3 * ((v0 k : ℤ) + v2 k) * hr2
  · unfold lowT1 PhiT1
    linarith
  · intro h0
    unfold PhiT1
    rw [h0]
    simp only [Nat.cast_zero]
    linarith

theorem ph_T1 {k : ℕ} (h : Side k) (hb : Big k) {x : ℕ × ℕ} (hx : x ∈ IT1 k) :
    ∃ Φ : ℤ, 3 * (fT1 k x : ℤ) ≡ Φ [ZMOD pp k]
      ∧ ((cutA k ≤ Φ ∧ Φ ≤ bT1hi k) ∨ (cutBlo k ≤ Φ ∧ Φ ≤ cutBhi k + 3)) := by
  unfold IT1 at hx
  have hx' : x ∈ IT1all k := (mem_filter.1 hx).1
  have hsel : selT1 k x := (mem_filter.1 hx).2
  obtain ⟨hmod, -, -⟩ := phT1_pre h hb hx'
  obtain ⟨i, r⟩ := x
  dsimp only at hmod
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
  · left
    refine ⟨by linarith, ?_⟩
    have hqe0 : 0 ≤ ((r / 2 : ℕ) : ℤ) * e1 k := mul_nonneg (by positivity) he1
    have hC0 : (0 : ℤ) ≤ ((r.choose 2 : ℕ) : ℤ) := by positivity
    have hi' : (i : ℤ) + 1 ≤ ss k := by omega
    unfold bT1hi PhiT1
    rw [hodd]
    simp only [Nat.cast_one]
    linarith
  · right
    exact ⟨by linarith [hsel.1], by linarith [hsel.2]⟩

/-! ## The count -/

/-- the sixteen band ends in order (from `Big` and `e_facts`) -/
theorem band_order {k : ℕ} (h : Side k) (hb : Big k) :
    bS1lo k ≤ bS1hi k ∧ bS1hi k < cutA k ∧ cutA k ≤ bT1hi k ∧ bT1hi k < bS0lo k ∧ bS0lo k ≤ bS0hi k
      ∧ bS0hi k < bT0lo k 1 ∧ bT0lo k 1 ≤ bT0hi k 1 ∧ bT0hi k 1 < bT2lo k 1 ∧ bT2lo k 1 ≤ bT2hi k 1
      ∧ bT2hi k 1 < cutBlo k ∧ cutBlo k ≤ cutBhi k + 3 ∧ cutBhi k + 3 < bT0lo k 2 ∧ bT0lo k 2 ≤ bT0hi k 2
      ∧ bT0hi k 2 < bT2lo k 2 ∧ bT2lo k 2 ≤ bT2hi k 2 ∧ bT2hi k 2 < bS1lo k + pp k := by
  obtain ⟨hp1, he2, h21, h10, -, -, -⟩ := ct_basic h hb
  have he0 : 0 ≤ e0 k := by linarith
  have hm0 : (0 : ℤ) ≤ mm k := by positivity
  have hE0 : (0 : ℤ) ≤ EE k := by positivity
  have hs0 : (0 : ℤ) ≤ ss k := by positivity
  have hM : (0 : ℤ) ≤ ((mm k / 4 : ℕ) : ℤ) := by positivity
  have h01 : 0 ≤ ((mm k / 4 : ℕ) : ℤ) * (e0 k + 6 * mm k) := mul_nonneg hM (by linarith)
  have h21' : 0 ≤ ((mm k / 4 : ℕ) : ℤ) * (e2 k + 6 * mm k) := mul_nonneg hM (by linarith)
  refine ⟨?_, ?_, hb.c5, hb.c2, ?_, hb.c3, ?_, hb.c4, ?_, ?_, hb.c6, ?_, ?_, hb.c7, ?_, hb.c8⟩
  · unfold bS1lo bS1hi; linarith
  · unfold cutA; linarith
  · unfold bS0lo bS0hi; linarith
  · unfold bT0lo bT0hi; linarith
  · unfold bT2lo bT2hi; linarith
  · unfold cutBlo; linarith
  · unfold cutBhi; linarith
  · unfold bT0lo bT0hi; linarith
  · unfold bT2lo bT2hi; linarith

/-- two image sets are disjoint when their phases are separated -/
theorem disj_of_ph {k : ℕ} {A B : Finset (ℕ × ℕ)} {f g : ℕ × ℕ → ℕ} (PA PB : ℤ → Prop)
    (hf : ∀ x ∈ A, ∃ Φ : ℤ, 3 * (f x : ℤ) ≡ Φ [ZMOD pp k] ∧ PA Φ)
    (hg : ∀ x ∈ B, ∃ Φ : ℤ, 3 * (g x : ℤ) ≡ Φ [ZMOD pp k] ∧ PB Φ)
    (hsep : ∀ Φ Φ' : ℤ, PA Φ → PB Φ' → (Φ < Φ' ∧ Φ' < Φ + pp k) ∨ (Φ' < Φ ∧ Φ < Φ' + pp k)) :
    Disjoint (A.image f) (B.image g) := by
  rw [Finset.disjoint_left]
  intro v hv hv'
  obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hv
  obtain ⟨x', hx', hxx⟩ := Finset.mem_image.1 hv'
  obtain ⟨Φ, h1, h2⟩ := hf x hx
  obtain ⟨Φ', h1', h2'⟩ := hg x' hx'
  rcases hsep Φ Φ' h2 h2' with ⟨a, b⟩ | ⟨a, b⟩
  · exact phase_sep h1 h1' a b hxx.symm
  · exact phase_sep h1' h1 a b hxx

/-- the five families are pairwise disjoint and each is injective -/
theorem Gset_card {k : ℕ} (h : Side k) (hb : Big k) :
    (Gset k).card = 2 * (IS k).card + 2 * (IT02 k).card + (IT1 k).card := by
  obtain ⟨o1, o2, o3, o4, o5, o6, o7, o8, o9, o10, o11, o12, o13, o14, o15, o16⟩ := band_order h hb
  have pS0 : ∀ x ∈ IS k, ∃ Φ : ℤ, 3 * (fS0 k x : ℤ) ≡ Φ [ZMOD pp k] ∧ (bS0lo k ≤ Φ ∧ Φ ≤ bS0hi k) :=
    fun x hx => ph_S0 h hb hx
  have pS1 : ∀ x ∈ IS k, ∃ Φ : ℤ, 3 * (fS1 k x : ℤ) ≡ Φ [ZMOD pp k] ∧ (bS1lo k ≤ Φ ∧ Φ ≤ bS1hi k) :=
    fun x hx => ph_S1 h hb hx
  have pT0 : ∀ x ∈ IT02 k, ∃ Φ : ℤ, 3 * (fT0 k x : ℤ) ≡ Φ [ZMOD pp k]
      ∧ ((bT0lo k 1 ≤ Φ ∧ Φ ≤ bT0hi k 1) ∨ (bT0lo k 2 ≤ Φ ∧ Φ ≤ bT0hi k 2)) :=
    fun x hx => (ph_T0 h hb hx).2
  have pT2 : ∀ x ∈ IT02 k, ∃ Φ : ℤ, 3 * (fT2 k x : ℤ) ≡ Φ [ZMOD pp k]
      ∧ ((bT2lo k 1 ≤ Φ ∧ Φ ≤ bT2hi k 1) ∨ (bT2lo k 2 ≤ Φ ∧ Φ ≤ bT2hi k 2)) :=
    fun x hx => ph_T2 h hb hx
  have pT1 : ∀ x ∈ IT1 k, ∃ Φ : ℤ, 3 * (fT1 k x : ℤ) ≡ Φ [ZMOD pp k]
      ∧ ((cutA k ≤ Φ ∧ Φ ≤ bT1hi k) ∨ (cutBlo k ≤ Φ ∧ Φ ≤ cutBhi k + 3)) :=
    fun x hx => ph_T1 h hb hx
  have d01 : Disjoint ((IS k).image (fS0 k)) ((IS k).image (fS1 k)) :=
    disj_of_ph _ _ pS0 pS1 (by
      rintro Φ Φ' ⟨a1, a2⟩ ⟨b1, b2⟩
      exact Or.inr ⟨by linarith, by linarith⟩)
  have d0T0 : Disjoint ((IS k).image (fS0 k)) ((IT02 k).image (fT0 k)) :=
    disj_of_ph _ _ pS0 pT0 (by
      rintro Φ Φ' ⟨a1, a2⟩ (⟨b1, b2⟩ | ⟨b1, b2⟩) <;> exact Or.inl ⟨by linarith, by linarith⟩)
  have d1T0 : Disjoint ((IS k).image (fS1 k)) ((IT02 k).image (fT0 k)) :=
    disj_of_ph _ _ pS1 pT0 (by
      rintro Φ Φ' ⟨a1, a2⟩ (⟨b1, b2⟩ | ⟨b1, b2⟩) <;> exact Or.inl ⟨by linarith, by linarith⟩)
  have d0T1 : Disjoint ((IS k).image (fS0 k)) ((IT1 k).image (fT1 k)) :=
    disj_of_ph _ _ pS0 pT1 (by
      rintro Φ Φ' ⟨a1, a2⟩ (⟨b1, b2⟩ | ⟨b1, b2⟩)
      · exact Or.inr ⟨by linarith, by linarith⟩
      · exact Or.inl ⟨by linarith, by linarith⟩)
  have d1T1 : Disjoint ((IS k).image (fS1 k)) ((IT1 k).image (fT1 k)) :=
    disj_of_ph _ _ pS1 pT1 (by
      rintro Φ Φ' ⟨a1, a2⟩ (⟨b1, b2⟩ | ⟨b1, b2⟩) <;> exact Or.inl ⟨by linarith, by linarith⟩)
  have dT0T1 : Disjoint ((IT02 k).image (fT0 k)) ((IT1 k).image (fT1 k)) :=
    disj_of_ph _ _ pT0 pT1 (by
      rintro Φ Φ' (⟨a1, a2⟩ | ⟨a1, a2⟩) (⟨b1, b2⟩ | ⟨b1, b2⟩)
      · exact Or.inr ⟨by linarith, by linarith⟩
      · exact Or.inl ⟨by linarith, by linarith⟩
      · exact Or.inr ⟨by linarith, by linarith⟩
      · exact Or.inr ⟨by linarith, by linarith⟩)
  have d0T2 : Disjoint ((IS k).image (fS0 k)) ((IT02 k).image (fT2 k)) :=
    disj_of_ph _ _ pS0 pT2 (by
      rintro Φ Φ' ⟨a1, a2⟩ (⟨b1, b2⟩ | ⟨b1, b2⟩) <;> exact Or.inl ⟨by linarith, by linarith⟩)
  have d1T2 : Disjoint ((IS k).image (fS1 k)) ((IT02 k).image (fT2 k)) :=
    disj_of_ph _ _ pS1 pT2 (by
      rintro Φ Φ' ⟨a1, a2⟩ (⟨b1, b2⟩ | ⟨b1, b2⟩) <;> exact Or.inl ⟨by linarith, by linarith⟩)
  have dT0T2 : Disjoint ((IT02 k).image (fT0 k)) ((IT02 k).image (fT2 k)) :=
    disj_of_ph _ _ pT0 pT2 (by
      rintro Φ Φ' (⟨a1, a2⟩ | ⟨a1, a2⟩) (⟨b1, b2⟩ | ⟨b1, b2⟩)
      · exact Or.inl ⟨by linarith, by linarith⟩
      · exact Or.inl ⟨by linarith, by linarith⟩
      · exact Or.inr ⟨by linarith, by linarith⟩
      · exact Or.inl ⟨by linarith, by linarith⟩)
  have dT1T2 : Disjoint ((IT1 k).image (fT1 k)) ((IT02 k).image (fT2 k)) :=
    disj_of_ph _ _ pT1 pT2 (by
      rintro Φ Φ' (⟨a1, a2⟩ | ⟨a1, a2⟩) (⟨b1, b2⟩ | ⟨b1, b2⟩)
      · exact Or.inl ⟨by linarith, by linarith⟩
      · exact Or.inl ⟨by linarith, by linarith⟩
      · exact Or.inr ⟨by linarith, by linarith⟩
      · exact Or.inl ⟨by linarith, by linarith⟩)
  have hsub : (↑(IT1 k) : Set (ℕ × ℕ)) ⊆ ↑(IT1all k) := by
    unfold IT1
    exact Finset.coe_subset.2 (Finset.filter_subset _ _)
  unfold Gset
  rw [Finset.card_union_of_disjoint (by
        rw [Finset.disjoint_union_left, Finset.disjoint_union_left, Finset.disjoint_union_left]
        exact ⟨⟨⟨d0T2, d1T2⟩, dT0T2⟩, dT1T2⟩),
    Finset.card_union_of_disjoint (by
        rw [Finset.disjoint_union_left, Finset.disjoint_union_left]
        exact ⟨⟨d0T1, d1T1⟩, dT0T1⟩),
    Finset.card_union_of_disjoint (by
        rw [Finset.disjoint_union_left]
        exact ⟨d0T0, d1T0⟩),
    Finset.card_union_of_disjoint d01,
    Finset.card_image_of_injOn (injOn_S0 h hb), Finset.card_image_of_injOn (injOn_S1 h hb),
    Finset.card_image_of_injOn (injOn_T0 h hb), Finset.card_image_of_injOn (injOn_T2 h hb),
    Finset.card_image_of_injOn ((injOn_T1 h hb).mono hsub)]
  ring

/-- a finset covered by three finsets (auxiliary, leg C) -/
theorem ct_card_sub3 {α : Type*} [DecidableEq α] {A B C D : Finset α} (h : A ⊆ B ∪ C ∪ D) : A.card ≤ B.card + C.card + D.card := by
  have h1 := card_le_card h
  have h2 := card_union_le (B ∪ C) D
  have h3 := card_union_le B C
  omega

/-- the pre-carry values of the middle third are injective modulo `p` (auxiliary, leg C) -/
theorem ct_IT1_inj {k : ℕ} (h : Side k) (hb : Big k) :
    ∀ x ∈ IT1all k, ∀ x' ∈ IT1all k, yT1 k x.1 x.2 ≡ yT1 k x'.1 x'.2 [ZMOD pp k] → x = x' := by
  have hp1 := (pp_basic h).1
  rintro ⟨i, r⟩ hx ⟨i', r'⟩ hx' he
  unfold IT1all rowsC at hx hx'
  simp only [mem_product, mem_range, mem_filter] at hx hx'
  obtain ⟨hi, ⟨hr, -, -, -⟩, hr1⟩ := hx
  obtain ⟨hi', ⟨hr', -, -, -⟩, hr1'⟩ := hx'
  obtain ⟨-, h6, hlb, he1, hsz⟩ := ct_T1 h hb
  dsimp only at he
  rw [yT1_w, yT1_w] at he
  obtain ⟨rfl, rfl⟩ := inj_T1y hp1 h6 hlb he1 hsz hi hi' hr hr' hr1 hr1' he
  rfl

/-- at most `3 L` positions of the middle third have their phase in `[u, u + L)` (auxiliary, leg C) -/
theorem ct_F_card {k : ℕ} (h : Side k) (hb : Big k) (u : ℤ) (L : ℕ) :
    ((IT1all k).filter (fun x => u ≤ PhiT1 k x.1 x.2 ∧ PhiT1 k x.1 x.2 < u + L)).card ≤ 3 * L :=
  card_phase_le (pp_basic h).1 (IT1all k) (fun x => yT1 k x.1 x.2) (fun x => PhiT1 k x.1 x.2)
    (ct_IT1_inj h hb) (fun x hx => (phT1_pre h hb hx).1) u L

/-- the top of `PhiT1` on even rows (auxiliary, leg C) -/
def ctTop (k : ℕ) : ℤ := (pp k : ℤ) - 3 * aa k - 3 * cc k + (VV k : ℤ) ^ 2 - 6 * ss k - 6

/-- the positions removed by `selT1` lie in three phase intervals (auxiliary, leg C) -/
theorem ct_IT1_sub {k : ℕ} (h : Side k) (hb : Big k) :
    (IT1all k).filter (fun x => ¬ selT1 k x) ⊆
      ((IT1all k).filter (fun x => lowT1 k 1 ≤ PhiT1 k x.1 x.2
        ∧ PhiT1 k x.1 x.2 < lowT1 k 1 + ((cutA k - lowT1 k 1).toNat : ℕ)))
      ∪ ((IT1all k).filter (fun x => lowT1 k 0 ≤ PhiT1 k x.1 x.2
        ∧ PhiT1 k x.1 x.2 < lowT1 k 0 + ((cutBlo k - lowT1 k 0).toNat : ℕ)))
      ∪ ((IT1all k).filter (fun x => cutBhi k + 1 ≤ PhiT1 k x.1 x.2
        ∧ PhiT1 k x.1 x.2 < cutBhi k + 1 + ((ctTop k - cutBhi k).toNat : ℕ))) := by
  intro x hx
  rw [mem_filter] at hx
  obtain ⟨hxa, hns⟩ := hx
  obtain ⟨-, hlow, hev⟩ := phT1_pre h hb hxa
  simp only [mem_union, mem_filter]
  have t1 := Int.self_le_toNat (cutA k - lowT1 k 1)
  have t2 := Int.self_le_toNat (cutBlo k - lowT1 k 0)
  have t3 := Int.self_le_toNat (ctTop k - cutBhi k)
  have htop : ctTop k = (pp k : ℤ) - 3 * aa k - 3 * cc k + (VV k : ℤ) ^ 2 - 6 * ss k - 6 := rfl
  unfold selT1 at hns
  split_ifs at hns with hodd
  · rw [hodd] at hlow
    left; left
    exact ⟨hxa, hlow, by linarith⟩
  · have h0 : x.2 % 2 = 0 := by omega
    rw [h0] at hlow
    have hle := hev h0
    by_cases hA : cutBlo k ≤ PhiT1 k x.1 x.2
    · right
      have : cutBhi k < PhiT1 k x.1 x.2 := by
        by_contra hc; exact hns ⟨hA, by linarith⟩
      exact ⟨hxa, by linarith, by linarith⟩
    · left; right
      exact ⟨hxa, hlow, by linarith⟩

/-- the cuts of the middle third cost at most `3 Λ` positions -/
theorem card_IT1 {k : ℕ} (h : Side k) (hb : Big k) : (IT1all k).card ≤ (IT1 k).card + 3 * Lam k := by
  have hsplit := card_filter_add_card_filter_not (s := IT1all k) (selT1 k)
  have hU := ct_card_sub3 (ct_IT1_sub h hb)
  have k1 := ct_F_card h hb (lowT1 k 1) (cutA k - lowT1 k 1).toNat
  have k2 := ct_F_card h hb (lowT1 k 0) (cutBlo k - lowT1 k 0).toNat
  have k3 := ct_F_card h hb (cutBhi k + 1) (ctTop k - cutBhi k).toNat
  have hLam : Lam k = (cutA k - lowT1 k 1).toNat + (cutBlo k - lowT1 k 0).toNat
      + (ctTop k - cutBhi k).toNat := rfl
  have hIT1 : IT1 k = (IT1all k).filter (selT1 k) := rfl
  rw [hLam, hIT1]
  omega

/-- at most `w` rows `r < m` have `r + w ≥ m` (auxiliary, leg C) -/
theorem ct_top_card (m w : ℕ) : ((range m).filter (fun r => ¬ (r + w < m))).card ≤ w := by
  calc _ ≤ (range w).card := card_le_card_of_injOn (fun r => r - (m - w)) ?_ ?_
    _ = w := card_range w
  · intro r hr
    simp only [mem_coe, mem_filter, mem_range] at hr ⊢
    omega
  · intro r hr r' hr' he
    simp only [mem_coe, mem_filter, mem_range] at hr hr'
    simp only at he
    omega

/-- at most `w` rows `r < m` have `(r + ρ) mod m` in the top `w` (auxiliary, leg C) -/
theorem ct_window_card (m w ρ : ℕ) :
    ((range m).filter (fun r => ¬ ((r + ρ) % m + w < m))).card ≤ w := by
  calc _ ≤ (range w).card := card_le_card_of_injOn (fun r => (r + ρ) % m - (m - w)) ?_ ?_
    _ = w := card_range w
  · intro r hr
    simp only [mem_coe, mem_filter, mem_range] at hr ⊢
    have := Nat.mod_lt (r + ρ) (by omega : 0 < m)
    omega
  · intro r hr r' hr' he
    simp only [mem_coe, mem_filter, mem_range] at hr hr'
    simp only at he
    have h1 : (r + ρ) % m = (r' + ρ) % m := by omega
    have h2 : r % m = r' % m := Nat.ModEq.add_right_cancel' ρ h1
    rwa [Nat.mod_eq_of_lt hr.1, Nat.mod_eq_of_lt hr'.1] at h2

/-- half of the residues mod 4 are `1` or `2` (auxiliary, leg C) -/
theorem ct_card_mod4 {m : ℕ} (h4 : 4 ∣ m) :
    m ≤ 2 * ((range m).filter (fun r => r % 4 = 1 ∨ r % 4 = 2)).card := by
  obtain ⟨M, rfl⟩ := h4
  have : (range M ×ˢ range 2).card
      ≤ ((range (4 * M)).filter (fun r => r % 4 = 1 ∨ r % 4 = 2)).card := by
    refine card_le_card_of_injOn (fun x => 4 * x.1 + x.2 + 1) ?_ ?_
    · rintro ⟨j, t⟩ hx
      simp only [mem_coe, mem_product, mem_range, mem_filter] at hx ⊢
      omega
    · rintro ⟨j, t⟩ hx ⟨j', t'⟩ hx' he
      simp only [mem_coe, mem_product, mem_range] at hx hx'
      simp only at he
      have : j = j' ∧ t = t' := by omega
      obtain ⟨rfl, rfl⟩ := this
      rfl
  rw [card_product, card_range, card_range] at this
  omega

/-- the rows that some window of `rowsC` excludes: at most 36 (auxiliary, leg C) -/
theorem ct_rowsC_bad (k : ℕ) :
    ((range (mm k)).filter (fun r => ¬ (r + 12 < mm k ∧ (r + rho1 k) % mm k + 12 < mm k
      ∧ (r + rho2 k) % mm k + 12 < mm k))).card ≤ 36 := by
  have hs : (range (mm k)).filter (fun r => ¬ (r + 12 < mm k ∧ (r + rho1 k) % mm k + 12 < mm k
      ∧ (r + rho2 k) % mm k + 12 < mm k))
      ⊆ (range (mm k)).filter (fun r => ¬ (r + 12 < mm k))
        ∪ (range (mm k)).filter (fun r => ¬ ((r + rho1 k) % mm k + 12 < mm k))
        ∪ (range (mm k)).filter (fun r => ¬ ((r + rho2 k) % mm k + 12 < mm k)) := by
    intro r hr
    simp only [mem_union, mem_filter] at hr ⊢
    tauto
  have := ct_card_sub3 hs
  have := ct_top_card (mm k) 12
  have := ct_window_card (mm k) 12 (rho1 k)
  have := ct_window_card (mm k) 12 (rho2 k)
  omega

theorem card_rows {k : ℕ} (h : Side k) :
    mm k ≤ (rowsS k).card + 16
      ∧ mm k ≤ 2 * ((rowsC k).filter (fun r => r % 4 = 1 ∨ r % 4 = 2)).card + 72
      ∧ mm k ≤ ((rowsC k).filter (fun r => 1 ≤ r)).card + 37 := by
  obtain ⟨hm4, -⟩ := m_dvd h
  have hNP := ct_rowsC_bad k
  refine ⟨?_, ?_, ?_⟩
  · have hs : range (mm k) ⊆ rowsS k ∪ (range (mm k)).filter (fun r => ¬ (r + 8 < mm k))
        ∪ (range (mm k)).filter (fun r => ¬ ((r + rho1 k) % mm k + 8 < mm k)) := by
      intro r hr
      unfold rowsS
      simp only [mem_union, mem_filter]
      tauto
    have h1 := ct_card_sub3 hs
    rw [card_range] at h1
    have := ct_top_card (mm k) 8
    have := ct_window_card (mm k) 8 (rho1 k)
    omega
  · have hs : (range (mm k)).filter (fun r => r % 4 = 1 ∨ r % 4 = 2) ⊆
        (rowsC k).filter (fun r => r % 4 = 1 ∨ r % 4 = 2)
        ∪ (range (mm k)).filter (fun r => ¬ (r + 12 < mm k ∧ (r + rho1 k) % mm k + 12 < mm k
          ∧ (r + rho2 k) % mm k + 12 < mm k)) := by
      intro r hr
      unfold rowsC
      simp only [mem_union, mem_filter] at hr ⊢
      tauto
    have h1 := (card_le_card hs).trans (card_union_le _ _)
    have := ct_card_mod4 hm4
    omega
  · have hs : range (mm k) ⊆ (rowsC k).filter (fun r => 1 ≤ r)
        ∪ (range (mm k)).filter (fun r => ¬ (r + 12 < mm k ∧ (r + rho1 k) % mm k + 12 < mm k
          ∧ (r + rho2 k) % mm k + 12 < mm k)) ∪ {0} := by
      intro r hr
      unfold rowsC
      simp only [mem_union, mem_filter, mem_singleton]
      by_cases h0 : r = 0
      · right; exact h0
      · have : 1 ≤ r := by omega
        left
        tauto
    have h1 := ct_card_sub3 hs
    rw [card_range, card_singleton] at h1
    omega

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
