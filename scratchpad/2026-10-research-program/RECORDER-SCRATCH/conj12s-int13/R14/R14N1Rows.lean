import R12F1Rows
import R14Defs

/-!
# Round 14, leg N1 (`R14N1Rows`): TD §1: the rows for ends

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- `E = ⌈.084m⌉ ≥ .084m` -/
lemma n1_E14 (m : ℕ) : 84 * m ≤ E41 m * 1000 := by
  show 84 * m ≤ (84 * m + 1000 - 1) / 1000 * 1000
  omega

lemma n1_mbig14 {i : ℕ} (hi23 : 23 ≤ i) : 25165824 ≤ 3 * 2 ^ i := by
  have h2i : 2 ^ 23 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi23
  norm_num at h2i
  omega

/-- N1 `end_rows41` (TD §1, the table of rows): an end of length `E` is a window, so `g·(E − 4) ≤ m`; since
`12·(E − 4) > m`, neither `16` nor `12` divides `g = gcd(m, x²)`, i.e. neither `4` nor `6` divides `x`. Stated
for every `i ≥ 23`: round 15 uses it too -/
theorem end_rows41 {i x : ℕ} (hi23 : 23 ≤ i) (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i))) :
    ∃ d y, Row41 d x y := by
  have hmbig := n1_mbig14 hi23
  have hE := n1_E14 (3 * 2 ^ i)
  have hm2 : 2 ≤ 3 * 2 ^ i := by omega
  have hE8 : 8 ≤ E41 (3 * 2 ^ i) := by omega
  have hg : gN (3 * 2 ^ i) x * (E41 (3 * 2 ^ i) - 4) ≤ 3 * 2 ^ i := by
    rcases hend with hJ | hK
    · exact (Lumen.Address.low hm2 hx1 hxm hJ).g_bound (by omega)
    · exact (Lumen.Address.high hm2 hx1 hxm hE8 hK).g_bound (by omega)
  have hno : ∀ k : ℕ, 12 ≤ k → k ∣ 3 * 2 ^ i → k ∣ x ^ 2 → False := by
    intro k hk hkm hkx
    have hkg : k ∣ gN (3 * 2 ^ i) x := Nat.dvd_gcd hkm hkx
    have hg0 : 0 < gN (3 * 2 ^ i) x := Nat.gcd_pos_of_pos_left _ (by omega)
    have hk' : 12 ≤ gN (3 * 2 ^ i) x := le_trans hk (Nat.le_of_dvd hg0 hkg)
    have := Nat.mul_le_mul_right (E41 (3 * 2 ^ i) - 4) hk'
    omega
  obtain ⟨j, hj⟩ : ∃ j, i = j + 4 := ⟨i - 4, by omega⟩
  have h16m : 16 ∣ 3 * 2 ^ i := ⟨3 * 2 ^ j, by rw [hj]; ring⟩
  have h12m : 12 ∣ 3 * 2 ^ i := ⟨2 ^ (j + 2), by rw [hj]; ring⟩
  by_cases h4 : x % 4 = 0
  · exact (hno 16 (by norm_num) h16m ⟨(x / 4) ^ 2, by
      obtain ⟨k, hk⟩ : ∃ k, x = 4 * k := ⟨x / 4, by omega⟩
      rw [hk]; rw [show 4 * k / 4 = k by omega]; ring⟩).elim
  by_cases h6 : x % 6 = 0
  · exact (hno 12 le_rfl h12m ⟨3 * (x / 6) ^ 2, by
      obtain ⟨k, hk⟩ : ∃ k, x = 6 * k := ⟨x / 6, by omega⟩
      rw [hk]; rw [show 6 * k / 6 = k by omega]; ring⟩).elim
  by_cases h2 : x % 2 = 1
  · by_cases h3 : x % 3 = 0
    · exact ⟨3, x / 3, Nat.odd_iff.mpr (by omega), Or.inr (Or.inr ⟨rfl, by omega⟩)⟩
    · exact ⟨1, x, Nat.odd_iff.mpr h2, Or.inl ⟨rfl, rfl, by omega⟩⟩
  · exact ⟨8, x / 2, Nat.odd_iff.mpr (by omega), Or.inr (Or.inl ⟨rfl, by omega, by omega⟩)⟩

/-- the fields `row`, `oddZ`, `hX` of `Tst14` from a row -/
lemma n1_row14 {d x y : ℕ} (hrow : Row41 d x y) :
    (((d = 1 ∨ d = 8) ∧ ¬ (3 : ℤ) ∣ Zrow41 d y) ∨ d = 3) ∧ Odd (Zrow41 d y) ∧
      ((x : ℤ) ^ 3) = (d : ℤ) * Zrow41 d y := by
  obtain ⟨hyo, hc⟩ := hrow
  have hyoZ : Odd (y : ℤ) := by
    obtain ⟨k, hk⟩ := hyo
    exact ⟨k, by rw [hk]; push_cast; ring⟩
  have h3y : ¬ 3 ∣ y → ¬ (3 : ℤ) ∣ (y : ℤ) ^ 3 := by
    intro h3 h
    apply h3
    have : (3 : ℤ) ∣ (y : ℤ) := Int.prime_three.dvd_of_dvd_pow h
    exact_mod_cast this
  rcases hc with ⟨hd1, hxy, h3⟩ | ⟨hd8, hxy, h3⟩ | ⟨hd3, hxy⟩
  · subst hd1
    have hZ : Zrow41 1 y = (y : ℤ) ^ 3 := by simp [Zrow41]
    rw [hZ, hxy]
    exact ⟨Or.inl ⟨Or.inl rfl, h3y h3⟩, hyoZ.pow, by push_cast; ring⟩
  · subst hd8
    have hZ : Zrow41 8 y = (y : ℤ) ^ 3 := by simp [Zrow41]
    rw [hZ, hxy]
    exact ⟨Or.inl ⟨Or.inr rfl, h3y h3⟩, hyoZ.pow, by push_cast; ring⟩
  · subst hd3
    have hZ : Zrow41 3 y = 9 * (y : ℤ) ^ 3 := by simp [Zrow41]
    rw [hZ, hxy]
    refine ⟨Or.inr rfl, ?_, by push_cast; ring⟩
    have h9o : Odd (9 : ℤ) := ⟨4, by norm_num⟩
    exact h9o.mul hyoZ.pow

