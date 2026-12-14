import F6A.Arith
import F6A.Params

/-!
# F6A.Expand: the digits of `n²`, `n³` on the used positions
(BLUEPRINT-F6A §4; PROOF-v1 §3, Lemmas 3.1, 3.2, 4.1, with windows 12 and 8 and no margin analysis).
-/

namespace F6A

open Finset Polynomial

/-- the coefficients `A_ι` as natural numbers -/
def AN (k ι : ℕ) : ℕ :=
  (if ι = 0 then 1 else 0) + pp k * HH k ι + pp k ^ 2 * TT k ι - (if ι = ss k then 1 else 0)

/-- the grid part of `p · n`: `G = Σ_{ι ≤ s} A_ι b^((s - ι) m)` -/
def GG (k : ℕ) : ℕ := ∑ ι ∈ range (ss k + 1), AN k ι * 2 ^ (k * ((ss k - ι) * mm k))

/-- the grid polynomial `A(X) = Σ A_ι X^ι` over `ℤ` -/
noncomputable def Apoly (k : ℕ) : ℤ[X] :=
  polyOf (ss k) (Ac (pp k) (ss k) (hh k) (zz k) (DD k) (fun ι => (TT k ι : ℤ)))

theorem AN_cast {k : ℕ} (h : Side k) {ι : ℕ} (hι : ι ≤ ss k) :
    (AN k ι : ℤ) = Ac (pp k) (ss k) (hh k) (zz k) (DD k) (fun ι => (TT k ι : ℤ)) ι
      ∧ AN k ι < pp k ^ 3 := by
  sorry

/-- `p n = c* p³ b^(L-3) + G` (PROOF §2, first display) -/
theorem p_root {k : ℕ} (h : Side k) :
    pp k * root k = cstar k * pp k ^ 3 * 2 ^ (k * (LL k - 3)) + GG k := by
  sorry

/-- `G^e = Σ_ν [A^e]_ν B^(e s - ν)`, with nonnegative coefficients summing to `(Σ A_ι)^e ≤ ((s+1) p³)^e` -/
theorem GG_pow {k : ℕ} (h : Side k) (e : ℕ) :
    ((GG k : ℤ) ^ e = ∑ ν ∈ range (e * ss k + 1),
        (Apoly k ^ e).coeff ν * ((2 : ℤ) ^ (k * mm k)) ^ (e * ss k - ν))
      ∧ (∀ ν, 0 ≤ (Apoly k ^ e).coeff ν)
      ∧ ∑ ν ∈ range (e * ss k + 1), (Apoly k ^ e).coeff ν ≤ (((ss k + 1) * pp k ^ 3 : ℕ) : ℤ) ^ e := by
  sorry

/-- **the split of `(p n)³` at a used position** (PROOF Lemma 3.2, first half): `Y = (3s - t) m - r` is the
position above the digit; the part above is `≡ b^r W_t (mod p³)`, the part below is `< b^(Y-1)` -/
theorem cube_split {k : ℕ} (h : Side k) {t r : ℕ} (ht : t < 3 * ss k) (hr : r ∈ rowsC k) :
    ∃ Z R : ℕ, (pp k * root k) ^ 3 = Z * 2 ^ (k * ((3 * ss k - t) * mm k - r)) + R
      ∧ R * 2 ^ k < 2 ^ (k * ((3 * ss k - t) * mm k - r))
      ∧ (Z : ℤ) ≡ 2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ) ^ 3] := by
  sorry

theorem sq_split {k : ℕ} (h : Side k) {t r : ℕ} (ht : t < 2 * ss k) (hr : r ∈ rowsS k) :
    ∃ Z R : ℕ, (pp k * root k) ^ 2 = Z * 2 ^ (k * ((2 * ss k - t) * mm k - r)) + R
      ∧ R * 2 ^ k < 2 ^ (k * ((2 * ss k - t) * mm k - r))
      ∧ (Z : ℤ) ≡ 2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ) ^ 2] := by
  sorry

theorem nd3 {p W u A B : ℤ} (hW : W ≡ u + p * A + p ^ 2 * B [ZMOD p ^ 3]) (hu : ¬ p ∣ u) : ¬ p ∣ W := by
  intro hd
  have h1 : W ≡ u + p * A + p ^ 2 * B [ZMOD p] := Int.ModEq.of_dvd ⟨p ^ 2, by ring⟩ hW
  have h2 : p ∣ u + p * A + p ^ 2 * B := (Int.ModEq.dvd_iff h1).1 hd
  apply hu
  have e : u = (u + p * A + p ^ 2 * B) - p * (A + p * B) := by ring
  rw [e]
  exact dvd_sub h2 (dvd_mul_right _ _)

theorem nd3' {p W u A B : ℤ} (hW : W ≡ u - p * A + p ^ 2 * B [ZMOD p ^ 3]) (hu : ¬ p ∣ u) : ¬ p ∣ W := by
  intro hd
  have h1 : W ≡ u - p * A + p ^ 2 * B [ZMOD p] := Int.ModEq.of_dvd ⟨p ^ 2, by ring⟩ hW
  have h2 : p ∣ u - p * A + p ^ 2 * B := (Int.ModEq.dvd_iff h1).1 hd
  apply hu
  have e : u = (u - p * A + p ^ 2 * B) - p * (-A + p * B) := by ring
  rw [e]
  exact dvd_sub h2 (dvd_mul_right _ _)

