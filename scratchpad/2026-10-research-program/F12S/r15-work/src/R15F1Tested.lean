import R12F1Rows
import R12G1Seg
import R14N1Rows
import R15Defs

/-!
# Round 15, leg F1b (`R15F1Tested`): TD §1 for ends: an end is a tested phase

PROVED leg of round 15 (`F12S/DESIGN-ROUND15.md` Part 3; the statement is frozen and untouched). The proof is
round 12's `end_tested` (model module `R12F1Rows`; `phase_Fq`, `seg_high`, `seg_low` hold for every `m`) with
`m = 3·2^i`, `E41` and the rows of TD (`Row41`, `Zrow41`: `9y³` in the third row). Helpers carry the prefix `f1b_`.
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- `E = ⌈.084m⌉ ≥ .084m` -/
lemma f1b_E (m : ℕ) : 84 * m ≤ E41 m * 1000 := by
  unfold E41 cdiv
  omega

lemma f1b_mbig {i : ℕ} (hi58 : 58 ≤ i) : 864691128455135232 ≤ 3 * 2 ^ i := by
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi58
  norm_num at h2i
  omega

/-- the row data of F1b: the conditions on `Zrow41 d y`, and `x³ = d·Zrow41 d y` -/
lemma f1b_row {d x y : ℕ} (hrow : Row41 d x y) :
    (((d = 1 ∨ d = 8) ∧ ¬ (3 : ℤ) ∣ Zrow41 d y) ∨ (d = 3 ∧ (3 : ℤ) ∣ Zrow41 d y)) ∧ Odd (Zrow41 d y) ∧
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
    refine ⟨Or.inr ⟨rfl, ⟨3 * (y : ℤ) ^ 3, by ring⟩⟩, ?_, by push_cast; ring⟩
    have h9o : Odd (9 : ℤ) := ⟨4, by norm_num⟩
    exact h9o.mul hyoZ.pow

/-- F1b `end_tested41` (TD §1 for ends): an end of length `E` in the row `d` is a `Tested41` object with the
end phase (`X = x³ = d·Zrow41 d y`, `c₁ = 0`, `η = 1`, constant `x³/m²`). Round 12's `end_tested` -/
theorem end_tested41 {i d x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row41 d x y) (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i))) :
    ∃ (ε A lo hi : ℤ), Tested41 i (3 * 2 ^ i) d ((x : ℤ) ^ 3) (Zrow41 d y) x ε A 0 1
      ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((3 * 2 ^ i : ℕ) : ℝ) ^ 2) lo hi := by
  have hm2 : 2 ≤ 3 * 2 ^ i := by
    have : 1 ≤ 2 ^ i := Nat.one_le_two_pow
    omega
  have hE8 : 8 ≤ E41 (3 * 2 ^ i) := by
    have := f1b_mbig hi58
    have := f1b_E (3 * 2 ^ i)
    omega
  have hF : phase (3 * 2 ^ i) x =
      Fq (3 * 2 ^ i) ((x : ℤ) ^ 3) 0 1 ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((3 * 2 ^ i : ℕ) : ℝ) ^ 2) :=
    funext (phase_Fq (3 * 2 ^ i) x)
  obtain ⟨hrow', hodd, hX⟩ := f1b_row hrow
  rcases hend with hJ | hK
  · have hS := seg_low hm2 hx1 hxm hJ
    rw [hF] at hS
    exact ⟨-1, 3, -(E41 (3 * 2 ^ i) : ℤ), -1,
      ⟨hi58, rfl, hrow', hodd, hX, hx1, hxm, Or.inr rfl, Or.inl rfl, dvd_zero _, by omega, hS⟩⟩
  · have hS := seg_high hm2 hx1 hxm hE8 hK
    rw [hF] at hS
    exact ⟨1, 1, 2, (E41 (3 * 2 ^ i) : ℤ) - 5,
      ⟨hi58, rfl, hrow', hodd, hX, hx1, hxm, Or.inl rfl, Or.inl rfl, dvd_zero _, by omega, hS⟩⟩

end F12S.R15
