import F12C.Scale
import F12C.Binary
import F12C.Decomp

/-!
# F12C.Long: the long case, `m < w·16·Λ^36` (BLUEPRINT-F12C §6.3, §6.4)

Reused unchanged from `F12B.Long`: `mixed_gcd`, `mixed_ne`, `form_relation`, `lg_absorb`,
`lg_zabsorb`, `lg_gcd_num`, `lg_not_dvd`, `lg_gcd_cube`, `lg_abs_mul`, `lg_gcd_le`, `lg_sign`.
The statements below are those of F12B with the new ledger (exponents of `Λ = LL (b - 1)`).
-/

namespace F12C

open Finset WeylTop F12B

theorem lg_w_large_c {b u v : ℕ} (hB : Large b)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36)) :
    LL (b - 1) < min u v ∧ 2 ^ 24 ≤ LL (b - 1) := by
  sorry

theorem long_gcd_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36)) :
    Int.gcd ((a : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 1024 * LL (b - 1) ^ 72 ∧
    Int.gcd ((c : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 1024 * LL (b - 1) ^ 72 ∧
    ¬ ((b - 1 : ℕ) : ℤ) ∣ (a : ℤ) ^ 2 ∧ ¬ ((b - 1 : ℕ) : ℤ) ∣ (c : ℤ) ^ 2 := by
  sorry

theorem lg_anchor_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36)) :
    ∃ ε₂ ∈ jvals (je2 u v), ¬ ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c ε₂ ∧
      b ≤ 20 * (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card := by
  sorry

/-- forcing on a cube block of length at least `w - 6`, with `A = 40960·Λ^38` -/
theorem lg_force_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36))
    (ε₂ : ℕ) (hε₂ : ε₂ ∈ jvals (je2 u v)) (hX2 : ¬ ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c ε₂)
    (h20 : b ≤ 20 * (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card)
    (ε₃ : ℕ) (hε₃ : ε₃ ∈ jvals (je3 u v))
    (h3 : min u v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card + 6)
    (G : ℕ) (hG : Int.gcd (X3 u v a c ε₃) ((b - 1 : ℕ) : ℤ) ≤ G)
    (hbig : 4 * G ^ 2 * (48 * LL (b - 1) * (40960 * LL (b - 1) ^ 38)) ^ 7 ≤ b - 1) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 32 * (G : ℤ) * (40960 * (LL (b - 1) : ℤ) ^ 38) ^ 3 ∧ τ ≠ 0 ∧
      |τ| ≤ 32 * (G : ℤ) * (40960 * (LL (b - 1) : ℤ) ^ 38) ^ 3 ∧
      ((b - 1 : ℕ) : ℤ) ∣ q * X3 u v a c ε₃ - τ := by
  sorry

theorem long_ends_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36)) :
    ∃ q U V : ℤ, 1 ≤ q ∧ q ≤ LL (b - 1) ^ 378 ∧ U ≠ 0 ∧ |U| ≤ LL (b - 1) ^ 378 ∧
      V ≠ 0 ∧ |V| ≤ LL (b - 1) ^ 378 ∧
      ((b - 1 : ℕ) : ℤ) ∣ q * (a : ℤ) ^ 3 - U ∧ ((b - 1 : ℕ) : ℤ) ∣ q * (c : ℤ) ^ 3 - V := by
  sorry

theorem lg_mix_c {t U V : ℤ} (ht : 2 ^ 24 ≤ t) (hU : |U| ≤ t ^ 378) (hV : |V| ≤ t ^ 378) :
    |V ^ 2 * (27 * U - 8 * V)| ≤ 35 * t ^ 1134 := by
  sorry

theorem lg_ledger_c {t q r K U V : ℤ} (ht : 2 ^ 24 ≤ t) (hq1 : 1 ≤ q) (hq : q ≤ t ^ 378)
    (hU : |U| ≤ t ^ 378) (hV : |V| ≤ t ^ 378) (hV0 : V ≠ 0) (hr1 : 1 ≤ r)
    (hr : r ≤ t ^ 1251) (hK : |K| ≤ t ^ 1251) :
    (3 * q * r) ^ 2 * V ≠ 0 ∧ |(3 * q * r) ^ 2 * V| ≤ 9 * t ^ 3636 ∧
    |3 * r * (3 * q * r) * V * U| ≤ 9 * t ^ 3636 ∧ |q * (q * K + 2 * r * V) ^ 2| ≤ 9 * t ^ 3636 ∧
    |3 * q * r * V * (q * K + 2 * r * V)| ≤ 9 * t ^ 3636 ∧
    |3 * r * (3 * q * r) * V * V| ≤ 9 * t ^ 3636 := by
  sorry

theorem long_common_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36)) :
    ∃ D r₀ r₁ r₂ r₃ : ℤ, 1 ≤ D ∧ D ≤ 9 * LL (b - 1) ^ 3636 ∧
      |r₀| ≤ 9 * LL (b - 1) ^ 3636 ∧ |r₁| ≤ 9 * LL (b - 1) ^ 3636 ∧
      |r₂| ≤ 9 * LL (b - 1) ^ 3636 ∧ |r₃| ≤ 9 * LL (b - 1) ^ 3636 ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * (a : ℤ) ^ 3 - r₀ ∧ ((b - 1 : ℕ) : ℤ) ∣ D * ((a : ℤ) ^ 2 * c) - r₁ ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * ((a : ℤ) * (c : ℤ) ^ 2) - r₂ ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * (c : ℤ) ^ 3 - r₃ := by
  sorry

theorem lg_inQS_c {b : ℕ} (hB : Large b) {D x : ℤ} (hD1 : 1 ≤ D)
    (hD : D ≤ 9 * (LL (b - 1) : ℤ) ^ 3636)
    (hg : Int.gcd x ((b - 1 : ℕ) : ℤ) ≤ 1024 * LL (b - 1) ^ 72) :
    ¬ ((b - 1 : ℕ) : ℤ) ∣ D * x := by
  sorry

/-- **the long case** -/
theorem long_case_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * (16 * LL (b - 1) ^ 36)) : False := by
  sorry

end F12C