theorem nd2 {p W u A : ℤ} (hW : W ≡ u + p * A [ZMOD p ^ 2]) (hu : ¬ p ∣ u) : ¬ p ∣ W := by
  intro hd
  have h1 : W ≡ u + p * A [ZMOD p] := Int.ModEq.of_dvd ⟨p, by ring⟩ hW
  have h2 : p ∣ u + p * A := (Int.ModEq.dvd_iff h1).1 hd
  apply hu
  have e : u = (u + p * A) - p * A := by ring
  rw [e]
  exact dvd_sub h2 (dvd_mul_right _ _)

/-- the prefixes are prime to `p` (they are `≡ 1` or `≡ -2`, and `p` is odd) -/
theorem pre_unit {k : ℕ} (h : Side k) {t : ℕ} :
    (t < 3 * ss k → ¬ (pp k : ℤ) ∣ pre (Apoly k ^ 3) (2 ^ (k * mm k)) t)
      ∧ (t < 2 * ss k → ¬ (pp k : ℤ) ∣ pre (Apoly k ^ 2) (2 ^ (k * mm k)) t) := by
  have hsucc := pp_succ k
  have h2k : 4096 ≤ 2 ^ k := by
    calc 4096 = 2 ^ 12 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) h.k12
  have hp : 4095 ≤ pp k := by omega
  have hpZ : (4095 : ℤ) ≤ (pp k : ℤ) := by exact_mod_cast hp
  have hs2 := h.s2
  have n1 : ¬ (pp k : ℤ) ∣ 1 := by
    intro hd
    have := Int.le_of_dvd (by norm_num) hd
    omega
  have n1' : ¬ (pp k : ℤ) ∣ -1 := by
    intro hd
    have := Int.le_of_dvd (by norm_num) ((dvd_neg).1 hd)
    omega
  have n2 : ¬ (pp k : ℤ) ∣ -2 := by
    intro hd
    have := Int.le_of_dvd (by norm_num) ((dvd_neg).1 hd)
    omega
  have hi : t % ss k < ss k := Nat.mod_lt _ (by omega)
  have hdm := Nat.div_add_mod t (ss k)
  have hB : (pp k : ℤ) ^ 2 ∣ (2 : ℤ) ^ (k * mm k) - (1 + (mm k : ℤ) * (pp k : ℤ)) := by
    obtain ⟨w, hw⟩ := (rel_of_side h).Bm
    exact ⟨(pp k : ℤ) * w + (bet k : ℤ), by linear_combination hw⟩
  constructor
  · intro ht
    have hq : t / ss k < 3 := Nat.div_lt_of_lt_mul (by omega)
    obtain ⟨q, hqdef⟩ : ∃ q, q = t / ss k := ⟨_, rfl⟩
    rw [← hqdef] at hdm hq
    interval_cases q
    · rw [Nat.mul_zero, Nat.zero_add] at hdm
      rw [← hdm]
      exact nd3 (cube_prefix0 (rel_of_side h) hs2 hi) n1
    · rw [Nat.mul_one] at hdm
      rw [← hdm]
      exact nd3' (cube_prefix1 (rel_of_side h) hs2 hi) n2
    · have e : t = 2 * ss k + t % ss k := by omega
      rw [e]
      exact nd3 (cube_prefix2 (rel_of_side h) hs2 hi) n1
  · intro ht
    have hq : t / ss k < 2 := Nat.div_lt_of_lt_mul (by omega)
    have hsq := sq_prefix (hh k : ℤ) (zz k : ℤ) (DD k : ℤ) (fun ι => (TT k ι : ℤ)) hB
      (by omega : 1 ≤ ss k) hi
    obtain ⟨q, hqdef⟩ : ∃ q, q = t / ss k := ⟨_, rfl⟩
    rw [← hqdef] at hdm hq
    interval_cases q
    · rw [Nat.mul_zero, Nat.zero_add] at hdm
      rw [← hdm]
      exact nd2 hsq.1 n1
    · rw [Nat.mul_one] at hdm
      rw [← hdm]
      exact nd2 hsq.2 n1'

