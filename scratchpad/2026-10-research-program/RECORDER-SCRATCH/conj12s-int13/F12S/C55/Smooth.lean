import F12S.C55.Defs
import F12S.Next.Shapes59

/-!
# F12S.C55.Smooth: m₆ bookkeeping and Leaf 4 (DESIGN-C55.md §3)
-/

namespace F12S.C55
open F12S F12S.C70 F12S.Next Niceness

/-- `m6` is the 3-free part of the 2-free part -/
theorem m6_def (m : ℕ) : m6 m = ordCompl[3] (ordCompl[2] m) := rfl

theorem not_two_dvd_of_cop {H : ℕ} (hH : Nat.Coprime H 6) : ¬ 2 ∣ H := fun h =>
  absurd (Nat.dvd_gcd h (by norm_num : 2 ∣ 6)) (by rw [hH]; norm_num)

theorem not_three_dvd_of_cop {H : ℕ} (hH : Nat.Coprime H 6) : ¬ 3 ∣ H := fun h =>
  absurd (Nat.dvd_gcd h (by norm_num : 3 ∣ 6)) (by rw [hH]; norm_num)

/-- m₆(2^e·3^f·H) = H when gcd(H, 6) = 1 -/
theorem m6_eq (e f H : ℕ) (hH : Nat.Coprime H 6) : m6 (2 ^ e * 3 ^ f * H) = H := by
  have h2 : ¬ 2 ∣ 3 ^ f * H := by
    intro h
    rcases (Nat.Prime.dvd_mul Nat.prime_two).1 h with h | h
    · have := Nat.Prime.dvd_of_dvd_pow Nat.prime_two h
      omega
    · exact not_two_dvd_of_cop hH h
  rw [m6_def, mul_assoc, Nat.ordCompl_pow_mul_of_not_dvd e Nat.prime_two h2,
    Nat.ordCompl_pow_mul_of_not_dvd f Nat.prime_three (not_three_dvd_of_cop hH)]

/-- m = 2^a·3^b·m₆ -/
theorem m6_decomp (m : ℕ) :
    m = 2 ^ m.factorization 2 * 3 ^ (ordCompl[2] m).factorization 3 * m6 m := by
  have h1 := Nat.ordProj_mul_ordCompl_eq_self m 2
  have h2 := Nat.ordProj_mul_ordCompl_eq_self (ordCompl[2] m) 3
  rw [m6_def, mul_assoc, h2, h1]

theorem m6_dvd (m : ℕ) : m6 m ∣ m := (Nat.ordCompl_dvd _ 3).trans (Nat.ordCompl_dvd m 2)

theorem m6_ne_zero {m : ℕ} (hm : m ≠ 0) : m6 m ≠ 0 := by
  intro h
  have := m6_decomp m
  rw [h, mul_zero] at this
  exact hm this

theorem m6_not_two {m : ℕ} (hm : m ≠ 0) : ¬ 2 ∣ m6 m := fun h =>
  Nat.not_dvd_ordCompl Nat.prime_two hm (h.trans (Nat.ordCompl_dvd _ 3))

theorem m6_not_three {m : ℕ} (hm : m ≠ 0) : ¬ 3 ∣ m6 m := by
  have h2 : ordCompl[2] m ≠ 0 := by
    intro h0
    have := Nat.ordProj_mul_ordCompl_eq_self m 2
    rw [h0, mul_zero] at this
    exact hm this.symm
  exact Nat.not_dvd_ordCompl Nat.prime_three h2

theorem m6_one {m : ℕ} (hm : 0 < m) (h : m6 m = 1) : ∃ i j, m = 2 ^ i * 3 ^ j := by
  have hd := m6_decomp m
  rw [h, mul_one] at hd
  exact ⟨_, _, hd⟩

theorem m6_ge7 {m : ℕ} (hm : 0 < m) (hA : Adm m) (h : m6 m ≠ 1) : 7 ≤ m6 m := by
  have h0 := m6_ne_zero (Nat.pos_iff_ne_zero.1 hm)
  have h2 := m6_not_two (Nat.pos_iff_ne_zero.1 hm)
  have h3 := m6_not_three (Nat.pos_iff_ne_zero.1 hm)
  have h5 : ¬ 5 ∣ m6 m := fun h5 => hA.1 (h5.trans (m6_dvd m))
  generalize m6 m = k at h0 h2 h3 h5 h ⊢
  by_contra hk
  interval_cases k <;> simp_all

/-- Leaf 4: m₆ = 1 closed by the rows (3^j, 4·3^j, 2^i, 3·2^i, 9·2^i, 2^i3^j; 2·3^j by `Adm`) -/
theorem smooth_rows (W : Rows) (I : In59) (N : In55) {m : ℕ} (hm : 9 * 10 ^ 12 ≤ m) (hA : Adm m)
    (h : m6 m = 1) : NoTwoRun (m + 1) := by
  obtain ⟨i, j, rfl⟩ := m6_one (by omega) h
  have h16 : 16000000 < 2 ^ i * 3 ^ j := by omega
  rcases Nat.lt_or_ge i 3 with hi | hi
  · interval_cases i
    · -- 3^j (C12.35)
      simp only [pow_zero, one_mul] at h16 ⊢
      exact shape_pow3 I h16
    · -- 2·3^j: not `Adm`
      exact (shape_2pow3 (k := j) (by simpa using hA)).elim
    · -- 4·3^j (C12.38)
      rw [show (2 : ℕ) ^ 2 = 4 by norm_num] at h16 ⊢
      exact shape_4pow3 I h16
  · rcases Nat.lt_or_ge j 3 with hj | hj
    · interval_cases j
      · -- 2^i (C12.37)
        simp only [pow_zero, mul_one] at h16 ⊢
        exact shape_pow2 W h16 ⟨i, rfl⟩
      · -- 3·2^i (C12.41)
        rw [pow_one, mul_comm] at h16 ⊢
        exact shape_3pow2 I h16 ⟨i, rfl⟩
      · -- 9·2^i (C12.40 at i ≤ 57, C12.39 at i ≥ 58)
        rw [show 2 ^ i * 3 ^ 2 = 9 * 2 ^ i by ring] at h16 ⊢
        have h20 : 20 < i := exp_gt (c := 9) (b := 2) (by norm_num) h16 (by norm_num)
        rcases Nat.lt_or_ge i 58 with h58 | h58
        · exact I.c12_40 i (by omega) (by omega)
        · exact N.c12_39 i h58
    · -- 2^i·3^j, i, j ≥ 3 (C12.46 below 10¹⁶, C12.45 from 10¹⁶)
      rcases Nat.lt_or_ge (2 ^ i * 3 ^ j) (10 ^ 16) with hb | hb
      · exact I.c12_46 i j hi hj h16 hb
      · exact N.c12_45 i j hi hj hb

end F12S.C55
