import F6A.Defs

/-!
# F6A.Arith: generic lemmas (no parameter of the root)
(BLUEPRINT-F6A §4.1, §4.3, §6.1–6.3). `dig_of_approx`, `pow_b_mod_sq`, `pow_b_mod_cube` are copied with their
proofs from `F12/conj12p/F12/Digits.lean` (reuse decided in BLUEPRINT-F6A §8.2).
-/

namespace F6A

open Finset

/-! ## Reused from F12 (proved) -/

/-- **Digit by approximation.** If `|Q N - Z b^(i+1)| < b^i` and `Q ∤ b Z`, the digit of `N` at
position `i` is `⌊b (Z mod Q) / Q⌋`. -/
theorem dig_of_approx {b Q N i Z : ℕ} (hb : 2 ≤ b) (hQ : 0 < Q) (hZ : ¬ Q ∣ b * Z)
    (h1 : Q * N < Z * b ^ (i + 1) + b ^ i) (h2 : Z * b ^ (i + 1) < Q * N + b ^ i) :
    Niceness.dig b N i = b * (Z % Q) / Q := by
  unfold Niceness.dig
  have hbi : 0 < b ^ i := by positivity
  set g := b * Z / Q with hg
  set r := b * Z % Q with hr
  have hgr : b * Z = Q * g + r := (Nat.div_add_mod _ _).symm
  have hr1 : 1 ≤ r := by
    rcases Nat.eq_zero_or_pos r with h | h
    · exact absurd (Nat.dvd_of_mod_eq_zero h) hZ
    · exact h
  have hrQ : r < Q := Nat.mod_lt _ hQ
  have hZb : Z * b ^ (i + 1) = Q * (g * b ^ i) + r * b ^ i := by
    rw [pow_succ]
    calc Z * (b ^ i * b) = (b * Z) * b ^ i := by ring
      _ = _ := by rw [hgr]; ring
  have hrb : b ^ i ≤ r * b ^ i := Nat.le_mul_of_pos_left _ hr1
  have hrb' : (r + 1) * b ^ i ≤ Q * b ^ i := Nat.mul_le_mul_right _ hrQ
  have hN : N / b ^ i = g := by
    apply Nat.div_eq_of_lt_le
    · have : Q * (g * b ^ i) < Q * N := by rw [hZb] at h2; linarith
      exact (Nat.lt_of_mul_lt_mul_left this).le
    · have : Q * N < Q * ((g + 1) * b ^ i) := by
        rw [hZb] at h1
        calc Q * N < Q * (g * b ^ i) + r * b ^ i + b ^ i := h1
          _ = Q * (g * b ^ i) + (r + 1) * b ^ i := by ring
          _ ≤ Q * (g * b ^ i) + Q * b ^ i := by linarith
          _ = Q * ((g + 1) * b ^ i) := by ring
      exact Nat.lt_of_mul_lt_mul_left this
  rw [hN]
  have hZ' : b * Z = b * (Z % Q) + Q * (b * (Z / Q)) := by
    conv_lhs => rw [← Nat.mod_add_div Z Q]
    ring
  have hlt : b * (Z % Q) / Q < b := by
    rw [Nat.div_lt_iff_lt_mul hQ]
    exact Nat.mul_lt_mul_of_pos_left (Nat.mod_lt _ hQ) (by omega)
  rw [hg, hZ', Nat.add_mul_div_left _ _ hQ, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hlt]

/-! ## Powers of `b = m + 1` modulo `m²` and `m³` -/


theorem pow_b_mod_sq (m k : ℕ) : (m + 1) ^ k ≡ 1 + k * m [MOD m ^ 2] := by
  rw [Nat.modEq_iff_dvd]
  induction k with
  | zero => simp
  | succ k ih =>
    push_cast at ih ⊢
    have : (1 + ((k : ℤ) + 1) * m) - ((m : ℤ) + 1) ^ (k + 1)
        = ((m : ℤ) + 1) * ((1 + (k : ℤ) * m) - ((m : ℤ) + 1) ^ k) - (k : ℤ) * m ^ 2 := by ring
    rw [this]
    exact dvd_sub (dvd_mul_of_dvd_right ih _) (dvd_mul_left _ _)

theorem pow_b_mod_cube (m k : ℕ) : (m + 1) ^ k ≡ 1 + k * m + k.choose 2 * m ^ 2 [MOD m ^ 3] := by
  rw [Nat.modEq_iff_dvd]
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.choose_succ_succ', Nat.choose_one_right]
    push_cast at ih ⊢
    have : (1 + ((k : ℤ) + 1) * m + ((k : ℤ) + (k.choose 2 : ℕ)) * m ^ 2) - ((m : ℤ) + 1) ^ (k + 1)
        = ((m : ℤ) + 1) * ((1 + (k : ℤ) * m + (k.choose 2 : ℕ) * m ^ 2) - ((m : ℤ) + 1) ^ k)
          - ((k.choose 2 : ℕ) : ℤ) * m ^ 3 := by ring
    rw [this]
    exact dvd_sub (dvd_mul_of_dvd_right ih _) (dvd_mul_left _ _)

/-! ## The digit of an orbit value -/

/-- **Cube floor.** If `x < p³` and `x ≡ l + p² y (mod p³)` with `l < p²`, then
`⌊b x / p³⌋ = (y mod p) + [p³ ≤ p² (y mod p) + (p + 1) l]`, `b = p + 1`. -/
theorem cube_floor {p x l : ℕ} {y : ℤ} (hp : 2 ≤ p) (hx : x < p ^ 3) (hl : l < p ^ 2)
    (h : (x : ℤ) ≡ l + (p : ℤ) ^ 2 * y [ZMOD (p : ℤ) ^ 3]) :
    (p + 1) * x / p ^ 3 = cdig p y l := by
  have hp0 : (0 : ℤ) < p := by exact_mod_cast (show 0 < p by omega)
  have hY0 : 0 ≤ y % p := Int.emod_nonneg _ hp0.ne'
  have hY1 : y % p < p := Int.emod_lt_of_pos _ hp0
  have hYc : (((y % p).toNat : ℕ) : ℤ) = y % p := Int.toNat_of_nonneg hY0
  have hYp : (y % p).toNat < p := by omega
  generalize hY : (y % p).toNat = Y at hYc hYp
  have hlt : l + p ^ 2 * Y < p ^ 3 := by
    have : p ^ 2 * (Y + 1) ≤ p ^ 2 * p := Nat.mul_le_mul_left _ hYp
    have e : p ^ 2 * p = p ^ 3 := by ring
    have e' : p ^ 2 * (Y + 1) = p ^ 2 * Y + p ^ 2 := by ring
    omega
  have hxe : x = l + p ^ 2 * Y := by
    have h2 : (l : ℤ) + (p : ℤ) ^ 2 * y ≡ l + (p : ℤ) ^ 2 * Y [ZMOD (p : ℤ) ^ 3] := by
      rw [Int.modEq_iff_dvd]
      refine ⟨-(y / p), ?_⟩
      have := Int.mul_ediv_add_emod y p
      rw [hYc]
      linear_combination (p : ℤ) ^ 2 * this
    have h3 := h.trans h2
    have hx' : ((x : ℤ)) % (p : ℤ) ^ 3 = x :=
      Int.emod_eq_of_lt (by positivity) (by exact_mod_cast hx)
    have hy' : ((l : ℤ) + (p : ℤ) ^ 2 * Y) % (p : ℤ) ^ 3 = l + (p : ℤ) ^ 2 * Y :=
      Int.emod_eq_of_lt (by positivity) (by exact_mod_cast hlt)
    unfold Int.ModEq at h3
    rw [hx', hy'] at h3
    exact_mod_cast h3
  subst hxe
  unfold cdig
  rw [hY]
  have key : (p + 1) * (l + p ^ 2 * Y) = (p ^ 2 * Y + (p + 1) * l) + p ^ 3 * Y := by ring
  have hp3 : 0 < p ^ 3 := by positivity
  rw [key, Nat.add_mul_div_left _ _ hp3]
  have hR : p ^ 2 * Y + (p + 1) * l < 2 * p ^ 3 := by
    have a1 : p ^ 2 * (Y + 1) ≤ p ^ 2 * p := Nat.mul_le_mul_left _ hYp
    have a2 : (p + 1) * (l + 1) ≤ (p + 1) * p ^ 2 := Nat.mul_le_mul_left _ hl
    have e1 : p ^ 2 * p = p ^ 3 := by ring
    have e2 : p ^ 2 * (Y + 1) = p ^ 2 * Y + p ^ 2 := by ring
    have e3 : (p + 1) * (l + 1) = (p + 1) * l + p + 1 := by ring
    have e4 : (p + 1) * p ^ 2 = p ^ 3 + p ^ 2 := by ring
    omega
  split_ifs with hc
  · have : (p ^ 2 * Y + (p + 1) * l) / p ^ 3 = 1 :=
      Nat.div_eq_of_lt_le (by omega) (by omega)
    omega
  · have : (p ^ 2 * Y + (p + 1) * l) / p ^ 3 = 0 := Nat.div_eq_of_lt (by omega)
    omega

/-- **Square floor.** -/
theorem sq_floor {p x l : ℕ} {y : ℤ} (hp : 2 ≤ p) (hx : x < p ^ 2) (hl : l < p)
    (h : (x : ℤ) ≡ l + (p : ℤ) * y [ZMOD (p : ℤ) ^ 2]) :
    (p + 1) * x / p ^ 2 = sdig p y l := by
  have hp0 : (0 : ℤ) < p := by exact_mod_cast (show 0 < p by omega)
  have hY0 : 0 ≤ y % p := Int.emod_nonneg _ hp0.ne'
  have hY1 : y % p < p := Int.emod_lt_of_pos _ hp0
  have hYc : (((y % p).toNat : ℕ) : ℤ) = y % p := Int.toNat_of_nonneg hY0
  have hYp : (y % p).toNat < p := by omega
  generalize hY : (y % p).toNat = Y at hYc hYp
  have hlt : l + p * Y < p ^ 2 := by
    have : p * (Y + 1) ≤ p * p := Nat.mul_le_mul_left _ hYp
    have e : p * p = p ^ 2 := by ring
    have e' : p * (Y + 1) = p * Y + p := by ring
    omega
  have hxe : x = l + p * Y := by
    have h2 : (l : ℤ) + (p : ℤ) * y ≡ l + (p : ℤ) * Y [ZMOD (p : ℤ) ^ 2] := by
      rw [Int.modEq_iff_dvd]
      refine ⟨-(y / p), ?_⟩
      have := Int.mul_ediv_add_emod y p
      rw [hYc]
      linear_combination (p : ℤ) * this
    have h3 := h.trans h2
    have hx' : ((x : ℤ)) % (p : ℤ) ^ 2 = x :=
      Int.emod_eq_of_lt (by positivity) (by exact_mod_cast hx)
    have hy' : ((l : ℤ) + (p : ℤ) * Y) % (p : ℤ) ^ 2 = l + (p : ℤ) * Y :=
      Int.emod_eq_of_lt (by positivity) (by exact_mod_cast hlt)
    unfold Int.ModEq at h3
    rw [hx', hy'] at h3
    exact_mod_cast h3
  subst hxe
  unfold sdig
  rw [hY]
  have key : (p + 1) * (l + p * Y) = (p * Y + (p + 1) * l) + p ^ 2 * Y := by ring
  have hp3 : 0 < p ^ 2 := by positivity
  rw [key, Nat.add_mul_div_left _ _ hp3]
  have hR : p * Y + (p + 1) * l < 2 * p ^ 2 := by
    have a1 : p * (Y + 1) ≤ p * p := Nat.mul_le_mul_left _ hYp
    have a2 : (p + 1) * (l + 1) ≤ (p + 1) * p := Nat.mul_le_mul_left _ hl
    have e1 : p * p = p ^ 2 := by ring
    have e2 : p * (Y + 1) = p * Y + p := by ring
    have e3 : (p + 1) * (l + 1) = (p + 1) * l + p + 1 := by ring
    have e4 : (p + 1) * p = p ^ 2 + p := by ring
    omega
  split_ifs with hc
  · have : (p * Y + (p + 1) * l) / p ^ 2 = 1 :=
      Nat.div_eq_of_lt_le (by omega) (by omega)
    omega
  · have : (p * Y + (p + 1) * l) / p ^ 2 = 0 := Nat.div_eq_of_lt (by omega)
    omega

/-- with the same `l`, equal cube digits have equal `y mod p` (the carry is monotone) -/
theorem cdig_inj {p : ℕ} (hp : 1 ≤ p) {y y' : ℤ} {l : ℕ} (h : cdig p y l = cdig p y' l) :
    y ≡ y' [ZMOD p] := by
  have hp0 : (0 : ℤ) < p := by exact_mod_cast hp
  have hY0 : 0 ≤ y % p := Int.emod_nonneg _ hp0.ne'
  have hY0' : 0 ≤ y' % p := Int.emod_nonneg _ hp0.ne'
  show y % p = y' % p
  unfold cdig at h
  rcases lt_trichotomy (y % p).toNat (y' % p).toNat with hl | hl | hl
  · have := Nat.mul_le_mul_left (p ^ 2) hl.le
    split_ifs at h <;> omega
  · omega
  · have := Nat.mul_le_mul_left (p ^ 2) hl.le
    split_ifs at h <;> omega

theorem sdig_inj {p : ℕ} (hp : 1 ≤ p) {y y' : ℤ} {l : ℕ} (h : sdig p y l = sdig p y' l) :
    y ≡ y' [ZMOD p] := by
  have hp0 : (0 : ℤ) < p := by exact_mod_cast hp
  have hY0 : 0 ≤ y % p := Int.emod_nonneg _ hp0.ne'
  have hY0' : 0 ≤ y' % p := Int.emod_nonneg _ hp0.ne'
  show y % p = y' % p
  unfold sdig at h
  rcases lt_trichotomy (y % p).toNat (y' % p).toNat with hl | hl | hl
  · have := Nat.mul_le_mul_left p hl.le
    split_ifs at h <;> omega
  · omega
  · have := Nat.mul_le_mul_left p hl.le
    split_ifs at h <;> omega

/-- equal cube digits: the `y` differ by `-1`, `0` or `1` modulo `p`; when they differ, the larger
`y mod p` is the one without carry -/
theorem cdig_near {p : ℕ} (hp : 1 ≤ p) {y y' : ℤ} {l l' : ℕ} (h : cdig p y l = cdig p y' l') :
    y ≡ y' [ZMOD p] ∨ ((y % p).toNat = (y' % p).toNat + 1 ∧ cdig p y l = (y % p).toNat)
      ∨ ((y' % p).toNat = (y % p).toNat + 1 ∧ cdig p y' l' = (y' % p).toNat) := by
  have hp0 : (0 : ℤ) < p := by exact_mod_cast hp
  have hY0 : 0 ≤ y % p := Int.emod_nonneg _ hp0.ne'
  have hY0' : 0 ≤ y' % p := Int.emod_nonneg _ hp0.ne'
  unfold Int.ModEq
  unfold cdig at h ⊢
  split_ifs at h ⊢ <;> omega

theorem cdig_nocarry {p : ℕ} {y : ℤ} {l : ℕ} (h : p ^ 2 * (y % p).toNat + (p + 1) * l < p ^ 3) :
    cdig p y l = (y % p).toNat := by
  unfold cdig
  rw [if_neg (by omega)]
  simp

theorem cdig_lt {p : ℕ} (hp : 1 ≤ p) (y : ℤ) (l : ℕ) : cdig p y l ≤ p := by
  have hp0 : (0 : ℤ) < p := by exact_mod_cast hp
  have hY0 : 0 ≤ y % p := Int.emod_nonneg _ hp0.ne'
  have hY1 : y % p < p := Int.emod_lt_of_pos _ hp0
  unfold cdig
  split_ifs <;> omega

theorem cdig_phase {p : ℕ} (hp : 1 ≤ p) (y : ℤ) (l : ℕ) :
    ∃ c : ℤ, 0 ≤ c ∧ c ≤ 1 ∧ 3 * (cdig p y l : ℤ) ≡ 3 * y + 3 * c [ZMOD p] := by
  have hp0 : (0 : ℤ) < p := by exact_mod_cast hp
  have hY0 : 0 ≤ y % p := Int.emod_nonneg _ hp0.ne'
  have hYc : (((y % p).toNat : ℕ) : ℤ) = y % p := Int.toNat_of_nonneg hY0
  have hm : y % p ≡ y [ZMOD p] := Int.mod_modEq y p
  unfold cdig
  split_ifs
  · refine ⟨1, by norm_num, le_rfl, ?_⟩
    push_cast
    rw [hYc]
    exact ((hm.add_right 1).mul_left 3).trans (by ring_nf; rfl)
  · refine ⟨0, le_rfl, by norm_num, ?_⟩
    push_cast
    rw [hYc]
    exact ((hm.add_right 0).mul_left 3).trans (by ring_nf; rfl)

theorem sdig_phase {p : ℕ} (hp : 1 ≤ p) (y : ℤ) (l : ℕ) :
    ∃ c : ℤ, 0 ≤ c ∧ c ≤ 1 ∧ 3 * (sdig p y l : ℤ) ≡ 3 * y + 3 * c [ZMOD p] := by
  have hp0 : (0 : ℤ) < p := by exact_mod_cast hp
  have hY0 : 0 ≤ y % p := Int.emod_nonneg _ hp0.ne'
  have hYc : (((y % p).toNat : ℕ) : ℤ) = y % p := Int.toNat_of_nonneg hY0
  have hm : y % p ≡ y [ZMOD p] := Int.mod_modEq y p
  unfold sdig
  split_ifs
  · refine ⟨1, by norm_num, le_rfl, ?_⟩
    push_cast
    rw [hYc]
    exact ((hm.add_right 1).mul_left 3).trans (by ring_nf; rfl)
  · refine ⟨0, le_rfl, by norm_num, ?_⟩
    push_cast
    rw [hYc]
    exact ((hm.add_right 0).mul_left 3).trans (by ring_nf; rfl)

/-- for `l = p - 1` the carry is `1` unless `y ≡ 0`: `3 · sdig ≡ 3 y + 3` or the digit is `0` -/
theorem sdig_top {p : ℕ} (hp : 2 ≤ p) (y : ℤ) :
    sdig p y (p - 1) = (if (y % p).toNat = 0 then 0 else (y % p).toNat + 1) := by
  have e : (p + 1) * (p - 1) + 1 = p ^ 2 := by
    obtain ⟨q, rfl⟩ : ∃ q, p = q + 1 := ⟨p - 1, by omega⟩
    simp only [Nat.add_sub_cancel]
    ring
  unfold sdig
  generalize (y % p).toNat = Y
  have h1 : Y ≤ p * Y := Nat.le_mul_of_pos_left _ (by omega)
  by_cases hY : Y = 0
  · subst hY
    simp only [mul_zero, zero_add, if_true]
    rw [if_neg (by omega)]
  · rw [if_neg hY, if_pos (by omega)]

/-! ## Separation by phase, and counting by phase -/

/-- two digits whose tripled values are congruent to different integers less than `p` apart differ -/
theorem phase_sep {p : ℕ} {d d' : ℕ} {Φ Φ' : ℤ} (h : 3 * (d : ℤ) ≡ Φ [ZMOD p])
    (h' : 3 * (d' : ℤ) ≡ Φ' [ZMOD p]) (hlt : Φ < Φ') (hp : Φ' < Φ + p) : d ≠ d' := by
  rintro rfl
  have h2 : Φ ≡ Φ' [ZMOD p] := h.symm.trans h'
  have hd := Int.ModEq.dvd h2
  have := Int.le_of_dvd (by linarith) hd
  linarith

/-- at most `3 L` indices have their phase in an interval of `L` integers, when `y` is injective mod `p`
and `Φ ≡ 3 y` -/
theorem card_phase_le {α : Type*} [DecidableEq α] {p : ℕ} (hp : 1 ≤ p) (S : Finset α) (y Φ : α → ℤ)
    (hinj : ∀ x ∈ S, ∀ x' ∈ S, y x ≡ y x' [ZMOD p] → x = x')
    (hΦ : ∀ x ∈ S, 3 * y x ≡ Φ x [ZMOD p]) (u : ℤ) (L : ℕ) :
    (S.filter (fun x => u ≤ Φ x ∧ Φ x < u + L)).card ≤ 3 * L := by
  have hp0 : (0 : ℤ) < p := by exact_mod_cast hp
  set T : Finset (ℤ × ℤ) := (Finset.Ico u (u + L)) ×ˢ (Finset.Ico (0 : ℤ) 3) with hT
  have hTc : T.card = 3 * L := by
    rw [hT, Finset.card_product, Int.card_Ico, Int.card_Ico]
    simp only [add_sub_cancel_left, sub_zero, Int.toNat_natCast]
    norm_num
    ring
  rw [← hTc]
  refine Finset.card_le_card_of_injOn (fun x => (Φ x, 3 * (y x % p) / p)) ?_ ?_
  · intro x hx
    rw [Finset.mem_coe, Finset.mem_filter] at hx
    rw [Finset.mem_coe, hT, Finset.mem_product, Finset.mem_Ico, Finset.mem_Ico]
    have hY0 : 0 ≤ y x % p := Int.emod_nonneg _ hp0.ne'
    have hY1 : y x % p < p := Int.emod_lt_of_pos _ hp0
    refine ⟨⟨hx.2.1, hx.2.2⟩, Int.ediv_nonneg (by linarith) hp0.le, ?_⟩
    exact Int.ediv_lt_of_lt_mul hp0 (by linarith)
  · intro x hx x' hx' hxx
    rw [Finset.mem_coe, Finset.mem_filter] at hx hx'
    simp only [Prod.mk.injEq] at hxx
    obtain ⟨hΦe, hq⟩ := hxx
    apply hinj x hx.1 x' hx'.1
    have hc : 3 * y x ≡ 3 * y x' [ZMOD p] := by
      have := hΦ x hx.1
      rw [hΦe] at this
      exact this.trans (hΦ x' hx'.1).symm
    have h1 : 3 * (y x % p) ≡ 3 * (y x' % p) [ZMOD p] :=
      ((Int.mod_modEq _ _).mul_left 3).trans (hc.trans ((Int.mod_modEq _ _).mul_left 3).symm)
    unfold Int.ModEq at h1
    have e1 := Int.mul_ediv_add_emod (3 * (y x % p)) p
    have e2 := Int.mul_ediv_add_emod (3 * (y x' % p)) p
    rw [hq] at e1
    show y x % p = y x' % p
    linarith

/-! ## Splitting a sum of terms `c ν · b ^ π ν` at a position -/

/-- the terms at positions `≥ Y` are a multiple of `b ^ Y`; the others, all at least `w + 1` below `Y`,
add up to at most `b ^ (Y - w - 1)` times the sum of the coefficients -/
theorem split_sum {b : ℕ} (hb : 2 ≤ b) (n : ℕ) (c π : ℕ → ℕ) (Y w : ℕ)
    (hπ : ∀ ν < n, Y ≤ π ν ∨ π ν + w < Y) :
    ∃ R : ℕ, ∑ ν ∈ range n, c ν * b ^ π ν
        = b ^ Y * (∑ ν ∈ (range n).filter (fun ν => Y ≤ π ν), c ν * b ^ (π ν - Y)) + R
      ∧ R * b ^ (w + 1) ≤ b ^ Y * ∑ ν ∈ range n, c ν := by
  refine ⟨∑ ν ∈ (range n).filter (fun ν => ¬ Y ≤ π ν), c ν * b ^ π ν, ?_, ?_⟩
  · rw [← Finset.sum_filter_add_sum_filter_not (range n) (fun ν => Y ≤ π ν)]
    congr 1
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro ν hν
    rw [Finset.mem_filter] at hν
    calc c ν * b ^ π ν = c ν * b ^ (Y + (π ν - Y)) := by rw [Nat.add_sub_cancel' hν.2]
      _ = b ^ Y * (c ν * b ^ (π ν - Y)) := by rw [pow_add]; ring
  · rw [Finset.sum_mul, Finset.mul_sum]
    calc ∑ ν ∈ (range n).filter (fun ν => ¬ Y ≤ π ν), c ν * b ^ π ν * b ^ (w + 1)
        ≤ ∑ ν ∈ (range n).filter (fun ν => ¬ Y ≤ π ν), b ^ Y * c ν := by
          apply Finset.sum_le_sum
          intro ν hν
          rw [Finset.mem_filter, Finset.mem_range] at hν
          have hlt : π ν + w < Y := (hπ ν hν.1).resolve_left hν.2
          calc c ν * b ^ π ν * b ^ (w + 1) = c ν * b ^ (π ν + (w + 1)) := by rw [pow_add]; ring
            _ ≤ c ν * b ^ Y := Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by omega) (by omega))
            _ = b ^ Y * c ν := by ring
      _ ≤ ∑ ν ∈ range n, b ^ Y * c ν :=
          Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _) (fun _ _ _ => Nat.zero_le _)

/-- the window rule: positions `π0 + j m` (all `j`) are `≥ Y` or more than `w` below `Y = M m - r` -/
theorem window {m r w : ℕ} (M π0 : ℕ) (hg : (r + π0) % m + w < m) (hM : r ≤ M * m) (j : ℕ) :
    M * m - r ≤ π0 + j * m ∨ π0 + j * m + w < M * m - r := by
  have hm : 0 < m := by omega
  have hdm := Nat.mod_add_div (r + π0) m
  generalize (r + π0) % m = g at hg hdm
  generalize (r + π0) / m = c at hdm
  by_cases hc : M ≤ c + j
  · left
    have : M * m ≤ c * m + j * m := by rw [← add_mul]; exact Nat.mul_le_mul_right _ hc
    have e : m * c = c * m := by ring
    omega
  · right
    have : c * m + j * m + m ≤ M * m := by
      have := Nat.mul_le_mul_right m (show c + j + 1 ≤ M by omega)
      rw [add_mul, add_mul, one_mul] at this
      exact this
    have e : m * c = c * m := by ring
    omega

end F6A