/-- the digit as the floor of the orbit value (PROOF Lemma 3.2) -/
theorem cube_raw {k : ℕ} (h : Side k) {t r : ℕ} (ht : t < 3 * ss k) (hr : r ∈ rowsC k) :
    Niceness.dig (2 ^ k) (root k ^ 3) ((3 * ss k - t) * mm k - 1 - r)
      = 2 ^ k * ((2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t) % (pp k : ℤ) ^ 3).toNat
          / pp k ^ 3 := by
  obtain ⟨Z, R, hsplit, hR, hZ⟩ := cube_split h ht hr
  have hsucc := pp_succ k
  have h2k : 4096 ≤ 2 ^ k := by
    calc 4096 = 2 ^ 12 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) h.k12
  have hb : 2 ≤ 2 ^ k := by omega
  have hp1 : 1 ≤ pp k := by omega
  have hr12 : r + 12 < mm k := by
    unfold rowsC at hr
    rw [Finset.mem_filter] at hr
    exact hr.2.1
  obtain ⟨y, hy1, hy2⟩ : ∃ y, (3 * ss k - t) * mm k - r = y + 1 ∧ (3 * ss k - t) * mm k - 1 - r = y := by
    have h1 : mm k ≤ (3 * ss k - t) * mm k := Nat.le_mul_of_pos_left _ (by omega)
    exact ⟨(3 * ss k - t) * mm k - r - 1, by omega, by omega⟩
  rw [hy2]
  rw [hy1] at hsplit hR
  have hQ : 0 < pp k ^ 3 := by positivity
  have hQN : pp k ^ 3 * root k ^ 3 = Z * (2 ^ k) ^ (y + 1) + R := by
    rw [← mul_pow, hsplit, ← pow_mul]
  have hbpos : 0 < (2 ^ k) ^ y := by positivity
  have hRlt : R < (2 ^ k) ^ y := by
    have e : 2 ^ (k * (y + 1)) = (2 ^ k) ^ y * 2 ^ k := by rw [pow_mul, pow_succ]
    rw [e] at hR
    exact Nat.lt_of_mul_lt_mul_right hR
  have hsZ : ((pp k : ℤ) + 1) = (2 : ℤ) ^ k := by exact_mod_cast hsucc
  have h2p : (2 : ℤ) ^ k ≡ 1 [ZMOD (pp k : ℤ)] := by
    rw [← hsZ, Int.modEq_iff_dvd]
    exact ⟨-1, by ring⟩
  have hZp : (Z : ℤ) ≡ pre (Apoly k ^ 3) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] := by
    have h1 : (Z : ℤ) ≡ 2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] :=
      Int.ModEq.of_dvd ⟨(pp k : ℤ) ^ 2, by ring⟩ hZ
    have h2 : (2 : ℤ) ^ (k * r) ≡ 1 [ZMOD (pp k : ℤ)] := by
      rw [pow_mul]
      simpa using h2p.pow r
    calc (Z : ℤ) ≡ 2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] := h1
      _ ≡ 1 * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] := Int.ModEq.mul_right _ h2
      _ = pre (Apoly k ^ 3) (2 ^ (k * mm k)) t := one_mul _
  have hnd : ¬ pp k ^ 3 ∣ 2 ^ k * Z := by
    intro hd
    have h1 : ((pp k ^ 3 : ℕ) : ℤ) ∣ ((2 ^ k * Z : ℕ) : ℤ) := Int.natCast_dvd_natCast.2 hd
    have h1' : (pp k : ℤ) ^ 3 ∣ (2 : ℤ) ^ k * (Z : ℤ) := by exact_mod_cast h1
    have h2 : (pp k : ℤ) ∣ (2 : ℤ) ^ k * (Z : ℤ) := dvd_trans (dvd_pow_self _ (by norm_num)) h1'
    have h3 : (2 : ℤ) ^ k * (Z : ℤ) ≡ 1 * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] :=
      Int.ModEq.mul h2p hZp
    rw [one_mul] at h3
    exact (pre_unit h).1 ht ((Int.ModEq.dvd_iff h3).1 h2)
  have key := dig_of_approx (b := 2 ^ k) (Q := pp k ^ 3) (N := root k ^ 3) (i := y) (Z := Z) hb hQ hnd
    (by rw [hQN]; omega) (by rw [hQN]; omega)
  rw [key]
  have hZ' : (Z : ℤ) % (pp k : ℤ) ^ 3
      = (2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t) % (pp k : ℤ) ^ 3 := hZ
  have hx : ((2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t) % (pp k : ℤ) ^ 3).toNat
      = Z % pp k ^ 3 := by
    rw [← hZ']
    have e : (Z : ℤ) % (pp k : ℤ) ^ 3 = ((Z % pp k ^ 3 : ℕ) : ℤ) := by push_cast; rfl
    rw [e, Int.toNat_natCast]
  rw [hx]

theorem sq_raw {k : ℕ} (h : Side k) {t r : ℕ} (ht : t < 2 * ss k) (hr : r ∈ rowsS k) :
    Niceness.dig (2 ^ k) (root k ^ 2) ((2 * ss k - t) * mm k - 1 - r)
      = 2 ^ k * ((2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t) % (pp k : ℤ) ^ 2).toNat
          / pp k ^ 2 := by
  obtain ⟨Z, R, hsplit, hR, hZ⟩ := sq_split h ht hr
  have hsucc := pp_succ k
  have h2k : 4096 ≤ 2 ^ k := by
    calc 4096 = 2 ^ 12 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) h.k12
  have hb : 2 ≤ 2 ^ k := by omega
  have hp1 : 1 ≤ pp k := by omega
  have hr12 : r + 8 < mm k := by
    unfold rowsS at hr
    rw [Finset.mem_filter] at hr
    exact hr.2.1
  obtain ⟨y, hy1, hy2⟩ : ∃ y, (2 * ss k - t) * mm k - r = y + 1 ∧ (2 * ss k - t) * mm k - 1 - r = y := by
    have h1 : mm k ≤ (2 * ss k - t) * mm k := Nat.le_mul_of_pos_left _ (by omega)
    exact ⟨(2 * ss k - t) * mm k - r - 1, by omega, by omega⟩
  rw [hy2]
  rw [hy1] at hsplit hR
  have hQ : 0 < pp k ^ 2 := by positivity
  have hQN : pp k ^ 2 * root k ^ 2 = Z * (2 ^ k) ^ (y + 1) + R := by
    rw [← mul_pow, hsplit, ← pow_mul]
  have hbpos : 0 < (2 ^ k) ^ y := by positivity
  have hRlt : R < (2 ^ k) ^ y := by
    have e : 2 ^ (k * (y + 1)) = (2 ^ k) ^ y * 2 ^ k := by rw [pow_mul, pow_succ]
    rw [e] at hR
    exact Nat.lt_of_mul_lt_mul_right hR
  have hsZ : ((pp k : ℤ) + 1) = (2 : ℤ) ^ k := by exact_mod_cast hsucc
  have h2p : (2 : ℤ) ^ k ≡ 1 [ZMOD (pp k : ℤ)] := by
    rw [← hsZ, Int.modEq_iff_dvd]
    exact ⟨-1, by ring⟩
  have hZp : (Z : ℤ) ≡ pre (Apoly k ^ 2) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] := by
    have h1 : (Z : ℤ) ≡ 2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] :=
      Int.ModEq.of_dvd ⟨(pp k : ℤ), by ring⟩ hZ
    have h2 : (2 : ℤ) ^ (k * r) ≡ 1 [ZMOD (pp k : ℤ)] := by
      rw [pow_mul]
      simpa using h2p.pow r
    calc (Z : ℤ) ≡ 2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] := h1
      _ ≡ 1 * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] := Int.ModEq.mul_right _ h2
      _ = pre (Apoly k ^ 2) (2 ^ (k * mm k)) t := one_mul _
  have hnd : ¬ pp k ^ 2 ∣ 2 ^ k * Z := by
    intro hd
    have h1 : ((pp k ^ 2 : ℕ) : ℤ) ∣ ((2 ^ k * Z : ℕ) : ℤ) := Int.natCast_dvd_natCast.2 hd
    have h1' : (pp k : ℤ) ^ 2 ∣ (2 : ℤ) ^ k * (Z : ℤ) := by exact_mod_cast h1
    have h2 : (pp k : ℤ) ∣ (2 : ℤ) ^ k * (Z : ℤ) := dvd_trans (dvd_pow_self _ (by norm_num)) h1'
    have h3 : (2 : ℤ) ^ k * (Z : ℤ) ≡ 1 * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] :=
      Int.ModEq.mul h2p hZp
    rw [one_mul] at h3
    exact (pre_unit h).2 ht ((Int.ModEq.dvd_iff h3).1 h2)
  have key := dig_of_approx (b := 2 ^ k) (Q := pp k ^ 2) (N := root k ^ 2) (i := y) (Z := Z) hb hQ hnd
    (by rw [hQN]; omega) (by rw [hQN]; omega)
  rw [key]
  have hZ' : (Z : ℤ) % (pp k : ℤ) ^ 2
      = (2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t) % (pp k : ℤ) ^ 2 := hZ
  have hx : ((2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t) % (pp k : ℤ) ^ 2).toNat
      = Z % pp k ^ 2 := by
    rw [← hZ']
    have e : (Z : ℤ) % (pp k : ℤ) ^ 2 = ((Z % pp k ^ 2 : ℕ) : ℤ) := by push_cast; rfl
    rw [e, Int.toNat_natCast]
  rw [hx]

/-! ## The five digit formulas (PROOF Lemmas 4.1, 4.3 in lifted form) -/

theorem dig_T0 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsC k) :
    Niceness.dig (2 ^ k) (root k ^ 3) (posC k 0 i r) = fT0 k (i, r) := by
  have hpos : posC k 0 i r = (3 * ss k - i) * mm k - 1 - r := by unfold posC; simp
  have ht : i < 3 * ss k := by omega
  rw [hpos, cube_raw h ht hr]
  have hsucc := pp_succ k
  have h2k : 4096 ≤ 2 ^ k := by
    calc 4096 = 2 ^ 12 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) h.k12
  have hp2 : 2 ≤ pp k := by omega
  have hrm : r < mm k := mem_rowsC_lt hr
  have hpZ : (0 : ℤ) < (pp k : ℤ) := by exact_mod_cast (by omega : 0 < pp k)
  have hp3pos : (0 : ℤ) < (pp k : ℤ) ^ 3 := by positivity
  set X : ℤ := (2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) i) % (pp k : ℤ) ^ 3 with hX
  have hxnn : 0 ≤ X := Int.emod_nonneg _ (ne_of_gt hp3pos)
  have hxlt : X < (pp k : ℤ) ^ 3 := Int.emod_lt_of_pos _ hp3pos
  have hxcast : ((X.toNat : ℕ) : ℤ) = X := Int.toNat_of_nonneg hxnn
  have hxb : X.toNat < pp k ^ 3 := by
    have : ((X.toNat : ℕ) : ℤ) < ((pp k ^ 3 : ℕ) : ℤ) := by rw [hxcast]; push_cast; exact hxlt
    exact_mod_cast this
  have hl : lT0 k r < pp k ^ 2 := by
    unfold lT0
    have hvm := h.vm
    have h1 : v0 k + r + 1 ≤ pp k := by omega
    nlinarith [Nat.mul_le_mul_left (pp k) h1]
  have hsZ : ((pp k : ℤ) + 1) = (2 : ℤ) ^ k := by exact_mod_cast hsucc
  have hpow : ((2 : ℤ) ^ (k * r)) ≡ 1 + (r : ℤ) * pp k + ((r.choose 2 : ℕ) : ℤ) * (pp k : ℤ) ^ 2
      [ZMOD (pp k : ℤ) ^ 3] := by
    have h0 := pow_b_mod_cube (pp k) r
    have h1 := (Int.natCast_modEq_iff.2 h0)
    push_cast at h1
    rw [pow_mul, ← hsZ]
    exact h1
  have hW : pre (Apoly k ^ 3) (2 ^ (k * mm k)) i
      ≡ 1 + (pp k : ℤ) * (v0 k : ℤ) + (pp k : ℤ) ^ 2 * ((aa k : ℤ) - 2 * (i : ℤ)) [ZMOD (pp k : ℤ) ^ 3] :=
    cube_prefix0 (rel_of_side h) h.s2 hi
  have hcong : ((X.toNat : ℕ) : ℤ) ≡ (lT0 k r : ℤ) + (pp k : ℤ) ^ 2 * yT0 k i r [ZMOD (pp k : ℤ) ^ 3] := by
    rw [hxcast]
    calc X ≡ 2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) i [ZMOD (pp k : ℤ) ^ 3] :=
          Int.mod_modEq _ _
      _ ≡ (1 + (r : ℤ) * pp k + ((r.choose 2 : ℕ) : ℤ) * (pp k : ℤ) ^ 2)
            * (1 + (pp k : ℤ) * (v0 k : ℤ) + (pp k : ℤ) ^ 2 * ((aa k : ℤ) - 2 * (i : ℤ)))
            [ZMOD (pp k : ℤ) ^ 3] := Int.ModEq.mul hpow hW
      _ ≡ (lT0 k r : ℤ) + (pp k : ℤ) ^ 2 * yT0 k i r [ZMOD (pp k : ℤ) ^ 3] := by
          rw [Int.modEq_iff_dvd]
          refine ⟨-((r : ℤ) * ((aa k : ℤ) - 2 * (i : ℤ)) + ((r.choose 2 : ℕ) : ℤ) * (v0 k : ℤ)
            + ((r.choose 2 : ℕ) : ℤ) * (pp k : ℤ) * ((aa k : ℤ) - 2 * (i : ℤ))), ?_⟩
          unfold lT0 yT0
          push_cast
          ring
  have hfl := cube_floor hp2 hxb hl hcong
  rw [hsucc] at hfl
  exact hfl

