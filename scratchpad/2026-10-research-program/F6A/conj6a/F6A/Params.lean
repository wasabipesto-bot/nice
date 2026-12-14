import F6A.Prefix

/-!
# F6A.Params: facts about the parameters of `k` (BLUEPRINT-F6A §3; PROOF-v1 §1, Lemma 1.1; referees' gaps 1, 3)
Structure facts under `Side k`; size facts for `36 ≤ k`. No digit of any number appears here.
-/

namespace F6A

open Finset

/-- the head inequalities of the length lemma (PROOF Lemma 1.2), by residue of `k` mod 4 -/
def HeadOK (k : ℕ) : Prop :=
  if k % 4 = 1 then 2 ≤ cstar k ∧ (cstar k + 2) ^ 3 ≤ 2 ^ k
  else if k % 4 = 3 then
    (cstar k + 2) ^ 2 ≤ 2 ^ k ∧ 2 ^ (7 * k) ≤ cstar k ^ 3 * pp k ^ 6 ∧ (cstar k + 2) ^ 3 ≤ 2 ^ (2 * k)
  else
    2 ^ (5 * k) ≤ cstar k ^ 2 * pp k ^ 4 ∧ cstar k + 2 ≤ 2 ^ k ∧ 2 ^ (7 * k) ≤ cstar k ^ 3 * pp k ^ 6
      ∧ (cstar k + 2) ^ 3 ≤ 2 ^ (2 * k)

/-- the numerical hypotheses of the count (true for every admissible `k ≥ 36`) -/
structure Big (k : ℕ) : Prop where
  m4 : 4 ∣ mm k
  e2nn : 0 ≤ e2 k
  e0lb : (ss k : ℤ) ≤ e0 k + 30
  e1lb : (ss k : ℤ) ≤ e1 k + 30
  e2lb : (ss k : ℤ) ≤ e2 k + 66
  sz : (mm k : ℤ) * (e0 k + 12 * mm k) + 24 * ss k < pp k
  szS : EE k + 3 * mm k < pp k
  /-- the chain of the eight bands (BLUEPRINT-F6A §6.3) and the absence of carries in third 0 -/
  c2 : bT1hi k < bS0lo k
  c3 : bS0hi k < bT0lo k 1
  c4 : bT0hi k 1 < bT2lo k 1
  c5 : cutA k ≤ bT1hi k
  c6 : cutBlo k ≤ cutBhi k + 3
  c7 : bT0hi k 2 < bT2lo k 2
  c8 : bT2hi k 2 < bS1lo k + pp k
  car : bT0hi k 2 + 3 * v0 k + 3 * mm k + 3 ≤ pp k

/-! ## Structure (every `k` with `Side k`) -/

theorem two_le_pow {k : ℕ} (h : Side k) : 2 ≤ 2 ^ k := by
  have := h.k12
  calc 2 = 2 ^ 1 := by norm_num
    _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) (by omega)

theorem mem_rowsC_lt {k r : ℕ} (hr : r ∈ rowsC k) : r < mm k := by
  unfold rowsC at hr
  rw [Finset.mem_filter, Finset.mem_range] at hr
  exact hr.1


theorem pp_succ (k : ℕ) : pp k + 1 = 2 ^ k := by
  have := Nat.one_le_two_pow (n := k)
  unfold pp; omega

/-- `p ≥ 4095` (auxiliary, leg S) -/
theorem pp_ge {k : ℕ} (hk : 12 ≤ k) : 4095 ≤ pp k := by
  have h1 : 4096 ≤ 2 ^ k := le_trans (by norm_num) (Nat.pow_le_pow_right (by norm_num) hk)
  have := pp_succ k
  omega

/-- `2 ^ n mod 5` depends only on `n mod 4` (auxiliary, leg S) -/
theorem pow2_mod5 (n : ℕ) : 2 ^ n % 5 = 2 ^ (n % 4) % 5 := by
  conv_lhs => rw [← Nat.div_add_mod n 4, pow_add, pow_mul]
  rw [Nat.mul_mod, Nat.pow_mod]
  norm_num

/-- `2 ^ n mod 3` depends only on `n mod 2` (auxiliary, leg S) -/
theorem pow2_mod3 (n : ℕ) : 2 ^ n % 3 = 2 ^ (n % 2) % 3 := by
  conv_lhs => rw [← Nat.div_add_mod n 2, pow_add, pow_mul]
  rw [Nat.mul_mod, Nat.pow_mod]
  norm_num

