import R12R2Half
import R15Defs

/-!
# Round 15, leg R2 (`R15R2Half`): TD §2: the half-integer test for `d = 8`

Leg R2 of round 15, proved (builder 1); statement frozen (`F12S/DESIGN-ROUND15.md` Part 3). Model module: `R12R2Half` (`refl_half`; here `M = m/24`, the centre `z` with `2^(i−3) | t·z + H` and
`L = 3(tz + H)/2^(i−3)` in the contributed `Lumen.NineDyadic.half`, `D = 9`, `τ = 8t`, `ζ = 8H`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- R2 `refl_half41` (TD §2, half-integer test for the end with `d = 8`, through `R12Half`'s `half`): odd
`q ≤ 47` and odd `|t| ≤ 200` make a cube digit repeat. End phase only (`c₁ = 0`, `η = 1`, constant `X/m²`).
Round 12's `refl_half` with `m = 3·2^i`, `q ≤ 47`, `|t| ≤ 200` -/
theorem refl_half41 {i m q : ℕ} {X Z H t : ℤ} {lo hi : ℤ} (hi58 : 58 ≤ i) (hm : m = 3 * 2 ^ i) (hX : X = 8 * Z)
    (hlen : lo + (E41 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 ((X : ℝ) / (m : ℝ) ^ 2) k / m) = digit m (Fq m X 0 1 ((X : ℝ) / (m : ℝ) ^ 2) k' / m) →
        k = k')
    (hq : Odd q) (hq47 : q ≤ 47) (ht : Odd t) (ht200 : |t| ≤ 200) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    False := by
  obtain ⟨j, rfl⟩ : ∃ j, i = j + 3 := ⟨i - 3, by omega⟩
  have hmj : (m : ℤ) = 24 * 2 ^ j := by rw [hm]; push_cast; ring
  have hj55 : (2 : ℤ) ^ 55 ≤ 2 ^ j := pow_le_pow_right₀ (by norm_num) (by omega)
  have hmbig : (200000000 : ℤ) ≤ m := by rw [hmj]; norm_num at hj55 ⊢; linarith
  have hm0 : 0 < m := by rw [hm]; positivity
  have hEm : 84 * m ≤ 1000 * E41 m := by unfold E41 cdiv; omega
  have hEmZ : 84 * (m : ℤ) ≤ 1000 * (E41 m : ℤ) := by exact_mod_cast hEm
  obtain ⟨q', hq'⟩ := hq
  have hq1 : 1 ≤ q := by omega
  obtain ⟨s, hs⟩ : ∃ s : ℤ, (q : ℤ) * 9 = 2 * s + 1 := ⟨9 * q' + 4, by rw [hq']; push_cast; ring⟩
  have hs211 : s ≤ 211 := by
    have : (q : ℤ) ≤ 47 := by exact_mod_cast hq47
    linarith
  have hs4 : 4 ≤ s := by
    have : (1 : ℤ) ≤ q := by exact_mod_cast hq1
    linarith
  have ht2 : t % 2 = 1 := by obtain ⟨r, hr⟩ := ht; omega
  have ht0 : t ≠ 0 := by intro h; rw [h] at ht2; norm_num at ht2
  obtain ⟨c, hc1, hc2, L, hL⟩ := F12S.R12.r2_centre j ht2 H (lo + 3 * s + 1)
  have hpos1 : lo ≤ c - 3 * s - 1 := by linarith
  have hpos2 : c + 3 * s + 2 ≤ hi := by linarith
  have hX' : (q : ℤ) * X = m * (8 * H) + 8 * t := by rw [hX]; linear_combination 8 * hrel
  have hw : 9 * (8 * t * c + 8 * H) = (m : ℤ) * (3 * L) := by
    rw [hmj]; linear_combination 72 * hL
  have hq143 : ((q : ℕ) : ℤ) ≤ 143 := by
    have : (q : ℤ) ≤ 47 := by exact_mod_cast hq47
    linarith
  have ht700 : |t| ≤ 700 := by linarith
  have hh := Lumen.NineDyadic.half m X c q 9 (8 * H) (8 * t) (3 * L) s (by exact_mod_cast hm0) hX' hw hs
    (F12S.R12.r2_size hmbig (by exact_mod_cast hq1) hq143 ht0 ht700)
  dsimp only at hh
  rw [← F12S.R12.r2_label hm0, ← F12S.R12.r2_label hm0, ← F12S.R12.r2_label hm0,
    ← F12S.R12.r2_label hm0] at hh
  rcases hh with h1 | h1
  · have := hcinj _ _ (by linarith) (by linarith) (by linarith) (by linarith) h1
    linarith
  · have := hcinj _ _ (by linarith) (by linarith) (by linarith) (by linarith) h1
    linarith

end F12S.R15