theorem dig_T1 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsC k) :
    Niceness.dig (2 ^ k) (root k ^ 3) (posC k 1 i r) = fT1 k (i, r) := by
  have hpos : posC k 1 i r = (3 * ss k - (ss k + i)) * mm k - 1 - r := by unfold posC; simp
  have ht : ss k + i < 3 * ss k := by omega
  rw [hpos, cube_raw h ht hr]
  have hsucc := pp_succ k
  have h2k : 4096 ≤ 2 ^ k := by
    calc 4096 = 2 ^ 12 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) h.k12
  have hp2 : 2 ≤ pp k := by omega
  have hrm : r < mm k := mem_rowsC_lt hr
  have hpZ : (0 : ℤ) < (pp k : ℤ) := by exact_mod_cast (by omega : 0 < pp k)
  have hp3pos : (0 : ℤ) < (pp k : ℤ) ^ 3 := by positivity
  set X : ℤ := (2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) (ss k + i)) % (pp k : ℤ) ^ 3 with hX
  have hxnn : 0 ≤ X := Int.emod_nonneg _ (ne_of_gt hp3pos)
  have hxlt : X < (pp k : ℤ) ^ 3 := Int.emod_lt_of_pos _ hp3pos
  have hxcast : ((X.toNat : ℕ) : ℤ) = X := Int.toNat_of_nonneg hxnn
  have hxb : X.toNat < pp k ^ 3 := by
    have : ((X.toNat : ℕ) : ℤ) < ((pp k ^ 3 : ℕ) : ℤ) := by rw [hxcast]; push_cast; exact hxlt
    exact_mod_cast this
  have hvm := h.vm
  have h1 : v0 k + v2 k + 2 * r + 2 ≤ pp k := by omega
  have hle : pp k * (v0 k + v2 k + 2 * r) + 2 ≤ pp k ^ 2 := by
    nlinarith [Nat.mul_le_mul_left (pp k) h1]
  have hsum : lT1 k r + (2 + pp k * (v0 k + v2 k + 2 * r)) = pp k ^ 2 := by unfold lT1; omega
  have hl : lT1 k r < pp k ^ 2 := by omega
  have hlZ : (lT1 k r : ℤ) = (pp k : ℤ) ^ 2 - 2 - (pp k : ℤ) * ((v0 k : ℤ) + v2 k + 2 * r) := by
    have := congrArg (Nat.cast : ℕ → ℤ) hsum
    push_cast at this
    linarith
  have hsZ : ((pp k : ℤ) + 1) = (2 : ℤ) ^ k := by exact_mod_cast hsucc
  have hpow : ((2 : ℤ) ^ (k * r)) ≡ 1 + (r : ℤ) * pp k + ((r.choose 2 : ℕ) : ℤ) * (pp k : ℤ) ^ 2
      [ZMOD (pp k : ℤ) ^ 3] := by
    have h0 := pow_b_mod_cube (pp k) r
    have h1 := (Int.natCast_modEq_iff.2 h0)
    push_cast at h1
    rw [pow_mul, ← hsZ]
    exact h1
  have hW := cube_prefix1 (rel_of_side h) h.s2 hi
  rw [← (dd_facts h).1] at hW
  have hW' : pre (Apoly k ^ 3) (2 ^ (k * mm k)) (ss k + i)
      ≡ -2 - (pp k : ℤ) * ((v0 k : ℤ) + v2 k) + (pp k : ℤ) ^ 2 * (dd k + 1 + (i : ℤ))
        [ZMOD (pp k : ℤ) ^ 3] := hW
  have hcong : ((X.toNat : ℕ) : ℤ) ≡ (lT1 k r : ℤ) + (pp k : ℤ) ^ 2 * yT1 k i r [ZMOD (pp k : ℤ) ^ 3] := by
    rw [hxcast]
    calc X ≡ 2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) (ss k + i) [ZMOD (pp k : ℤ) ^ 3] :=
          Int.mod_modEq _ _
      _ ≡ (1 + (r : ℤ) * pp k + ((r.choose 2 : ℕ) : ℤ) * (pp k : ℤ) ^ 2)
            * (-2 - (pp k : ℤ) * ((v0 k : ℤ) + v2 k) + (pp k : ℤ) ^ 2 * (dd k + 1 + (i : ℤ)))
            [ZMOD (pp k : ℤ) ^ 3] := Int.ModEq.mul hpow hW'
      _ ≡ (lT1 k r : ℤ) + (pp k : ℤ) ^ 2 * yT1 k i r [ZMOD (pp k : ℤ) ^ 3] := by
          rw [Int.modEq_iff_dvd]
          refine ⟨-((r : ℤ) * (dd k + 1 + (i : ℤ)) - ((r.choose 2 : ℕ) : ℤ) * ((v0 k : ℤ) + v2 k)
            + ((r.choose 2 : ℕ) : ℤ) * (pp k : ℤ) * (dd k + 1 + (i : ℤ))), ?_⟩
          rw [hlZ]
          unfold yT1
          push_cast
          ring
  have hfl := cube_floor hp2 hxb hl hcong
  rw [hsucc] at hfl
  exact hfl