/-- the field `gx` of `Tst14`: `gcd(3·2^i, x²) = g` in the three rows -/
lemma n1_gx14 {i d x y : ℕ} (hi : 2 ≤ i) (hrow : Row41 d x y) : gN (3 * 2 ^ i) x = gd14 d := by
  obtain ⟨hyo, hc⟩ := hrow
  have hy2 : Nat.Coprime (2 ^ i) (y ^ 2) :=
    Nat.Coprime.pow _ _ (Nat.coprime_two_left.mpr hyo)
  obtain ⟨j, rfl⟩ : ∃ j, i = j + 2 := ⟨i - 2, by omega⟩
  unfold gN
  rcases hc with ⟨rfl, rfl, h3⟩ | ⟨rfl, rfl, h3⟩ | ⟨rfl, rfl⟩
  · have h3c : Nat.Coprime 3 x := (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr h3
    have h3x : Nat.Coprime 3 (x ^ 2) := Nat.Coprime.pow_right 2 h3c
    have : Nat.Coprime (3 * 2 ^ (j + 2)) (x ^ 2) := Nat.coprime_mul_iff_left.mpr ⟨h3x, hy2⟩
    rw [this]; rfl
  · have h3c : Nat.Coprime 3 y := (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr h3
    have h3y : Nat.Coprime 3 (y ^ 2) := Nat.Coprime.pow_right 2 h3c
    have hy2' : Nat.Coprime (2 ^ j) (y ^ 2) :=
      Nat.Coprime.pow _ _ (Nat.coprime_two_left.mpr hyo)
    have hc : Nat.Coprime (3 * 2 ^ j) (y ^ 2) := Nat.coprime_mul_iff_left.mpr ⟨h3y, hy2'⟩
    have e1 : 3 * 2 ^ (j + 2) = 4 * (3 * 2 ^ j) := by ring
    have e2 : (2 * y) ^ 2 = 4 * y ^ 2 := by ring
    rw [e1, e2, Nat.gcd_mul_left, hc]
    rfl
  · have hy3 : Nat.Coprime (2 ^ (j + 2)) (3 * y ^ 2) :=
      Nat.coprime_mul_iff_right.mpr ⟨Nat.Coprime.pow_left _ (by norm_num), hy2⟩
    have e2 : (3 * y) ^ 2 = 3 * (3 * y ^ 2) := by ring
    rw [e2, Nat.gcd_mul_left, hy3]
    rfl

/-- N1b `end_tested14` (TD §1 for ends): an end of length `E` in the row `d` is a `Tst14` object with the end
phase (`X = x³ = d·Zrow41 d y`, constant `x³/m²`) and `gcd(m, x²) = g` -/
theorem end_tested14 {i d x y : ℕ} (hi23 : 23 ≤ i) (hrow : Row41 d x y) (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i))) :
    ∃ (ε A lo hi : ℤ), Tst14 i (3 * 2 ^ i) d ((x : ℤ) ^ 3) (Zrow41 d y) x ε A
      ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((3 * 2 ^ i : ℕ) : ℝ) ^ 2) lo hi := by
  have hm2 : 2 ≤ 3 * 2 ^ i := by
    have : 1 ≤ 2 ^ i := Nat.one_le_two_pow
    omega
  have hE8 : 8 ≤ E41 (3 * 2 ^ i) := by
    have := n1_mbig14 hi23
    have := n1_E14 (3 * 2 ^ i)
    omega
  have hF : phase (3 * 2 ^ i) x =
      Fq (3 * 2 ^ i) ((x : ℤ) ^ 3) 0 1 ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((3 * 2 ^ i : ℕ) : ℝ) ^ 2) :=
    funext (phase_Fq (3 * 2 ^ i) x)
  have hgx := n1_gx14 (i := i) (by omega) hrow
  obtain ⟨hrow', hodd, hX⟩ := n1_row14 hrow
  rcases hend with hJ | hK
  · have hS := seg_low hm2 hx1 hxm hJ
    rw [hF] at hS
    exact ⟨-1, 3, -(E41 (3 * 2 ^ i) : ℤ), -1,
      ⟨hi23, rfl, hrow', hodd, hX, hx1, hxm, hgx, Or.inr rfl, by omega, hS⟩⟩
  · have hS := seg_high hm2 hx1 hxm hE8 hK
    rw [hF] at hS
    exact ⟨1, 1, 2, (E41 (3 * 2 ^ i) : ℤ) - 5,
      ⟨hi23, rfl, hrow', hodd, hX, hx1, hxm, hgx, Or.inl rfl, by omega, hS⟩⟩

end F12S.R14
