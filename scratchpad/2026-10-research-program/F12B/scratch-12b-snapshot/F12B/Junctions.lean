import F12B.Defs

/-!
# F12B.Junctions: digits of `N` from an expansion `m^p N = Σ_t z_t b^(e_t)` (PROOF §2, formula (1);
CHECK-A GAP 3)
-/

namespace F12B

open Finset

variable {n : ℕ}

theorem split_hi_lo (b : ℕ) (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) :
    ∑ t, z t * (b : ℤ) ^ e t = Zhi b e z k * (b : ℤ) ^ (k + 1) + Zlo b e z k := by
  sorry

/-- the part below `k` is small when the junctions at or below `k` are at least `q` below -/
theorem Zlo_bound {b : ℕ} (hb : 1 ≤ b) (e : Fin n → ℕ) (z : Fin n → ℤ) (k q : ℕ)
    (hfree : ∀ t, e t ≤ k → e t + q ≤ k) :
    |Zlo b e z k| ≤ (∑ t, |z t|) * (b : ℤ) ^ (k - q) := by
  sorry

/-- the part above `k` modulo `m²` (`b = m + 1`) -/
theorem Zhi_mod_sq (m : ℕ) (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) :
    (m : ℤ) ^ 2 ∣ Zhi (m + 1) e z k - sY m (JX e z k) (JU e z k) k := by
  sorry

/-- the part above `k` modulo `m³` (`b = m + 1`): formula (1) of the written proof -/
theorem Zhi_mod_cube (m : ℕ) (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) :
    (m : ℤ) ^ 3 ∣ Zhi (m + 1) e z k
      - qY m (JX e z k) (JU e z k) (JA e z k) (-(JU e z k - 2 * JX e z k)) k := by
  sorry

/-- between junctions the three sums do not change -/
theorem J_const (e : Fin n → ℕ) (z : Fin n → ℤ) {k₁ k : ℕ} (hk : k₁ ≤ k)
    (hfree : ∀ t, e t ≤ k₁ ∨ k < e t) :
    JX e z k = JX e z k₁ ∧ JU e z k = JU e z k₁ ∧ JA e z k = JA e z k₁ := by
  sorry

/-- **the digit at a position `p + 1` above the last junction**: `⌊b {Z/m^p}⌋` when the phase is
not zero, and `0` or `b - 1` when it is -/
theorem dig_of_junctions {b N p k : ℕ} (hb : 3 ≤ b) (hp : p = 2 ∨ p = 3)
    (e : Fin n → ℕ) (z : Fin n → ℤ)
    (hexp : ((b : ℤ) - 1) ^ p * (N : ℤ) = ∑ t, z t * (b : ℤ) ^ e t)
    (hz : ∑ t, |z t| ≤ (2 * ((b : ℤ) - 1)) ^ p)
    (hfree : ∀ t, e t ≤ k → e t + p + 1 ≤ k) :
    (¬ ((b : ℤ) - 1) ^ p ∣ Zhi b e z k → Niceness.dig b N k = bdig b p (Zhi b e z k)) ∧
    (((b : ℤ) - 1) ^ p ∣ Zhi b e z k → Niceness.dig b N k = 0 ∨ Niceness.dig b N k = b - 1) := by
  sorry

/-- `bdig` depends on the phase numerator modulo `m^p` only -/
theorem bdig_congr {b p : ℕ} {Y Y' : ℤ} (h : (((b - 1 : ℕ) : ℤ)) ^ p ∣ Y - Y') :
    bdig b p Y = bdig b p Y' := by
  sorry

/-- a vanishing phase numerator gives the digit `0` -/
theorem bdig_zero {b p : ℕ} {Y : ℤ} (h : (((b - 1 : ℕ) : ℤ)) ^ p ∣ Y) : bdig b p Y = 0 := by
  sorry

end F12B