theorem dig_T2 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsC k) :
    Niceness.dig (2 ^ k) (root k ^ 3) (posC k 2 i r) = fT2 k (i, r) := by
  have hpos : posC k 2 i r = (3 * ss k - (2 * ss k + i)) * mm k - 1 - r := by unfold posC; simp
  have ht : 2 * ss k + i < 3 * ss k := by omega
  rw [hpos, cube_raw h ht hr]
  have hsucc := pp_succ k
  have h2k : 4096 ≤ 2 ^ k := by
    calc 4096 = 2 ^ 12 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) h.k12
  have hp2 : 2 ≤ pp k := by omega
  have hrm : r < mm k := mem_rowsC_lt hr
  have hpZ : (0 : ℤ) < (pp k : ℤ) := by exact_mod_cast (by omega : 0 < pp k)
  have hp3pos : (0 : ℤ) < (pp k : ℤ) ^ 3 := by positivity
  set X : ℤ := (2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) (2 * ss k + i)) % (pp k : ℤ) ^ 3 with hX
  have hxnn : 0 ≤ X := Int.emod_nonneg _ (ne_of_gt hp3pos)
  have hxlt : X < (pp k : ℤ) ^ 3 := Int.emod_lt_of_pos _ hp3pos
  have hxcast : ((X.toNat : ℕ) : ℤ) = X := Int.toNat_of_nonneg hxnn
  have hxb : X.toNat < pp k ^ 3 := by
    have : ((X.toNat : ℕ) : ℤ) < ((pp k ^ 3 : ℕ) : ℤ) := by rw [hxcast]; push_cast; exact hxlt
    exact_mod_cast this
  have hl : lT2 k r < pp k ^ 2 := by
    unfold lT2
    have hvm := h.vm
    have h1 : v2 k + r + 1 ≤ pp k := by omega
    nlinarith [Nat.mul_le_mul_left (pp k) h1]
  have hsZ : ((pp k : ℤ) + 1) = (2 : ℤ) ^ k := by exact_mod_cast hsucc
  have hpow : ((2 : ℤ) ^ (k * r)) ≡ 1 + (r : ℤ) * pp k + ((r.choose 2 : ℕ) : ℤ) * (pp k : ℤ) ^ 2
      [ZMOD (pp k : ℤ) ^ 3] := by
    have h0 := pow_b_mod_cube (pp k) r
    have h1 := (Int.natCast_modEq_iff.2 h0)
    push_cast at h1
    rw [pow_mul, ← hsZ]
    exact h1
  have hW : pre (Apoly k ^ 3) (2 ^ (k * mm k)) (2 * ss k + i)
      ≡ 1 + (pp k : ℤ) * (v2 k : ℤ) + (pp k : ℤ) ^ 2 * ((cc k : ℤ) + (i : ℤ)) [ZMOD (pp k : ℤ) ^ 3] :=
    cube_prefix2 (rel_of_side h) h.s2 hi
  have hcong : ((X.toNat : ℕ) : ℤ) ≡ (lT2 k r : ℤ) + (pp k : ℤ) ^ 2 * yT2 k i r [ZMOD (pp k : ℤ) ^ 3] := by
    rw [hxcast]
    calc X ≡ 2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) (2 * ss k + i) [ZMOD (pp k : ℤ) ^ 3] :=
          Int.mod_modEq _ _
      _ ≡ (1 + (r : ℤ) * pp k + ((r.choose 2 : ℕ) : ℤ) * (pp k : ℤ) ^ 2)
            * (1 + (pp k : ℤ) * (v2 k : ℤ) + (pp k : ℤ) ^ 2 * ((cc k : ℤ) + (i : ℤ)))
            [ZMOD (pp k : ℤ) ^ 3] := Int.ModEq.mul hpow hW
      _ ≡ (lT2 k r : ℤ) + (pp k : ℤ) ^ 2 * yT2 k i r [ZMOD (pp k : ℤ) ^ 3] := by
          rw [Int.modEq_iff_dvd]
          refine ⟨-((r : ℤ) * ((cc k : ℤ) + (i : ℤ)) + ((r.choose 2 : ℕ) : ℤ) * (v2 k : ℤ)
            + ((r.choose 2 : ℕ) : ℤ) * (pp k : ℤ) * ((cc k : ℤ) + (i : ℤ))), ?_⟩
          unfold lT2 yT2
          push_cast
          ring
  have hfl := cube_floor hp2 hxb hl hcong
  rw [hsucc] at hfl
  exact hfl

