import R12V1Shape
import R15Defs

/-!
# Round 15, leg W0 (`R15W0Digits`): TD §7.2: the digits of the rational cube in the third row

PROVED leg of round 15 (`F12S/DESIGN-ROUND15.md` Part 3 and 5.2; the statement is frozen and untouched). NEW (no
model module; `R12V1Shape`'s `v1_mod2` is the cube-root step modulo a power of two):
`9y³ = mH ± 9` gives `2^i | y³ ∓ 1`, so `y ≡ ±1 (mod 2^i)` and `y ∈ {1, 2^i − 1}`.
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- W0 `cube3_digits41` (TD §7.2, first sentences): in the third row the relation with `q = 1`, `|t| = 9`
leaves the digits `3` and `m − 3`. NEW in round 15 -/
theorem cube3_digits41 {i x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row41 3 x y) (hx1 : 1 ≤ x)
    (hxm : x < 3 * 2 ^ i) (hrel : (q : ℤ) * Zrow41 3 y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) (hq : q = 1)
    (ht : t.natAbs = 9) :
    x = 3 ∨ x = 3 * 2 ^ i - 3 := by
  subst hq
  obtain ⟨hyo, hc⟩ := hrow
  have hxy : x = 3 * y := by rcases hc with ⟨h, -⟩ | ⟨h, -⟩ | ⟨-, h⟩ <;> omega
  have hZ : Zrow41 3 y = 9 * (y : ℤ) ^ 3 := by simp [Zrow41]
  rw [hZ] at hrel
  obtain ⟨ε, hε, htε⟩ : ∃ ε : ℤ, (ε = 1 ∨ ε = -1) ∧ t = 9 * ε := by
    rcases Int.natAbs_eq t with h1 | h1
    · exact ⟨1, Or.inl rfl, by rw [h1, ht]; norm_num⟩
    · exact ⟨-1, Or.inr rfl, by rw [h1, ht]; norm_num⟩
  -- `3(y³ − ε) = 2^i·H`, so `2^i ∣ y³ − ε`, so `2^i ∣ y − ε` (round 12's `v1_mod2`)
  have h3 : ((y : ℤ) ^ 3 - ε) * 3 = (2 : ℤ) ^ i * H := by
    have h9 : (3 : ℤ) * (((y : ℤ) ^ 3 - ε) * 3) = 3 * ((2 : ℤ) ^ i * H) := by
      push_cast at hrel
      rw [htε] at hrel
      linear_combination hrel
    exact mul_left_cancel₀ (by norm_num) h9
  have hco : IsCoprime ((2 : ℤ) ^ i) 3 := by
    apply IsCoprime.pow_left
    rw [Int.isCoprime_iff_gcd_eq_one]; rfl
  have h2 : (2 : ℤ) ^ i ∣ (y : ℤ) ^ 3 - ε := hco.dvd_of_dvd_mul_right ⟨H, h3⟩
  have hyoZ : Odd (y : ℤ) := by
    obtain ⟨k, hk⟩ := hyo
    exact ⟨k, by rw [hk]; push_cast; ring⟩
  obtain ⟨k, hk⟩ := v1_mod2 hε hyoZ h2
  -- `1 ≤ y < 2^i`
  have hy1 : (1 : ℤ) ≤ y := by
    have : 1 ≤ y := hyo.pos
    exact_mod_cast this
  have hyP : (y : ℤ) < (2 : ℤ) ^ i := by
    have : y < 2 ^ i := by omega
    exact_mod_cast this
  have hP : (2 : ℤ) ≤ (2 : ℤ) ^ i := by
    calc (2 : ℤ) = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ i := pow_le_pow_right₀ (by norm_num) (by omega)
  rcases hε with rfl | rfl
  · -- `y = 1`
    have hk0 : k = 0 := by
      rcases lt_trichotomy k 0 with h | h | h
      · nlinarith
      · exact h
      · nlinarith
    rw [hk0, mul_zero] at hk
    left
    have : y = 1 := by omega
    omega
  · -- `y = 2^i − 1`
    have hk1 : k = 1 := by
      rcases lt_trichotomy k 1 with h | h | h
      · have : k ≤ 0 := by omega
        nlinarith
      · exact h
      · have : 2 ≤ k := by omega
        nlinarith
    rw [hk1, mul_one] at hk
    right
    have h' : ((y + 1 : ℕ) : ℤ) = ((2 ^ i : ℕ) : ℤ) := by push_cast; linarith
    have : y + 1 = 2 ^ i := by exact_mod_cast h'
    omega

end F12S.R15
