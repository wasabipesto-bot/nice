import F12S.Next.C0
import R8SFinal
import R12F1Rows
import R12F2NoEnd

/-!
# Round 12, leg L29 (F5 `two_run_data`), builder 4

Design Part 3.3, R-8: `c12_0_holds` gives `u + v = L`, `K(a) ≥ u`, `J(c) ≥ v`. A digit with an end of length `E`
is `3y`, `y` odd (F1 `end_rows`, F2 `no_end_12`); then `gN = 9`, the period is `m/9`, and `Window.period` bounds
the end by `m/9 + 4`. So `u, v ≤ m/9 + 4` in every case, hence `u = L − v ≥ m/5 − m/9 − 4 ≥ E`, and likewise `v`.
The endpoints `a = m`, `c = 0`, `c = m` are excluded by `not_KGe_top`, `not_JGe_zero`, `not_JGe_top`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-- a digit with an end of length `E` is `3y` with `y` odd (F1, F2) -/
theorem f5_row3 {i x : ℕ} (hi58 : 58 ≤ i) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ y, x = 3 * y ∧ Odd y := by
  obtain ⟨d, y, hrow⟩ := end_rows hi58 hx1 hxm hend
  have hrow' := hrow
  obtain ⟨hy, h1 | h8 | h9⟩ := hrow'
  · exact (no_end_12 hi58 hrow (Or.inl h1.1) hx1 hxm hend).elim
  · exact (no_end_12 hi58 hrow (Or.inr h8.1) hx1 hxm hend).elim
  · exact ⟨y, h9.2, hy⟩

/-- the period of `3y` (`y` odd) is `m/9`: an end window of `3y` has length at most `m/9 + 4` -/
theorem f5_period {i y l : ℕ} {ε A lo hi : ℤ} (hy : Odd y) (w : Window (9 * 2 ^ i) (3 * y) l ε A lo hi) :
    l ≤ 9 * 2 ^ i / 9 + 4 := by
  have hg : gN (9 * 2 ^ i) (3 * y) = 9 := by
    unfold gN
    rw [show (3 * y) ^ 2 = 9 * y ^ 2 by ring, Nat.gcd_mul_left]
    have : Nat.Coprime (2 ^ i) (y ^ 2) := by
      apply Nat.Coprime.pow
      exact Nat.coprime_two_left.mpr hy
    rw [this]
  have hp := w.period (by positivity)
  unfold M at hp
  rw [hg] at hp
  omega

/-- F5 `two_run_data` (ND §1, the lengths): a nice two-run word of base `9·2^i + 1` has both digits in the third
row and both lengths at least `E`; from `Next.c12_0_holds`, the endpoint lemmas of `R8SFinal`, F1, F2,
`Window.period` (an end in the third row is at most `m/9 + 4`) and `.0888m + m/9 + 4 < m/5` -/
theorem two_run_data {i n u v a c : ℕ} (hi58 : 58 ≤ i) (hu : 1 ≤ u) (hv : 1 ≤ v) (hac : a ≠ c) (ha0 : a ≠ 0)
    (hab : a < 9 * 2 ^ i + 1) (hcb : c < 9 * 2 ^ i + 1)
    (hd : Nat.digits (9 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a)
    (hN : Niceness.Nice (9 * 2 ^ i + 1) n) :
    ∃ A C : ℕ, a = 3 * A ∧ c = 3 * C ∧ Odd A ∧ Odd C ∧ 3 * A < 9 * 2 ^ i ∧ 3 * C < 9 * 2 ^ i ∧
      E39 (9 * 2 ^ i) ≤ u ∧ E39 (9 * 2 ^ i) ≤ v ∧
      KGe (9 * 2 ^ i + 1) (3 * A) (E39 (9 * 2 ^ i)) ∧ JGe (9 * 2 ^ i + 1) (3 * C) (E39 (9 * 2 ^ i)) := by
  set m := 9 * 2 ^ i with hm
  have hbig : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi58
  have hm2 : 2 ≤ m := by omega
  have hEd : E39 m = (111 * m + 1250 - 1) / 1250 := rfl
  have hLw : F12S.Lw (m + 1) = (m + 1 + 5 - 1) / 5 := rfl
  obtain ⟨hL, hJ, hK⟩ := F12S.Next.c12_0_holds (m + 1) n u v a c (by omega) hu hv hac ha0 hab hcb hd hN
  rw [hLw] at hL
  /- `u ≤ m/9 + 4` -/
  have hu9 : u ≤ m / 9 + 4 := by
    by_cases hE : E39 m ≤ u
    · have hE8 : 8 ≤ u := by omega
      have ham : a ≠ m := by
        rintro rfl
        exact F12S.R8.S.not_KGe_top m u (by omega) hE8 hK
      obtain ⟨y, rfl, hy⟩ := f5_row3 hi58 (by omega) (by omega) (Or.inr (F12S.R8.S.KGe_mono hK hE))
      exact f5_period hy (Lumen.Address.high hm2 (by omega) (by omega) hE8 hK)
    · omega
  /- `v ≤ m/9 + 4` -/
  have hv9 : v ≤ m / 9 + 4 := by
    by_cases hE : E39 m ≤ v
    · have hc0 : c ≠ 0 := by
        rintro rfl
        exact F12S.R8.S.not_JGe_zero m v (by omega) (by omega) hJ
      have hcm : c ≠ m := by
        rintro rfl
        exact F12S.R8.S.not_JGe_top m v (by omega) (by omega) hJ
      obtain ⟨y, rfl, hy⟩ := f5_row3 hi58 (by omega) (by omega) (Or.inl (F12S.R8.S.JGe_mono hJ hE))
      exact f5_period hy (Lumen.Address.low hm2 (by omega) (by omega) hJ)
    · omega
  /- both lengths are at least `E` -/
  have hEu : E39 m ≤ u := by omega
  have hEv : E39 m ≤ v := by omega
  have hE8 : 8 ≤ u := by omega
  have ham : a ≠ m := by
    rintro rfl
    exact F12S.R8.S.not_KGe_top m u (by omega) hE8 hK
  have hc0 : c ≠ 0 := by
    rintro rfl
    exact F12S.R8.S.not_JGe_zero m v (by omega) (by omega) hJ
  have hcm : c ≠ m := by
    rintro rfl
    exact F12S.R8.S.not_JGe_top m v (by omega) (by omega) hJ
  obtain ⟨A, rfl, hA⟩ := f5_row3 hi58 (by omega) (by omega) (Or.inr (F12S.R8.S.KGe_mono hK hEu))
  obtain ⟨C, rfl, hC⟩ := f5_row3 hi58 (by omega) (by omega) (Or.inl (F12S.R8.S.JGe_mono hJ hEv))
  exact ⟨A, C, rfl, rfl, hA, hC, by omega, by omega, hEu, hEv, F12S.R8.S.KGe_mono hK hEu,
    F12S.R8.S.JGe_mono hJ hEv⟩

end F12S.R12