theorem dig_S0 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsS k) :
    Niceness.dig (2 ^ k) (root k ^ 2) (posS k 0 i r) = fS0 k (i, r) := by
  have hpos : posS k 0 i r = (2 * ss k - i) * mm k - 1 - r := by unfold posS; simp
  have ht : i < 2 * ss k := by omega
  rw [hpos, sq_raw h ht hr]
  have hsucc := pp_succ k
  have h2k : 4096 ≤ 2 ^ k := by
    calc 4096 = 2 ^ 12 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) h.k12
  have hp2 : 2 ≤ pp k := by omega
  have hpZ : (0 : ℤ) < (pp k : ℤ) := by exact_mod_cast (by omega : 0 < pp k)
  have hp2pos : (0 : ℤ) < (pp k : ℤ) ^ 2 := by positivity
  set X : ℤ := (2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) i) % (pp k : ℤ) ^ 2 with hX
  have hxnn : 0 ≤ X := Int.emod_nonneg _ (ne_of_gt hp2pos)
  have hxlt : X < (pp k : ℤ) ^ 2 := Int.emod_lt_of_pos _ hp2pos
  have hxcast : ((X.toNat : ℕ) : ℤ) = X := Int.toNat_of_nonneg hxnn
  have hxb : X.toNat < pp k ^ 2 := by
    have : ((X.toNat : ℕ) : ℤ) < ((pp k ^ 2 : ℕ) : ℤ) := by rw [hxcast]; push_cast; exact hxlt
    exact_mod_cast this
  have hl : 1 < pp k := by omega
  have hsZ : ((pp k : ℤ) + 1) = (2 : ℤ) ^ k := by exact_mod_cast hsucc
  have hpow : ((2 : ℤ) ^ (k * r)) ≡ 1 + (r : ℤ) * pp k [ZMOD (pp k : ℤ) ^ 2] := by
    have h0 := pow_b_mod_sq (pp k) r
    have h1 := (Int.natCast_modEq_iff.2 h0)
    push_cast at h1
    rw [pow_mul, ← hsZ]
    exact h1
  have hB : (pp k : ℤ) ^ 2 ∣ (2 : ℤ) ^ (k * mm k) - (1 + (mm k : ℤ) * (pp k : ℤ)) := by
    obtain ⟨w, hw⟩ := (rel_of_side h).Bm
    exact ⟨(pp k : ℤ) * w + (bet k : ℤ), by linear_combination hw⟩
  have hW : pre (Apoly k ^ 2) (2 ^ (k * mm k)) i
      ≡ 1 + (pp k : ℤ) * (2 * (hh k : ℤ) + (i : ℤ) * ((mm k : ℤ) + 2 * (DD k : ℤ))) [ZMOD (pp k : ℤ) ^ 2] :=
    (sq_prefix (hh k : ℤ) (zz k : ℤ) (DD k : ℤ) (fun ι => (TT k ι : ℤ)) hB (by have := h.s2; omega) hi).1
  have hcong : ((X.toNat : ℕ) : ℤ) ≡ ((1 : ℕ) : ℤ) + (pp k : ℤ) * yS0 k i r [ZMOD (pp k : ℤ) ^ 2] := by
    rw [hxcast]
    calc X ≡ 2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) i [ZMOD (pp k : ℤ) ^ 2] :=
          Int.mod_modEq _ _
      _ ≡ (1 + (r : ℤ) * pp k)
            * (1 + (pp k : ℤ) * (2 * (hh k : ℤ) + (i : ℤ) * ((mm k : ℤ) + 2 * (DD k : ℤ))))
            [ZMOD (pp k : ℤ) ^ 2] := Int.ModEq.mul hpow hW
      _ ≡ ((1 : ℕ) : ℤ) + (pp k : ℤ) * yS0 k i r [ZMOD (pp k : ℤ) ^ 2] := by
          rw [Int.modEq_iff_dvd]
          refine ⟨-((r : ℤ) * (2 * (hh k : ℤ) + (i : ℤ) * ((mm k : ℤ) + 2 * (DD k : ℤ)))), ?_⟩
          unfold yS0 st
          push_cast
          ring
  have hfl := sq_floor hp2 hxb hl hcong
  rw [hsucc] at hfl
  exact hfl