/-- `p ≡ 0 (mod 3)` for even `k`, `p ≡ 1 (mod 3)` for odd `k`; `p` is odd and prime to 5 when `4 ∤ k` -/
theorem pp_mod {k : ℕ} (hk : 1 ≤ k) :
    pp k % 3 = (if k % 2 = 0 then 0 else 1) ∧ pp k % 2 = 1 ∧ (¬ 4 ∣ k → pp k % 5 ≠ 0) := by
  have hs := pp_succ k
  have h3 := pow2_mod3 k
  have h5 := pow2_mod5 k
  have h2 : 2 ^ k % 2 = 0 := by
    obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
    rw [pow_succ]; omega
  refine ⟨?_, by omega, ?_⟩
  · rcases Nat.mod_two_eq_zero_or_one k with he | ho
    · rw [he] at h3; rw [if_pos he]; norm_num at h3; omega
    · rw [ho] at h3; rw [if_neg (by omega)]; norm_num at h3; omega
  · intro h4
    have : k % 4 = 1 ∨ k % 4 = 2 ∨ k % 4 = 3 := by omega
    rcases this with h | h | h <;> rw [h] at h5 <;> norm_num at h5 <;> omega

/-- the residue `y mod p` as a natural number (auxiliary, leg S) -/
theorem toNat_emod {p : ℕ} (hp : 1 ≤ p) (y : ℤ) :
    (((y % p).toNat : ℕ) : ℤ) = y % p ∧ (y % p).toNat < p := by
  have hp0 : (0 : ℤ) < p := by exact_mod_cast hp
  have h1 := Int.emod_nonneg y hp0.ne'
  have h2 := Int.emod_lt_of_pos y hp0
  have h3 := Int.toNat_of_nonneg h1
  exact ⟨h3, by omega⟩

/-- `third p y < p` for every `p ≥ 1` (auxiliary, leg S) -/
theorem third_lt {p : ℕ} (hp : 1 ≤ p) (y : ℤ) : third p y < p := by
  obtain ⟨-, hrp⟩ := toNat_emod hp y
  unfold third
  generalize (y % ↑p).toNat = r at hrp ⊢
  split_ifs
  · omega
  · have ht : 2 * r % 3 ≤ 2 := by omega
    generalize 2 * r % 3 = t at ht ⊢
    interval_cases t <;> omega

/-- the specification of `third`: `3 · third p y ≡ y (mod p)` and `third p y < p`; for `3 ∣ p` the residue of
`y` must be divisible by 3 -/
theorem third_spec {p : ℕ} (hp : 1 ≤ p) (hp3 : p % 3 = 0 ∨ p % 3 = 1) (y : ℤ)
    (hy : p % 3 = 0 → (3 : ℤ) ∣ y % p) :
    3 * (third p y : ℤ) ≡ y [ZMOD p] ∧ third p y < p := by
  refine ⟨?_, third_lt hp y⟩
  obtain ⟨hrr, hrp⟩ := toNat_emod hp y
  unfold third
  generalize (y % ↑p).toNat = r at hrr hrp ⊢
  rcases hp3 with h0 | h1
  · rw [if_pos h0]
    have h3r : 3 ∣ r := by have := hy h0; omega
    have e : (3 : ℤ) * ((r / 3 : ℕ) : ℤ) = r := by exact_mod_cast Nat.mul_div_cancel' h3r
    rw [e, hrr]
    exact Int.mod_modEq y p
  · rw [if_neg (by omega)]
    have ht : 2 * r % 3 ≤ 2 := by omega
    have hd : 3 ∣ r + 2 * r % 3 * p := by
      generalize hT : 2 * r % 3 = t at ht ⊢
      interval_cases t <;> omega
    have e : (3 : ℤ) * (((r + 2 * r % 3 * p) / 3 : ℕ) : ℤ) = (r : ℤ) + ((2 * r % 3 : ℕ) : ℤ) * p := by
      have := Nat.mul_div_cancel' hd
      exact_mod_cast this
    rw [e, hrr]
    unfold Int.ModEq
    rw [Int.add_mul_emod_self_right, Int.emod_emod]

/-- the parity data for even `k` (auxiliary, leg S) -/
theorem par_even {k : ℕ} (hk : 1 ≤ k) (he : k % 2 = 0) : mu k = 15 ∧ gam k = 3 ∧ pp k % 3 = 0 := by
  refine ⟨by unfold mu; rw [if_neg (by omega)], by unfold gam; rw [if_neg (by omega)], ?_⟩
  have := (pp_mod hk).1
  rw [if_pos he] at this
  exact this

