import R12F1Rows
import R13Defs

/-!
# Round 13, leg N1: `end_rows13`, `end_tested13` (NB §1 for ends)

Round 12's `end_rows` and `end_tested` (module `R12F1Rows`) under `21 ≤ i` in the place of `58 ≤ i`: the proofs
use the exponent only through `m ≥ 9·2^21` (so that `16·(E − 4) > m` and `E ≥ 8`) and `16 ∣ m`, `36 ∣ m`. The
new field `gx` of `Tst` (`gcd(m, x²) = g`) is `n1_gx`. Helpers carry the prefix `n1_`. Part of `F12S/conj12s/`,
a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R13

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12

lemma n1_mbig {i : ℕ} (hi21 : 21 ≤ i) : 18874368 ≤ 9 * 2 ^ i := by
  have h2i : 2 ^ 21 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi21
  norm_num at h2i
  omega

/-- N1 `end_rows13` (NB §1, the table of rows): round 12's `end_rows` with `21 ≤ i` -/
theorem end_rows13 {i x : ℕ} (hi21 : 21 ≤ i) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ d y, Row39 d x y := by
  have hmbig := n1_mbig hi21
  have hE := f1_E (9 * 2 ^ i)
  have hm2 : 2 ≤ 9 * 2 ^ i := by omega
  have hE8 : 8 ≤ E39 (9 * 2 ^ i) := by omega
  have hg : gN (9 * 2 ^ i) x * (E39 (9 * 2 ^ i) - 4) ≤ 9 * 2 ^ i := by
    rcases hend with hJ | hK
    · exact (Lumen.Address.low hm2 hx1 hxm hJ).g_bound (by omega)
    · exact (Lumen.Address.high hm2 hx1 hxm hE8 hK).g_bound (by omega)
  have hno : ∀ k : ℕ, 16 ≤ k → k ∣ 9 * 2 ^ i → k ∣ x ^ 2 → False := by
    intro k hk hkm hkx
    have hkg : k ∣ gN (9 * 2 ^ i) x := Nat.dvd_gcd hkm hkx
    have hg0 : 0 < gN (9 * 2 ^ i) x := Nat.gcd_pos_of_pos_left _ (by omega)
    have hk' : 16 ≤ gN (9 * 2 ^ i) x := le_trans hk (Nat.le_of_dvd hg0 hkg)
    have := Nat.mul_le_mul_right (E39 (9 * 2 ^ i) - 4) hk'
    omega
  obtain ⟨j, hj⟩ : ∃ j, i = j + 4 := ⟨i - 4, by omega⟩
  have h16m : 16 ∣ 9 * 2 ^ i := ⟨9 * 2 ^ j, by rw [hj]; ring⟩
  have h36m : 36 ∣ 9 * 2 ^ i := ⟨2 ^ (j + 2), by rw [hj]; ring⟩
  by_cases h4 : x % 4 = 0
  · exact (hno 16 le_rfl h16m ⟨(x / 4) ^ 2, by
      obtain ⟨k, hk⟩ : ∃ k, x = 4 * k := ⟨x / 4, by omega⟩
      rw [hk]; rw [show 4 * k / 4 = k by omega]; ring⟩).elim
  by_cases h6 : x % 6 = 0
  · exact (hno 36 (by norm_num) h36m ⟨(x / 6) ^ 2, by
      obtain ⟨k, hk⟩ : ∃ k, x = 6 * k := ⟨x / 6, by omega⟩
      rw [hk]; rw [show 6 * k / 6 = k by omega]; ring⟩).elim
  by_cases h2 : x % 2 = 1
  · by_cases h3 : x % 3 = 0
    · exact ⟨9, x / 3, Nat.odd_iff.mpr (by omega), Or.inr (Or.inr ⟨rfl, by omega⟩)⟩
    · exact ⟨1, x, Nat.odd_iff.mpr h2, Or.inl ⟨rfl, rfl, by omega⟩⟩
  · exact ⟨8, x / 2, Nat.odd_iff.mpr (by omega), Or.inr (Or.inl ⟨rfl, by omega, by omega⟩)⟩