theorem dig_S1 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsS k) :
    Niceness.dig (2 ^ k) (root k ^ 2) (posS k 1 i r) = fS1 k (i, r) := by
  have hpos : posS k 1 i r = (2 * ss k - (ss k + i)) * mm k - 1 - r := by unfold posS; simp
  have ht : ss k + i < 2 * ss k := by omega
  rw [hpos, sq_raw h ht hr]
  have hsucc := pp_succ k
  have h2k : 4096 ≤ 2 ^ k := by
    calc 4096 = 2 ^ 12 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) h.k12
  have hp2 : 2 ≤ pp k := by omega
  have hrm : r < mm k := by
    unfold rowsS at hr
    rw [Finset.mem_filter, Finset.mem_range] at hr
    exact hr.1
  have hpZ : (0 : ℤ) < (pp k : ℤ) := by exact_mod_cast (by omega : 0 < pp k)
  have hp2pos : (0 : ℤ) < (pp k : ℤ) ^ 2 := by positivity
  set X : ℤ := (2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) (ss k + i)) % (pp k : ℤ) ^ 2 with hX
  have hxnn : 0 ≤ X := Int.emod_nonneg _ (ne_of_gt hp2pos)
  have hxlt : X < (pp k : ℤ) ^ 2 := Int.emod_lt_of_pos _ hp2pos
  have hxcast : ((X.toNat : ℕ) : ℤ) = X := Int.toNat_of_nonneg hxnn
  have hxb : X.toNat < pp k ^ 2 := by
    have : ((X.toNat : ℕ) : ℤ) < ((pp k ^ 2 : ℕ) : ℤ) := by rw [hxcast]; push_cast; exact hxlt
    exact_mod_cast this
  have hl : pp k - 1 < pp k := by omega
  have hsZ : ((pp k : ℤ) + 1) = (2 : ℤ) ^ k := by exact_mod_cast hsucc
  have hpow : ((2 : ℤ) ^ (k * r)) ≡ 1 + (r : ℤ) * pp k [ZMOD (pp k : ℤ) ^ 2] := by
    have h0 := pow_b_mod_sq (pp k) r
    have h1 := (Int.natCast_modEq_iff.2 h0)
    push_cast at h1
    rw [pow_mul, ← hsZ]
    exact h1
  have hB : (pp k : ℤ) ^ 2 ∣ (2 : ℤ) ^ (k * mm k) - (1 + (mm k : ℤ) * (pp k : ℤ)) := by
    obtain ⟨w, hw⟩ := (rel_of_side h).Bm
    exact ⟨(pp k : ℤ) * w + (bet k : ℤ), by linear_combination hw⟩
  have hW : pre (Apoly k ^ 2) (2 ^ (k * mm k)) (ss k + i)
      ≡ -1 + (pp k : ℤ) * (2 * (zz k : ℤ) + ((ss k : ℤ) - 1) * ((mm k : ℤ) + 2 * (DD k : ℤ)) + (mm k : ℤ)
          - (i : ℤ) * ((mm k : ℤ) + 2 * (DD k : ℤ))) [ZMOD (pp k : ℤ) ^ 2] :=
    (sq_prefix (hh k : ℤ) (zz k : ℤ) (DD k : ℤ) (fun ι => (TT k ι : ℤ)) hB (by have := h.s2; omega) hi).2
  have hs1 : 1 ≤ ss k := by have := h.s2; omega
  have hy10 : (y10 k : ℤ) = 2 * (zz k : ℤ) + ((ss k : ℤ) - 1) * ((mm k : ℤ) + 2 * (DD k : ℤ)) + (mm k : ℤ) - 1 := by
    unfold y10 st
    have hge : 1 ≤ 2 * zz k + (ss k - 1) * (mm k + 2 * DD k) + mm k := by omega
    rw [Nat.cast_sub hge]
    push_cast [Nat.cast_sub hs1]
    ring
  have hcong : ((X.toNat : ℕ) : ℤ) ≡ ((pp k - 1 : ℕ) : ℤ) + (pp k : ℤ) * yS1 k i r [ZMOD (pp k : ℤ) ^ 2] := by
    rw [hxcast]
    calc X ≡ 2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) (ss k + i) [ZMOD (pp k : ℤ) ^ 2] :=
          Int.mod_modEq _ _
      _ ≡ (1 + (r : ℤ) * pp k)
            * (-1 + (pp k : ℤ) * (2 * (zz k : ℤ) + ((ss k : ℤ) - 1) * ((mm k : ℤ) + 2 * (DD k : ℤ)) + (mm k : ℤ)
                - (i : ℤ) * ((mm k : ℤ) + 2 * (DD k : ℤ)))) [ZMOD (pp k : ℤ) ^ 2] := Int.ModEq.mul hpow hW
      _ ≡ ((pp k - 1 : ℕ) : ℤ) + (pp k : ℤ) * yS1 k i r [ZMOD (pp k : ℤ) ^ 2] := by
          rw [Int.modEq_iff_dvd]
          refine ⟨-((r : ℤ) * (2 * (zz k : ℤ) + ((ss k : ℤ) - 1) * ((mm k : ℤ) + 2 * (DD k : ℤ)) + (mm k : ℤ)
            - (i : ℤ) * ((mm k : ℤ) + 2 * (DD k : ℤ)))), ?_⟩
          unfold yS1
          rw [hy10, Nat.cast_sub (by omega : 1 ≤ pp k)]
          unfold st
          push_cast
          ring
  have hfl := sq_floor hp2 hxb hl hcong
  rw [hsucc] at hfl
  exact hfl

end F6A