/-- the parity data for odd `k` (auxiliary, leg S) -/
theorem par_odd {k : ℕ} (hk : 1 ≤ k) (ho : k % 2 = 1) : mu k = 5 ∧ gam k = 9 ∧ pp k % 3 = 1 := by
  refine ⟨by unfold mu; rw [if_pos ho], by unfold gam; rw [if_pos ho], ?_⟩
  have := (pp_mod hk).1
  rw [if_neg (by omega)] at this
  exact this

/-- the closed form of `j`: range and residue of `k - j` mod 4 (auxiliary, leg S) -/
theorem jj_facts {k : ℕ} (hk : 12 ≤ k) (h4 : ¬ 4 ∣ k) :
    jj k ≤ k ∧ 2 ≤ jj k ∧ (k % 4 = 1 → 3 ≤ jj k) ∧ (k % 4 = 3 → 4 ≤ jj k)
      ∧ (k - jj k) % 4 = (if k % 4 = 1 then 2 else if k % 4 = 2 then 0 else 3) := by
  unfold jj
  split_ifs <;> omega

/-- `5 F + γ 2^(k-j) = p` exactly (auxiliary, leg S) -/
theorem five_F {k : ℕ} (h : Side k) : 5 * FF k + gam k * 2 ^ (k - jj k) = pp k := by
  have hk := h.k12
  have h4 := h.h4
  have hF := h.Fpos
  have hs := pp_succ k
  have hj := (jj_facts hk h4).2.2.2.2
  have hu := pow2_mod5 k
  have ht := pow2_mod5 (k - jj k)
  rw [hj] at ht
  unfold FF
  have : k % 4 = 1 ∨ k % 4 = 2 ∨ k % 4 = 3 := by omega
  rcases this with h1 | h1 | h1
  · have hg : gam k = 9 := (par_odd (by omega) (by omega)).2.1
    rw [if_pos h1] at ht; rw [h1] at hu; norm_num at ht hu
    rw [hg] at hF ⊢; omega
  · have hg : gam k = 3 := (par_even (by omega) (by omega)).2.1
    rw [if_neg (by omega), if_pos h1] at ht; rw [h1] at hu; norm_num at ht hu
    rw [hg] at hF ⊢; omega
  · have hg : gam k = 9 := (par_odd (by omega) (by omega)).2.1
    rw [if_neg (by omega), if_neg (by omega)] at ht; rw [h1] at hu; norm_num at ht hu
    rw [hg] at hF ⊢; omega

/-- `0 < m` (auxiliary, leg S) -/
theorem mm_pos (k : ℕ) : 0 < mm k := by
  have : 0 < mu k := by unfold mu; split_ifs <;> norm_num
  unfold mm
  exact Nat.mul_pos this (by positivity)

