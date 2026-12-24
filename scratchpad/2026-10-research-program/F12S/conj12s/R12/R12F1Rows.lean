import R12G1Seg
import Windows

/-!
# Round 12, leg L25: F1 `end_rows`, F1b `end_tested` (ND §1) (`R12F1Rows`)

F1: an end of length `E` is a window (`Window.high`, `Window.low`), so `g·(E − 4) ≤ m` with `g = gcd(m, x²)`
(`Window.g_bound`); since `16·(E − 4) > m`, neither `16` nor `36` divides `g`, i.e. `4 ∤ x` and not `6 | x`; the
three remaining classes of `x` modulo 12 are the three rows. F1b: the design's `end_tested_skel` with its four
arithmetic sub-goals closed (`E ≥ 8`; the row data `x³ = d·Zrow d y`, `Zrow d y` odd, `3 ∤` or `3 |`). Helpers
carry the prefix `f1_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-- `E = ⌈.0888m⌉ ≥ .0888m` -/
lemma f1_E (m : ℕ) : 111 * m ≤ E39 m * 1250 := by
  show 111 * m ≤ (111 * m + 1250 - 1) / 1250 * 1250
  omega

lemma f1_mbig {i : ℕ} (hi58 : 58 ≤ i) : 2594073385365405696 ≤ 9 * 2 ^ i := by
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi58
  norm_num at h2i
  omega

/-- F1 `end_rows` (ND §1, the table of rows): an end of length `E` has `g ≤ 11` (`Window.g_bound`), so the digit
is `y`, `2y` (prime to three) or `3y` with `y` odd -/
theorem end_rows {i x : ℕ} (hi58 : 58 ≤ i) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ d y, Row39 d x y := by
  have hmbig := f1_mbig hi58
  have hE := f1_E (9 * 2 ^ i)
  have hm2 : 2 ≤ 9 * 2 ^ i := by omega
  have hE8 : 8 ≤ E39 (9 * 2 ^ i) := by omega
  have hg : gN (9 * 2 ^ i) x * (E39 (9 * 2 ^ i) - 4) ≤ 9 * 2 ^ i := by
    rcases hend with hJ | hK
    · exact (Lumen.Address.low hm2 hx1 hxm hJ).g_bound (by omega)
    · exact (Lumen.Address.high hm2 hx1 hxm hE8 hK).g_bound (by omega)
  -- `k | gcd(m, x²)` with `16·(E − 4) > m` is impossible for `k ≥ 16`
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

/-- the row data of F1b: the conditions on `Zrow d y`, and `x³ = d·Zrow d y` -/
lemma f1_row {d x y : ℕ} (hrow : Row39 d x y) :
    (((d = 1 ∨ d = 8) ∧ ¬ (3 : ℤ) ∣ Zrow d y) ∨ (d = 9 ∧ (3 : ℤ) ∣ Zrow d y)) ∧ Odd (Zrow d y) ∧
      ((x : ℤ) ^ 3) = (d : ℤ) * Zrow d y := by
  obtain ⟨hyo, hc⟩ := hrow
  have hyoZ : Odd (y : ℤ) := by
    obtain ⟨k, hk⟩ := hyo
    exact ⟨k, by rw [hk]; push_cast; ring⟩
  have h3y : ¬ 3 ∣ y → ¬ (3 : ℤ) ∣ (y : ℤ) ^ 3 := by
    intro h3 h
    apply h3
    have : (3 : ℤ) ∣ (y : ℤ) := Int.prime_three.dvd_of_dvd_pow h
    exact_mod_cast this
  rcases hc with ⟨hd1, hxy, h3⟩ | ⟨hd8, hxy, h3⟩ | ⟨hd9, hxy⟩
  · subst hd1
    have hZ : Zrow 1 y = (y : ℤ) ^ 3 := by simp [Zrow]
    rw [hZ, hxy]
    exact ⟨Or.inl ⟨Or.inl rfl, h3y h3⟩, hyoZ.pow, by push_cast; ring⟩
  · subst hd8
    have hZ : Zrow 8 y = (y : ℤ) ^ 3 := by simp [Zrow]
    rw [hZ, hxy]
    exact ⟨Or.inl ⟨Or.inr rfl, h3y h3⟩, hyoZ.pow, by push_cast; ring⟩
  · subst hd9
    have hZ : Zrow 9 y = 3 * (y : ℤ) ^ 3 := by simp [Zrow]
    rw [hZ, hxy]
    refine ⟨Or.inr ⟨rfl, dvd_mul_right 3 _⟩, ?_, by push_cast; ring⟩
    have h3o : Odd (3 : ℤ) := ⟨1, by norm_num⟩
    exact h3o.mul hyoZ.pow

/-- F1b `end_tested` (ND §1 for ends): an end of length `E` in the row `d` is a `Tested` object with the end
phase (`X = x³ = d·Zrow d y`, `c₁ = 0`, `η = 1`, constant `x³/m²`), from G0, G1, G2 -/
theorem end_tested {i d x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ (ε A lo hi : ℤ), Tested i (9 * 2 ^ i) d ((x : ℤ) ^ 3) (Zrow d y) x ε A 0 1
      ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((9 * 2 ^ i : ℕ) : ℝ) ^ 2) lo hi := by
  have hm2 : 2 ≤ 9 * 2 ^ i := by
    have : 1 ≤ 2 ^ i := Nat.one_le_two_pow
    omega
  have hE8 : 8 ≤ E39 (9 * 2 ^ i) := by
    have := f1_mbig hi58
    have := f1_E (9 * 2 ^ i)
    omega
  have hF : phase (9 * 2 ^ i) x =
      Fq (9 * 2 ^ i) ((x : ℤ) ^ 3) 0 1 ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((9 * 2 ^ i : ℕ) : ℝ) ^ 2) :=
    funext (phase_Fq (9 * 2 ^ i) x)
  obtain ⟨hrow', hodd, hX⟩ := f1_row hrow
  rcases hend with hJ | hK
  · have hS := seg_low hm2 hx1 hxm hJ
    rw [hF] at hS
    exact ⟨-1, 3, -(E39 (9 * 2 ^ i) : ℤ), -1,
      ⟨hi58, rfl, hrow', hodd, hX, hx1, hxm, Or.inr rfl, Or.inl rfl, dvd_zero _, by omega, hS⟩⟩
  · have hS := seg_high hm2 hx1 hxm hE8 hK
    rw [hF] at hS
    exact ⟨1, 1, 2, (E39 (9 * 2 ^ i) : ℤ) - 5,
      ⟨hi58, rfl, hrow', hodd, hX, hx1, hxm, Or.inl rfl, Or.inl rfl, dvd_zero _, by omega, hS⟩⟩

end F12S.R12
