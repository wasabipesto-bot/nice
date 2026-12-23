import Integral
import Small
import F12S.Defs

/-!
# C70, part 1: the labels and the bridge from the concrete ends to them (DESIGN-DISCHARGE.md §1(b))
Split from `F12S/sketch/C70.lean` (header, §0, §1). Imports the unmodified contributed modules (`Lumen/`).
-/

namespace F12S.C70
open F12S

/-! ## 0. What the engines give (types printed by `#check`) -/
#check @Lumen.ThreeResiduals.placed
#check @Lumen.ThreeResiduals.translate8
#check @Lumen.ThreeResiduals.shortTranslate8
#check @Lumen.Wall.digit
#check @Lumen.HeavyNine.Z

/-- the cube label Z(k) of XII16 §1, all integers k -/
abbrev lab (m X k : ℤ) : ℤ := Lumen.Wall.digit m X k

/-- the two contributed spellings of the label agree -/
theorem Z_eq_lab (m X k : ℤ) : Lumen.HeavyNine.Z m X k = lab m X k := by
  have h : Lumen.HeavyNine.raw m X k = Lumen.Wall.raw m X k := by
    unfold Lumen.HeavyNine.raw Lumen.Wall.raw Lumen.Wall.phase; ring
  simp only [Lumen.HeavyNine.Z, lab, Lumen.Wall.digit, Lumen.Wall.scale, h]

/-- the window statement of 104 (L): two equal labels in every 49m/500 consecutive positions -/
def Window (m X : ℤ) : Prop :=
  ∀ a : ℤ, ∃ i j : ℤ, a ≤ i ∧ i < j ∧ 500 * (j - a) < 49 * m ∧ lab m X i = lab m X j

/-! ## 1. Stage 2: the bridge from the concrete ends to the labels -/

/-- the residue ρ(k) = X·(m²·C(k,2) + m·k + 1) mod m³ ≡ X·(1+m)^k (mod m³) -/
def rho (m X k : ℤ) : ℤ := (X * (m ^ 2 * (k * (k - 1) / 2) + m * k + 1)) % m ^ 3

/-- the polynomial P(k) = m²·C(k,2) + m·k + 1 inside `rho` (≡ (1+m)^k mod m³) -/
def poly (m k : ℤ) : ℤ := m ^ 2 * (k * (k - 1) / 2) + m * k + 1

theorem tri_succ (k : ℤ) : (k + 1) * (k + 1 - 1) / 2 = k * (k - 1) / 2 + k := by
  have e : (k + 1) * (k + 1 - 1) = k * (k - 1) + k * 2 := by ring
  rw [e, Int.add_mul_ediv_right _ _ (by norm_num : (2 : ℤ) ≠ 0)]

/-- P(k+1) = (m+1)·P(k) − m³·c, exactly -/
theorem poly_succ (m k : ℤ) : ∃ c : ℤ, poly m (k + 1) = (m + 1) * poly m k - m ^ 3 * c :=
  ⟨k * (k - 1) / 2, by unfold poly; rw [tri_succ]; ring⟩

theorem poly_pow (m : ℤ) (n : ℕ) : (m ^ 3 : ℤ) ∣ poly m n - (m + 1) ^ n := by
  induction n with
  | zero => simp [poly]
  | succ n ih =>
    obtain ⟨c, hc⟩ := poly_succ m n
    have e : poly m ((n + 1 : ℕ) : ℤ) - (m + 1) ^ (n + 1) =
        (m + 1) * (poly m n - (m + 1) ^ n) - m ^ 3 * c := by
      push_cast; rw [hc]; ring
    rw [e]; exact (dvd_mul_of_dvd_right ih _).sub (dvd_mul_right _ _)