/-- `5 F = p - γ 2^(k-j)` exactly, `F = E + V`, `V < m`, and `γ 2^(k-j) m = 45 b` -/
theorem F_eq {k : ℕ} (h : Side k) :
    mm k * (pp k - 5 * (EE k + VV k)) = 45 * 2 ^ k ∧ 5 * (EE k + VV k) ≤ pp k ∧ VV k < mm k := by
  have h5 := five_F h
  have hEV : EE k + VV k = FF k := by unfold EE VV ss; exact Nat.div_add_mod' _ _
  have hj := (jj_facts h.k12 h.h4).1
  have hmg : mm k * gam k = 45 * 2 ^ jj k := by
    unfold mm
    rcases Nat.mod_two_eq_zero_or_one k with he | ho
    · obtain ⟨hmu, hg, -⟩ := par_even (by have := h.k12; omega) he
      rw [hmu, hg]; ring
    · obtain ⟨hmu, hg, -⟩ := par_odd (by have := h.k12; omega) ho
      rw [hmu, hg]; ring
  refine ⟨?_, by omega, by unfold VV; exact Nat.mod_lt _ (mm_pos k)⟩
  rw [hEV, show pp k - 5 * FF k = gam k * 2 ^ (k - jj k) by omega, ← mul_assoc, hmg, mul_assoc,
    ← pow_add, Nat.add_sub_cancel' hj]

theorem m_dvd {k : ℕ} (h : Side k) : 4 ∣ mm k ∧ 40 ≤ mm k := by
  have hj := jj_facts h.k12 h.h4
  have hk := h.k12
  have h4 := h.h4
  obtain ⟨c, hc⟩ : 2 ^ 2 ∣ 2 ^ jj k := pow_dvd_pow 2 hj.2.1
  unfold mm
  refine ⟨⟨mu k * c, by rw [hc]; ring⟩, ?_⟩
  have : k % 4 = 1 ∨ k % 4 = 2 ∨ k % 4 = 3 := by omega
  rcases this with h1 | h1 | h1
  · rw [(par_odd (by omega) (by omega)).1]
    have : 8 ≤ 2 ^ jj k := le_trans (by norm_num) (Nat.pow_le_pow_right (n := 2) (by norm_num) (hj.2.2.1 h1))
    omega
  · rw [(par_even (by omega) (by omega)).1]
    have : 4 ≤ 2 ^ jj k := le_trans (by norm_num) (Nat.pow_le_pow_right (n := 2) (by norm_num) hj.2.1)
    omega
  · rw [(par_odd (by omega) (by omega)).1]
    have : 16 ≤ 2 ^ jj k := le_trans (by norm_num) (Nat.pow_le_pow_right (n := 2) (by norm_num) (hj.2.2.2.1 h1))
    omega

/-- `J ∈ {1, 2}`, `3 D* = J p - m`, `3 st = m + 2 J p` -/
theorem J_st {k : ℕ} (h : Side k) :
    (JJ k = 1 ∨ JJ k = 2) ∧ 3 * DD k + mm k = JJ k * pp k ∧ 3 * st k = mm k + 2 * JJ k * pp k := by
  have hmp : mm k ≤ pp k := by have := h.vm; omega
  have hk : 1 ≤ k := by have := h.k12; omega
  have key : (JJ k = 1 ∧ 3 ∣ pp k - mm k) ∨ (JJ k = 2 ∧ 3 ∣ 2 * pp k - mm k) := by
    unfold JJ
    rcases Nat.mod_two_eq_zero_or_one k with he | ho
    · obtain ⟨hmu, -, hp3⟩ := par_even hk he
      have : mm k % 3 = 0 := by unfold mm; rw [hmu]; omega
      left; rw [if_pos (by omega)]; exact ⟨rfl, by omega⟩
    · obtain ⟨hmu, -, hp3⟩ := par_odd hk ho
      have h2 : 2 ^ jj k % 3 = 1 ∨ 2 ^ jj k % 3 = 2 := by
        rw [pow2_mod3]
        rcases Nat.mod_two_eq_zero_or_one (jj k) with h' | h' <;> rw [h'] <;> norm_num
      have : mm k % 3 = 1 ∨ mm k % 3 = 2 := by unfold mm; rw [hmu]; omega
      split_ifs with hc
      · left; exact ⟨rfl, by omega⟩
      · right; exact ⟨rfl, by omega⟩
  have hD : 3 * DD k + mm k = JJ k * pp k := by
    unfold DD
    rcases key with ⟨hJ, hd⟩ | ⟨hJ, hd⟩ <;> rw [hJ] <;> omega
  refine ⟨by rcases key with ⟨hJ, -⟩ | ⟨hJ, -⟩ <;> simp [hJ], hD, ?_⟩
  unfold st
  rcases key with ⟨hJ, -⟩ | ⟨hJ, -⟩ <;> rw [hJ] at hD ⊢ <;> omega

/-- the defining inequalities of `v0` (auxiliary, leg S) -/
theorem v0_spec (k : ℕ) :
    pp k + ss k + 6 * VV k + (if 6 ≤ VV k then 6 * VV k - 36 else 0) - 30 ≤ 12 * v0 k
      ∧ 12 * v0 k ≤ pp k + ss k + 6 * VV k + (if 6 ≤ VV k then 6 * VV k - 36 else 0) - 30 + 35
      ∧ (k % 2 = 0 → 3 ∣ v0 k) := by
  dsimp only [v0]
  split_ifs <;> omega

/-- the `e`'s (PROOF Lemma 1.1 (iii), with the referees' corrected ranges) -/
theorem e_facts {k : ℕ} (h : Side k) :
    e0 k % 2 = 1 ∧ e2 k = e0 k - 12 * VV k ∧ e1 k = e0 k - 6 * VV k
      ∧ (ss k : ℤ) + 6 * VV k - 30 ≤ e0 k ∧ (ss k : ℤ) + 12 * VV k - 66 ≤ e0 k
      ∧ e0 k ≤ ss k + 12 * VV k + 5 := by
  have hv := v0_spec k
  have hV := h.Vv
  have hodd := (pp_mod (k := k) (by have := h.k12; omega)).2.1
  have hp := pp_ge h.k12
  unfold e0 e2 e1 v2
  split_ifs at hv <;> omega

theorem a_bounds {k : ℕ} (h : Side k) :
    16 * pp k ≤ 360 * aa k + 180 ∧ 360 * aa k ≤ 16 * pp k + 900
      ∧ 28 * pp k ≤ 360 * cc k + 180 ∧ 360 * cc k ≤ 28 * pp k + 900 := by
  unfold aa cc
  dsimp only
  split_ifs <;> omega

/-- `p ≥ 1`, `p mod 3 ∈ {0, 1}`, and `3 ∣ p` only for even `k` (auxiliary, leg S) -/
theorem pp_basic {k : ℕ} (h : Side k) :
    1 ≤ pp k ∧ (pp k % 3 = 0 ∨ pp k % 3 = 1) ∧ (pp k % 3 = 0 → k % 2 = 0) := by
  have hk := h.k12
  have hg := pp_ge hk
  have := (pp_mod (k := k) (by omega)).1
  split_ifs at this with he <;> omega

/-- the divisibilities by 3 for even `k` (auxiliary, leg S) -/
theorem even_facts {k : ℕ} (h : Side k) (he : k % 2 = 0) :
    3 ∣ pp k ∧ 3 ∣ mm k ∧ 3 ∣ v0 k ∧ 3 ∣ VV k ∧ 3 ∣ v2 k ∧ JJ k = 1 ∧ 3 ∣ bet k := by
  obtain ⟨hmu, hg, hp3⟩ := par_even (by have := h.k12; omega) he
  have h5 := five_F h
  rw [hg] at h5
  have hm3 : 3 ∣ mm k := by unfold mm; rw [hmu]; exact Dvd.dvd.mul_right (by norm_num) _
  have hF : 3 ∣ FF k := by omega
  have hV : 3 ∣ VV k := by unfold VV; exact (Nat.dvd_mod_iff hm3).2 hF
  have hv0 := (v0_spec k).2.2 he
  have hJ : JJ k = 1 := by unfold JJ; rw [if_pos (by omega)]
  have hb : 3 ∣ bet k := by
    unfold bet
    rw [Nat.choose_two_right]
    obtain ⟨y, hy⟩ : 2 ∣ mm k := Nat.dvd_trans (by norm_num) (m_dvd h).1
    have hy3 : 3 ∣ y := by omega
    rw [hy, mul_assoc, Nat.mul_div_cancel_left _ (by norm_num)]
    exact Dvd.dvd.mul_right hy3 _
  refine ⟨by omega, hm3, hv0, hV, ?_, hJ, hb⟩
  unfold v2; omega

/-- `third` as a divisibility (auxiliary, leg S) -/
theorem third_dvd {p : ℕ} (hp : 1 ≤ p) (hp3 : p % 3 = 0 ∨ p % 3 = 1) (y : ℤ)
    (hy : p % 3 = 0 → (3 : ℤ) ∣ y) : (p : ℤ) ∣ 3 * (third p y : ℤ) - y := by
  have hy' : p % 3 = 0 → (3 : ℤ) ∣ y % p := fun h0 => by
    have h3 : (3 : ℤ) ∣ p := by omega
    rw [Int.emod_def]
    exact dvd_sub (hy h0) (dvd_mul_of_dvd_left h3 _)
  exact (third_spec hp hp3 y hy').1.symm.dvd

/-- `p ∣ 3h - v₀` and `p ∣ 3z + v₂ + m` (auxiliary, leg S) -/
theorem hz_dvd {k : ℕ} (h : Side k) :
    (pp k : ℤ) ∣ 3 * (hh k : ℤ) - v0 k ∧ (pp k : ℤ) ∣ 3 * (zz k : ℤ) + ((v2 k : ℤ) + mm k) := by
  obtain ⟨hp1, hp3, hpe⟩ := pp_basic h
  constructor
  · unfold hh
    refine third_dvd hp1 hp3 _ (fun h0 => ?_)
    have := (even_facts h (hpe h0)).2.2.1
    exact_mod_cast this
  · have hy : pp k % 3 = 0 → (3 : ℤ) ∣ -((v2 k : ℤ) + mm k) := fun h0 => by
      obtain ⟨-, hm, -, -, hv2, -⟩ := even_facts h (hpe h0)
      have : (3 : ℤ) ∣ (v2 k : ℤ) := by exact_mod_cast hv2
      have : (3 : ℤ) ∣ (mm k : ℤ) := by exact_mod_cast hm
      omega
    have := third_dvd hp1 hp3 _ hy
    have e : 3 * (zz k : ℤ) + ((v2 k : ℤ) + mm k)
        = 3 * (third (pp k) (-((v2 k : ℤ) + mm k)) : ℤ) - -((v2 k : ℤ) + mm k) := by
      unfold zz; ring
    rw [e]; exact this

/-- ranges of the coefficients of the root -/
theorem coef_range {k : ℕ} (h : Side k) :
    hh k < pp k ∧ 1 ≤ zz k ∧ zz k < pp k ∧ DD k < pp k ∧ ∀ ι, TT k ι < pp k := by
  have hp1 := (pp_basic h).1
  refine ⟨third_lt hp1 _, ?_, third_lt hp1 _, ?_, fun ι => ?_⟩
  · by_contra h0
    have hz : zz k = 0 := by omega
    have hd := (hz_dvd h).2
    rw [hz] at hd
    obtain ⟨c, hc⟩ := hd
    have hm := (m_dvd h).2
    have hvm := h.vm
    have h1 : (0 : ℤ) < (pp k : ℤ) * c := by rw [← hc]; push_cast; omega
    have h2 : (pp k : ℤ) * c < pp k := by rw [← hc]; push_cast; omega
    have hp0 : (0 : ℤ) < pp k := by exact_mod_cast hp1
    rcases le_or_gt c 0 with hc0 | hc0
    · nlinarith
    · nlinarith
  · obtain ⟨hJ, hD, -⟩ := J_st h
    have := (m_dvd h).2
    rcases hJ with hJ | hJ <;> rw [hJ] at hD <;> omega
  · unfold TT
    split_ifs <;> exact third_lt hp1 _

/-- `(p + 1)^m ≡ 1 + m p + C(m, 2) p² (mod p³)` over `ℤ` (auxiliary, leg S; `Params` does not import
`pow_b_mod_cube`) -/
theorem cube_aux (p m : ℕ) :
    (p : ℤ) ^ 3 ∣ ((p : ℤ) + 1) ^ m - (1 + (m : ℤ) * p + ((m.choose 2 : ℕ) : ℤ) * (p : ℤ) ^ 2) := by
  induction m with
  | zero => simp
  | succ m ih =>
    have := dvd_add (dvd_mul_of_dvd_right ih ((p : ℤ) + 1))
      (dvd_mul_left ((p : ℤ) ^ 3) ((m.choose 2 : ℕ) : ℤ))
    convert this using 1
    rw [Nat.choose_succ_succ', Nat.choose_one_right]
    push_cast
    ring

/-- **the relation package for the parameters of `k`** (PROOF §1 table and Lemma 1.1 (i), (ii), (iv); both
parities) -/
theorem rel_of_side {k : ℕ} (h : Side k) :
    Rel (pp k) (mm k) (ss k) (hh k) (zz k) (DD k) (JJ k) (kap0 k) (kap2 k) (v0 k) (v2 k) (aa k) (cc k)
      (bet k) (fun ι => (TT k ι : ℤ)) ((2 : ℤ) ^ (k * mm k)) := by
  obtain ⟨hp1, hp3, hpe⟩ := pp_basic h
  obtain ⟨hdh, hdz⟩ := hz_dvd h
  obtain ⟨hJ, hD, -⟩ := J_st h
  have hs2 := h.s2
  have hPs : (pp k : ℤ) + 1 = 2 ^ k := by exact_mod_cast pp_succ k
  have hEv : ((v0 k : ℤ) - v2 k) = VV k := by have := h.Vv; unfold v2; omega
  have hD' : 3 * (DD k : ℤ) + mm k = JJ k * pp k := by exact_mod_cast hD
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- h3
    unfold kap0; linarith [Int.ediv_mul_cancel hdh]
  · -- z3
    have hd' : (pp k : ℤ) ∣ (v2 k : ℤ) + mm k + 3 * zz k := by
      have e : (v2 k : ℤ) + mm k + 3 * zz k = 3 * (zz k : ℤ) + ((v2 k : ℤ) + mm k) := by ring
      rw [e]; exact hdz
    unfold kap2; linarith [Int.ediv_mul_cancel hd']
  · -- D3
    linarith
  · -- T0
    show (pp k : ℤ) ∣ 3 * (TT k 0 : ℤ) - ((aa k : ℤ) - kap0 k - 3 * (hh k : ℤ) ^ 2)
    unfold TT; rw [if_pos rfl]
    refine third_dvd hp1 hp3 _ (fun h0 => ?_)
    have he := hpe h0
    have hA : (3 : ℤ) ∣ (aa k : ℤ) - kap0 k := by
      unfold aa; dsimp only; rw [if_pos he]; omega
    obtain ⟨q, hq⟩ := hA
    exact ⟨q - (hh k : ℤ) ^ 2, by linear_combination hq⟩
  · -- Ts
    show (pp k : ℤ) ∣ 3 * (TT k (ss k) : ℤ)
      - (1 - (ss k : ℤ) - kap2 k - (mm k : ℤ) * v2 k - bet k - cc k + 3 * (zz k : ℤ) ^ 2)
    unfold TT; rw [if_neg (by omega), if_neg (lt_irrefl _)]
    refine third_dvd hp1 hp3 _ (fun h0 => ?_)
    have he := hpe h0
    obtain ⟨-, hm, -, -, -, -, hb⟩ := even_facts h he
    have hC : (3 : ℤ) ∣ (cc k : ℤ) - (1 - ss k - kap2 k) := by
      unfold cc; dsimp only; rw [if_pos he]; omega
    obtain ⟨q, hq⟩ := hC
    obtain ⟨a, ha⟩ := hm
    obtain ⟨b, hb⟩ := hb
    have ha' : (mm k : ℤ) = 3 * a := by exact_mod_cast ha
    have hb' : (bet k : ℤ) = 3 * b := by exact_mod_cast hb
    exact ⟨-q - (a : ℤ) * v2 k - (b : ℤ) + (zz k : ℤ) ^ 2, by rw [ha', hb']; linear_combination -hq⟩
  · -- Ti
    intro ι h0 hι
    show (pp k : ℤ) ∣ 3 * (TT k ι : ℤ) - (-2 - (mm k : ℤ) * v0 k - bet k - JJ k - 6 * (hh k : ℤ) * DD k
      - 3 * ((ι : ℤ) - 1) * (DD k : ℤ) ^ 2)
    unfold TT; rw [if_neg (by omega), if_pos hι]
    refine third_dvd hp1 hp3 _ (fun hp0 => ?_)
    obtain ⟨-, hm, -, -, -, hJ1, hb⟩ := even_facts h (hpe hp0)
    obtain ⟨a, ha⟩ := hm
    obtain ⟨b, hb⟩ := hb
    have ha' : (mm k : ℤ) = 3 * a := by exact_mod_cast ha
    have hb' : (bet k : ℤ) = 3 * b := by exact_mod_cast hb
    have hJ' : (JJ k : ℤ) = 1 := by rw [hJ1]; norm_num
    exact ⟨-1 - (a : ℤ) * v0 k - (b : ℤ) - 2 * (hh k : ℤ) * DD k - ((ι : ℤ) - 1) * (DD k : ℤ) ^ 2,
      by rw [ha', hb', hJ']; ring⟩
  · -- Gm: the synchronisation
    rw [hEv]
    obtain ⟨hFe, hFle, -⟩ := F_eq h
    have hF1 := hFe
    zify [hFle] at hF1
    have hE : (EE k : ℤ) = ss k * mm k := by rw [EE, Nat.cast_mul]
    rw [← hE]
    obtain ⟨M5, hM5, hM53⟩ : ∃ M5 : ℕ, mm k = 5 * M5 ∧ (k % 2 = 0 → 3 ∣ M5) := by
      unfold mm
      rcases Nat.mod_two_eq_zero_or_one k with he | ho
      · rw [(par_even (by have := h.k12; omega) he).1]
        exact ⟨3 * 2 ^ jj k, by ring, fun _ => dvd_mul_right 3 _⟩
      · rw [(par_odd (by have := h.k12; omega) ho).1]
        exact ⟨2 ^ jj k, rfl, fun h' => by omega⟩
    have hMc : (mm k : ℤ) = 5 * M5 := by exact_mod_cast hM5
    rw [hMc] at hF1 hD' ⊢
    set P : ℤ := (pp k : ℤ) with hP
    set Q : ℤ := (M5 : ℤ) - 9 + JJ k * (2 * (VV k : ℤ) - EE k) with hQ
    have h5 : (5 : ℤ) * ((M5 : ℤ) * ((EE k : ℤ) + VV k) * 5 + 9 - P * (M5 - 9)) = 0 := by
      linear_combination -hF1 + 45 * hPs
    have h5' : (M5 : ℤ) * ((EE k : ℤ) + VV k) * 5 + 9 - P * (M5 - 9) = 0 :=
      (mul_eq_zero.mp h5).resolve_left (by norm_num)
    have hX : 3 * (5 * (M5 : ℤ) * VV k + DD k * (2 * (VV k : ℤ) - EE k) + 3) = P * Q := by
      rw [hQ]; linear_combination (2 * (VV k : ℤ) - EE k) * hD' + h5'
    obtain ⟨Q', hQ'⟩ : (3 : ℤ) ∣ Q := by
      rcases Nat.mod_two_eq_zero_or_one k with he | ho
      · obtain ⟨-, hm, -, hV, -, hJ1, -⟩ := even_facts h he
        have h3M : (3 : ℤ) ∣ (M5 : ℤ) := by exact_mod_cast hM53 he
        have h3V : (3 : ℤ) ∣ (VV k : ℤ) := by exact_mod_cast hV
        have h3E : (3 : ℤ) ∣ (EE k : ℤ) := by
          rw [EE, Nat.cast_mul]; exact Dvd.dvd.mul_left (by exact_mod_cast hm) _
        have hJ' : (JJ k : ℤ) = 1 := by rw [hJ1]; norm_num
        rw [hQ, hJ']
        omega
      · have hp31 : pp k % 3 = 1 := (par_odd (by have := h.k12; omega) ho).2.2
        have hu : P = 3 * ((pp k / 3 : ℕ) : ℤ) + 1 := by rw [hP]; omega
        exact ⟨(5 * (M5 : ℤ) * VV k + DD k * (2 * (VV k : ℤ) - EE k) + 3) - ((pp k / 3 : ℕ) : ℤ) * Q,
          by linear_combination (-1 : ℤ) * hX - Q * hu⟩
    refine ⟨Q', ?_⟩
    have h3 : (3 : ℤ) * ((5 * (M5 : ℤ) * VV k + DD k * (2 * (VV k : ℤ) - EE k) + 3) - P * Q') = 0 := by
      linear_combination hX + P * hQ'
    have := (mul_eq_zero.mp h3).resolve_left (by norm_num)
    linear_combination this
  · -- Bm
    have hb : ((2 : ℤ) ^ (k * mm k)) = ((pp k : ℤ) + 1) ^ mm k := by rw [pow_mul, hPs]
    rw [hb]
    unfold bet
    exact cube_aux (pp k) (mm k)

/-- `dd k` is the middle intercept of `cube_prefix1`, and `3 d ≡ -3a - 3c + V² - 9s - 3 (mod p)` -/
theorem dd_facts {k : ℕ} (h : Side k) :
    dd k = -(aa k : ℤ) - cc k + 2 - 3 * ss k + (mm k : ℤ) * ((v0 k : ℤ) - v2 k)
        + 3 * ((hh k : ℤ) + zz k) ^ 2 + 3 * ((ss k : ℤ) - 1) * (DD k : ℤ) ^ 2
      ∧ (pp k : ℤ) ∣ 3 * dd k - (-3 * (aa k : ℤ) - 3 * cc k + (VV k : ℤ) ^ 2 - 9 * ss k - 3) := by
  have hEv : ((v0 k : ℤ) - v2 k) = VV k := by have := h.Vv; unfold v2; omega
  refine ⟨by unfold dd; rw [hEv], ?_⟩
  have := three_d (rel_of_side h)
  rw [hEv] at this
  exact this

/-! ## Size (`36 ≤ k`) -/

/-- existence of the canonical member and the side conditions for every admissible `k ≥ 36`
(referee A gap 1; referee B gaps 1, 3) -/
theorem side_of_ge {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : Side k := by
  sorry

/-- `m³ = (μ³ / 2^δ) b` with nine values of the ratio; two classes suffice -/
theorem m_class {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    (mm k ^ 3 ≤ 16 * 2 ^ k ∧ 15360 ≤ mm k) ∨ (mm k ^ 3 ≤ 8 * 2 ^ k ∧ 10240 ≤ mm k) := by
  sorry

theorem big_of_ge {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : Big k := by
  sorry

theorem head_of_ge {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : HeadOK k := by
  sorry

/-- the loss at the three cuts -/
theorem Lam_le {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    2 * Lam k ≤ 25 * mm k ^ 2 + 44 * ss k + 16 * mm k + 140 := by
  sorry

/-- **the final inequality** -/
theorem final_ineq {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    3 * 2 ^ k + 12 * Lam k + 564 * ss k ≤ 16 * (ss k * mm k) := by
  sorry

end F6A