/-- the field `gx` of `Tst`: `gcd(9·2^i, x²) = g` in the three rows -/
lemma n1_gx {i d x y : ℕ} (hi : 2 ≤ i) (hrow : Row39 d x y) : gN (9 * 2 ^ i) x = gd d := by
  obtain ⟨hyo, hc⟩ := hrow
  have hy2 : Nat.Coprime (2 ^ i) (y ^ 2) :=
    Nat.Coprime.pow _ _ (Nat.coprime_two_left.mpr hyo)
  obtain ⟨j, rfl⟩ : ∃ j, i = j + 2 := ⟨i - 2, by omega⟩
  unfold gN
  rcases hc with ⟨rfl, rfl, h3⟩ | ⟨rfl, rfl, h3⟩ | ⟨rfl, rfl⟩
  · have h3c : Nat.Coprime 3 x := (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr h3
    have h9 : Nat.Coprime 9 (x ^ 2) := by
      have h := Nat.Coprime.pow 2 2 h3c
      rwa [show (3 : ℕ) ^ 2 = 9 by norm_num] at h
    have : Nat.Coprime (9 * 2 ^ (j + 2)) (x ^ 2) := Nat.coprime_mul_iff_left.mpr ⟨h9, hy2⟩
    rw [this]; rfl
  · have h3c : Nat.Coprime 3 y := (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr h3
    have h9 : Nat.Coprime 9 (y ^ 2) := by
      have h := Nat.Coprime.pow 2 2 h3c
      rwa [show (3 : ℕ) ^ 2 = 9 by norm_num] at h
    have hy2' : Nat.Coprime (2 ^ j) (y ^ 2) :=
      Nat.Coprime.pow _ _ (Nat.coprime_two_left.mpr hyo)
    have hc : Nat.Coprime (9 * 2 ^ j) (y ^ 2) := Nat.coprime_mul_iff_left.mpr ⟨h9, hy2'⟩
    have e1 : 9 * 2 ^ (j + 2) = 4 * (9 * 2 ^ j) := by ring
    have e2 : (2 * y) ^ 2 = 4 * y ^ 2 := by ring
    rw [e1, e2, Nat.gcd_mul_left, hc]
    rfl
  · have e2 : (3 * y) ^ 2 = 9 * y ^ 2 := by ring
    rw [e2, Nat.gcd_mul_left, hy2]
    rfl

/-- N1b `end_tested13` (NB §1 for ends): round 12's `end_tested` with `21 ≤ i` and `gcd(m, x²) = g` -/
theorem end_tested13 {i d x y : ℕ} (hi21 : 21 ≤ i) (hrow : Row39 d x y) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ (ε A lo hi : ℤ), Tst i (9 * 2 ^ i) d ((x : ℤ) ^ 3) (Zrow d y) x ε A
      ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((9 * 2 ^ i : ℕ) : ℝ) ^ 2) lo hi := by
  have hm2 : 2 ≤ 9 * 2 ^ i := by
    have : 1 ≤ 2 ^ i := Nat.one_le_two_pow
    omega
  have hE8 : 8 ≤ E39 (9 * 2 ^ i) := by
    have := n1_mbig hi21
    have := f1_E (9 * 2 ^ i)
    omega
  have hF : phase (9 * 2 ^ i) x =
      Fq (9 * 2 ^ i) ((x : ℤ) ^ 3) 0 1 ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((9 * 2 ^ i : ℕ) : ℝ) ^ 2) :=
    funext (phase_Fq (9 * 2 ^ i) x)
  have hgx := n1_gx (i := i) (by omega) hrow
  obtain ⟨hrow', hodd, hX⟩ := f1_row hrow
  rcases hend with hJ | hK
  · have hS := seg_low hm2 hx1 hxm hJ
    rw [hF] at hS
    exact ⟨-1, 3, -(E39 (9 * 2 ^ i) : ℤ), -1,
      ⟨hi21, rfl, hrow', hodd, hX, hx1, hxm, hgx, Or.inr rfl, by omega, hS⟩⟩
  · have hS := seg_high hm2 hx1 hxm hE8 hK
    rw [hF] at hS
    exact ⟨1, 1, 2, (E39 (9 * 2 ^ i) : ℤ) - 5,
      ⟨hi21, rfl, hrow', hodd, hX, hx1, hxm, hgx, Or.inl rfl, by omega, hS⟩⟩

end F12S.R13