theorem poly_neg (m : ℤ) (n : ℕ) : (m ^ 3 : ℤ) ∣ poly m (-(n : ℤ)) * (m + 1) ^ n - 1 := by
  induction n with
  | zero => simp [poly]
  | succ n ih =>
    obtain ⟨c, hc⟩ := poly_succ m (-((n : ℤ) + 1))
    rw [show -((n : ℤ) + 1) + 1 = -(n : ℤ) by ring] at hc
    have e : poly m (-((n + 1 : ℕ) : ℤ)) * (m + 1) ^ (n + 1) - 1 =
        (poly m (-(n : ℤ)) * (m + 1) ^ n - 1) + m ^ 3 * (c * (m + 1) ^ n) := by
      push_cast; rw [hc]; ring
    rw [e]; exact ih.add (dvd_mul_right _ _)

theorem rho_dvd (m X k : ℤ) : (m ^ 3 : ℤ) ∣ rho m X k - X * poly m k := by
  unfold rho poly
  rw [Int.emod_def]
  exact ⟨-((X * (m ^ 2 * (k * (k - 1) / 2) + m * k + 1)) / m ^ 3), by ring⟩

/-- ⌊b·N/M⌋ mod b = ⌊b·(N mod M)/M⌋ -/
theorem mul_div_mod (b N M : ℤ) (hb : 0 < b) (hM : 0 < M) : (b * N / M) % b = b * (N % M) / M := by
  have h0 := Int.emod_nonneg N hM.ne'
  have h1 := Int.emod_lt_of_pos N hM
  have e : b * N = b * (N % M) + (b * (N / M)) * M := by
    rw [Int.emod_def]; ring
  rw [e, Int.add_mul_ediv_right _ _ hM.ne', Int.add_mul_emod_self_left]
  apply Int.emod_eq_of_lt
  · exact Int.ediv_nonneg (mul_nonneg hb.le h0) hM.le
  · rw [Int.ediv_lt_iff_lt_mul hM]; nlinarith

theorem lab_eq_rho (m X k : ℤ) (hm : 0 < m) : lab m X k = (m + 1) * rho m X k / m ^ 3 := by
  obtain ⟨t, ht⟩ := Int.even_mul_pred_self k
  have hg : k * (k - 1) / 2 = t := by rw [ht]; omega
  have hraw : Lumen.Wall.raw m X k = 2 * ((m + 1) * (X * poly m k)) := by
    unfold Lumen.Wall.raw Lumen.Wall.phase poly
    rw [hg]; linear_combination (m + 1) * X * m ^ 2 * ht
  simp only [lab, Lumen.Wall.digit, Lumen.Wall.scale, hraw]
  rw [Int.mul_ediv_mul_of_pos _ _ (by norm_num : (0 : ℤ) < 2)]
  rw [mul_div_mod _ _ _ (by linarith) (by positivity)]
  rfl

theorem rho_pow (m X : ℤ) (n : ℕ) (hm : 0 < m) :
    (m ^ 3 : ℤ) ∣ rho m X n - (m + 1) ^ n * X := by
  have e : rho m X n - (m + 1) ^ n * X =
      (rho m X n - X * poly m n) + X * (poly m n - (m + 1) ^ n) := by ring
  rw [e]; exact (rho_dvd m X n).add (dvd_mul_of_dvd_right (poly_pow m n) _)

theorem rho_neg (m X : ℤ) (n : ℕ) (hm : 0 < m) :
    (m ^ 3 : ℤ) ∣ rho m X (-(n : ℤ)) * (m + 1) ^ n - X := by
  have e : rho m X (-(n : ℤ)) * (m + 1) ^ n - X =
      (rho m X (-(n : ℤ)) - X * poly m (-(n : ℤ))) * (m + 1) ^ n +
        X * (poly m (-(n : ℤ)) * (m + 1) ^ n - 1) := by ring
  rw [e]; exact (dvd_mul_of_dvd_left (rho_dvd m X _) _).add (dvd_mul_of_dvd_right (poly_neg m n) _)

theorem rho_pos (m x : ℕ) (k : ℤ) (h1 : 1 ≤ x) (hx : x < m) : 0 < rho m ((x : ℤ) ^ 3) k := by
  have hm : (0 : ℤ) < m := by exact_mod_cast (by omega : 0 < m)
  have hM : (0 : ℤ) < (m : ℤ) ^ 3 := by positivity
  have hnn : 0 ≤ rho m ((x : ℤ) ^ 3) k := by unfold rho; exact Int.emod_nonneg _ hM.ne'
  rcases hnn.lt_or_eq with h | h
  · exact h
  exfalso
  have hd : ((m : ℤ) ^ 3) ∣ (x : ℤ) ^ 3 * poly m k := by
    have := rho_dvd m ((x : ℤ) ^ 3) k
    rw [← h, zero_sub, dvd_neg] at this
    exact this
  have hcop : IsCoprime ((m : ℤ) ^ 3) (poly m k) := by
    have : IsCoprime (m : ℤ) (poly m k) := ⟨-((m : ℤ) * (k * (k - 1) / 2) + k), 1, by unfold poly; ring⟩
    exact this.pow_left
  have hdx := hcop.dvd_of_dvd_mul_right hd
  have hle := Int.le_of_dvd (by positivity) hdx
  have hlt : (x : ℤ) ^ 3 < (m : ℤ) ^ 3 := by
    have : (x : ℤ) < m := by exact_mod_cast hx
    gcongr
  linarith

/-- high end: digit j ≥ 1 after the point of (x/m)³ is Z(j − 1) (XII5 Lemma 1(c), second half) -/
theorem fracDig_eq_lab (m x j : ℕ) (hm : 2 ≤ m) (h1 : 1 ≤ x) (hx : x < m) (hj : 1 ≤ j) :
    (fracDig (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) j : ℤ) = lab m ((x : ℤ) ^ 3) ((j : ℤ) - 1) := by
  obtain ⟨n, rfl⟩ : ∃ n, j = n + 1 := ⟨j - 1, by omega⟩
  have hm0 : (0 : ℤ) < m := by exact_mod_cast (by omega : 0 < m)
  have hM : (0 : ℤ) < (m : ℤ) ^ 3 := by positivity
  have hj' : ((n + 1 : ℕ) : ℤ) - 1 = (n : ℤ) := by push_cast; ring
  rw [hj', lab_eq_rho _ _ _ hm0]
  have hr : rho m ((x : ℤ) ^ 3) n = (((m : ℤ) + 1) ^ n * (x : ℤ) ^ 3) % (m : ℤ) ^ 3 := by
    have h1 : (((m : ℤ) + 1) ^ n * (x : ℤ) ^ 3) % (m : ℤ) ^ 3 = rho m ((x : ℤ) ^ 3) n % (m : ℤ) ^ 3 :=
      Int.modEq_iff_dvd.mpr (rho_pow m ((x : ℤ) ^ 3) n hm0)
    rw [h1]; unfold rho; exact (Int.emod_emod _ _).symm
  rw [hr, ← mul_div_mod _ _ _ (by linarith) hM]
  simp only [fracDig, Nat.add_sub_cancel]
  push_cast
  rw [show ((m : ℤ) + 1) ^ (n + 1) * (x : ℤ) ^ 3 = ((m : ℤ) + 1) * (((m : ℤ) + 1) ^ n * (x : ℤ) ^ 3) by ring]

/-- the b-adic digit of a purely periodic −R/Q (the argument of [N]), integer form -/
theorem badic_digit (b Q R v z j ρ : ℕ) (hb : 2 ≤ b) (hQ : Nat.Coprime b Q)
    (hR : 0 < R) (hRQ : R < Q) (hz : z < b ^ v) (hdiv : (b : ℤ) ^ v ∣ (z : ℤ) * Q + R) (hj : j < v)
    (hρ : 0 < ρ) (hρQ : ρ < Q) (hρd : (Q : ℤ) ∣ (ρ : ℤ) * (b : ℤ) ^ (j + 1) - R) :
    Niceness.dig b z j = b * ρ / Q := by
  have hbpos : 0 < b := by omega
  have hP : 0 < b ^ j := pow_pos hbpos j
  have hd : b ^ (j + 1) ∣ z * Q + R := by
    have h' : ((b ^ v : ℕ) : ℤ) ∣ ((z * Q + R : ℕ) : ℤ) := by push_cast; exact hdiv
    exact (pow_dvd_pow b (by omega : j + 1 ≤ v)).trans (Int.natCast_dvd_natCast.mp h')
  -- w = z mod b^(j+1): w·Q + R = b^(j+1)·S
  have hzw : z = z % b ^ (j + 1) + b ^ (j + 1) * (z / b ^ (j + 1)) := (Nat.mod_add_div z _).symm
  have hd' : b ^ (j + 1) ∣ z % b ^ (j + 1) * Q + R := by
    have e : z * Q + R = (z % b ^ (j + 1) * Q + R) + b ^ (j + 1) * ((z / b ^ (j + 1)) * Q) := by
      conv_lhs => rw [hzw]
      ring
    rw [e] at hd
    exact (Nat.dvd_add_iff_left (dvd_mul_right _ _)).mpr hd
  obtain ⟨S, hS⟩ := hd'
  have hwlt : z % b ^ (j + 1) < b ^ (j + 1) := Nat.mod_lt _ (pow_pos hbpos _)
  have hSQ : S < Q := by
    by_contra hc
    rw [not_lt] at hc
    have h1 : b ^ (j + 1) * Q ≤ b ^ (j + 1) * S := Nat.mul_le_mul_left _ hc
    have h2 : (z % b ^ (j + 1) + 1) * Q ≤ b ^ (j + 1) * Q := Nat.mul_le_mul_right Q hwlt
    nlinarith
  have hS0 : 0 < S := by
    rcases Nat.eq_zero_or_pos S with h | h
    · subst h
      rw [mul_zero] at hS
      generalize z % b ^ (j + 1) * Q = t at hS
      omega
    · exact h
  -- S = ρ, by uniqueness mod Q
  have hSρ : S = ρ := by
    have h1 : (Q : ℤ) ∣ (S : ℤ) * (b : ℤ) ^ (j + 1) - R := by
      refine ⟨((z % b ^ (j + 1) : ℕ) : ℤ), ?_⟩
      have := congrArg (Nat.cast : ℕ → ℤ) hS
      push_cast at this ⊢
      linarith
    have h2 : (Q : ℤ) ∣ ((S : ℤ) - ρ) * (b : ℤ) ^ (j + 1) := by
      have := dvd_sub h1 hρd
      rw [show ((S : ℤ) - ρ) * (b : ℤ) ^ (j + 1) =
        ((S : ℤ) * (b : ℤ) ^ (j + 1) - R) - ((ρ : ℤ) * (b : ℤ) ^ (j + 1) - R) by ring]
      exact this
    have hc : IsCoprime (Q : ℤ) ((b ^ (j + 1) : ℕ) : ℤ) :=
      Nat.isCoprime_iff_coprime.mpr (Nat.Coprime.pow_right _ hQ.symm)
    push_cast at hc
    have h3 : (Q : ℤ) ∣ (S : ℤ) - ρ := hc.dvd_of_dvd_mul_right h2
    have h4 : (S : ℤ) - ρ = 0 :=
      Int.eq_zero_of_abs_lt_dvd h3 (by rw [abs_lt]; constructor <;> omega)
    omega
  subst hSρ
  -- w = z mod b^j + b^j·d, d the digit
  have hw2 : z % b ^ (j + 1) = z % b ^ j + b ^ j * (z / b ^ j % b) := by
    rw [Nat.mod_pow_succ]
  have hrlt : z % b ^ j < b ^ j := Nat.mod_lt _ hP
  rw [hw2] at hS
  have hpow : b ^ (j + 1) = b ^ j * b := pow_succ b j
  rw [hpow] at hS
  unfold Niceness.dig
  set d := z / b ^ j % b
  set r := z % b ^ j
  symm
  apply Nat.div_eq_of_lt_le
  · -- d·Q ≤ b·S
    apply Nat.le_of_mul_le_mul_left _ hP
    nlinarith
  · -- b·S < (d+1)·Q
    apply Nat.lt_of_mul_lt_mul_left (a := b ^ j)
    have h5 : (r + 1) * Q ≤ b ^ j * Q := Nat.mul_le_mul_right Q hrlt
    nlinarith

/-- low end: digit j of −x³/m³ is Z(−j − 1) (XII5 Lemma 1(c), first half) -/
theorem dig_low_eq_lab (m x v z j : ℕ) (hm : 2 ≤ m) (h1 : 1 ≤ x) (hx : x < m) (hz : z < (m + 1) ^ v)
    (hdiv : ((m + 1 : ℕ) : ℤ) ^ v ∣ (z : ℤ) * (((m + 1 : ℕ) : ℤ) - 1) ^ 3 + (x : ℤ) ^ 3) (hj : j < v) :
    (Niceness.dig (m + 1) z j : ℤ) = lab m ((x : ℤ) ^ 3) (-(j : ℤ) - 1) := by
  have hm0 : (0 : ℤ) < m := by exact_mod_cast (by omega : 0 < m)
  have hM : (0 : ℤ) < (m : ℤ) ^ 3 := by positivity
  have hρpos : 0 < rho m ((x : ℤ) ^ 3) (-(j : ℤ) - 1) := rho_pos m x _ h1 hx
  have hρlt : rho m ((x : ℤ) ^ 3) (-(j : ℤ) - 1) < (m : ℤ) ^ 3 := by
    unfold rho; exact Int.emod_lt_of_pos _ hM
  have hx3 : x ^ 3 < m ^ 3 := Nat.pow_lt_pow_left hx (by norm_num)
  have hx3' : 0 < x ^ 3 := by positivity
  have hcop : Nat.Coprime (m + 1) (m ^ 3) := by
    apply Nat.Coprime.pow_right
    simp
  have hdiv' : ((m + 1 : ℕ) : ℤ) ^ v ∣ (z : ℤ) * ((m ^ 3 : ℕ) : ℤ) + ((x ^ 3 : ℕ) : ℤ) := by
    push_cast at hdiv ⊢; simpa using hdiv
  have hρd : ((m ^ 3 : ℕ) : ℤ) ∣ ((rho m ((x : ℤ) ^ 3) (-(j : ℤ) - 1)).toNat : ℤ) *
      ((m + 1 : ℕ) : ℤ) ^ (j + 1) - ((x ^ 3 : ℕ) : ℤ) := by
    rw [Int.toNat_of_nonneg hρpos.le]
    have := rho_neg m ((x : ℤ) ^ 3) (j + 1) hm0
    rw [show -(((j + 1 : ℕ) : ℤ)) = -(j : ℤ) - 1 by push_cast; ring] at this
    push_cast
    exact this
  have key := badic_digit (m + 1) (m ^ 3) (x ^ 3) v z j (rho m ((x : ℤ) ^ 3) (-(j : ℤ) - 1)).toNat
    (by omega) hcop hx3' hx3 hz hdiv' hj (by omega) (by zify; rw [Int.toNat_of_nonneg hρpos.le]; exact hρlt) hρd
  rw [key, lab_eq_rho _ _ _ hm0]
  push_cast
  rw [Int.toNat_of_nonneg hρpos.le]

/-- J(x) ≥ v gives v consecutive distinct labels Z(−v), …, Z(−1) -/
theorem lowOK_inj (m x v : ℕ) (hm : 2 ≤ m) (h1 : 1 ≤ x) (hx : x < m) (h : LowOK (m + 1) x v) :
    ∀ i j : ℤ, -(v : ℤ) ≤ i → i < j → j ≤ -1 → lab m ((x : ℤ) ^ 3) i ≠ lab m ((x : ℤ) ^ 3) j := by
  obtain ⟨y, z, hy, hz, -, hzd, hnd⟩ := h
  have hnd2 := (List.nodup_append.mp hnd).2.1
  intro i j hi hij hj heq
  have ei : lab m ((x : ℤ) ^ 3) i = (Niceness.dig (m + 1) z (-i - 1).toNat : ℤ) := by
    rw [dig_low_eq_lab m x v z _ hm h1 hx hz hzd (by omega)]
    congr 1; omega
  have ej : lab m ((x : ℤ) ^ 3) j = (Niceness.dig (m + 1) z (-j - 1).toNat : ℤ) := by
    rw [dig_low_eq_lab m x v z _ hm h1 hx hz hzd (by omega)]
    congr 1; omega
  have hdd : Niceness.dig (m + 1) z (-i - 1).toNat = Niceness.dig (m + 1) z (-j - 1).toNat := by
    exact_mod_cast ei.symm.trans (heq.trans ej)
  have := List.inj_on_of_nodup_map hnd2 (List.mem_range.mpr (by omega)) (List.mem_range.mpr (by omega)) hdd
  omega

/-- K(x) ≥ u gives distinct labels on z₃ … u − 5 (at least u − 6 consecutive positions, z₃ ≤ 2) -/
theorem highOK_inj (m x u : ℕ) (hm : 2 ≤ m) (h1 : 1 ≤ x) (hx : x < m) (h : HighOK (m + 1) x u) :
    ∀ i j : ℤ, (lead0 (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) : ℤ) ≤ i → i < j → j ≤ (u : ℤ) - 5 →
      lab m ((x : ℤ) ^ 3) i ≠ lab m ((x : ℤ) ^ 3) j := by
  have hnd := (List.nodup_append.mp h).2.1
  intro i j hi hij hj heq
  have hz0 : (0 : ℤ) ≤ (lead0 (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) : ℤ) := by positivity
  have ei : lab m ((x : ℤ) ^ 3) i = (fracDig (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) (i + 1).toNat : ℤ) := by
    rw [fracDig_eq_lab m x _ hm h1 hx (by omega)]
    congr 1; omega
  have ej : lab m ((x : ℤ) ^ 3) j = (fracDig (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) (j + 1).toNat : ℤ) := by
    rw [fracDig_eq_lab m x _ hm h1 hx (by omega)]
    congr 1; omega
  have hdd : fracDig (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) (i + 1).toNat =
      fracDig (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) (j + 1).toNat := by
    exact_mod_cast ei.symm.trans (heq.trans ej)
  have := List.inj_on_of_nodup_map hnd (List.Ico.mem.mpr ⟨by omega, by omega⟩)
    (List.Ico.mem.mpr ⟨by omega, by omega⟩) hdd
  omega

/-- XII16 §1 (E) at the bar: a window property forbids a long end -/
theorem not_long_of_window (m x : ℕ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (hw : Window m ((x : ℤ) ^ 3)) : ¬ Long (m + 1) x := by
  have hm2 : 2 ≤ m := by omega
  rintro (⟨v, hv, -, hlow⟩ | hK)
  · obtain ⟨i, j, hi, hij, hwd, heq⟩ := hw (-(v : ℤ))
    simp only [Nat.add_sub_cancel, bar, cdiv] at hv
    exact lowOK_inj m x v hm2 h1 hx hlow i j hi hij (by omega) heq
  · rcases hK with hK | ⟨u, hu, -, hhigh⟩
    · simp only [Nat.add_sub_cancel, bar, cdiv] at hK; omega
    · have hz3 : lead0 (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) ≤ 2 := by unfold lead0; split_ifs <;> omega
      obtain ⟨i, j, hi, hij, hwd, heq⟩ := hw (lead0 (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) : ℤ)
      simp only [Nat.add_sub_cancel, bar, cdiv] at hu
      exact highOK_inj m x u hm2 h1 hx hhigh i j hi hij (by omega) heq

end F12S.C70
