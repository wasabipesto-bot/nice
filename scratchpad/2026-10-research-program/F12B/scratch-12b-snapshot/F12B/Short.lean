import F12B.Decomp
import F12B.Binary

/-!
# F12B.Short: a short run, `min u v · T^37 ≤ m` (PROOF §5.1; CHECK-A GAP 4, SLIP 4; CHECK-B G3)
-/

namespace F12B

open Finset WeylTop

/-- the longer end: its square block is long, so `gcd(x², m) ≤ 11`, and `gcd(x³, m) ≤ 121` -/
theorem long_end_gcd {b n u v a c : ℕ} (hb : 10 ^ 6 ≤ b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n) :
    (v ≤ u → Int.gcd ((a : ℤ) ^ 2) ((b - 1 : ℕ) : ℤ) ≤ 11 ∧
        Int.gcd ((a : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 121) ∧
    (u ≤ v → Int.gcd ((c : ℤ) ^ 2) ((b - 1 : ℕ) : ℤ) ≤ 11 ∧
        Int.gcd ((c : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 121) := by
  sorry

/-- `gcd(x³, m)` divides `gcd(x², m)²` -/
theorem gcd_cube_le (x : ℤ) (m : ℕ) : Int.gcd (x ^ 3) m ≤ Int.gcd (x ^ 2) m ^ 2 := by
  sorry

/-- the relation on the cube of the long digit (PROOF §5.1, first paragraph) -/
theorem short_relation {b n u v a c : ℕ} (hb : 10 ^ (10 ^ 9) + 1 ≤ b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n) :
    (v ≤ u → ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ Tsc (b - 1) ^ 6 ∧ τ ≠ 0 ∧ 2 * |τ| ≤ Tsc (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (a : ℤ) ^ 3 - τ) ∧
    (u ≤ v → ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ Tsc (b - 1) ^ 6 ∧ τ ≠ 0 ∧ 2 * |τ| ≤ Tsc (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (c : ℤ) ^ 3 - τ) := by
  sorry

/-- **the short case** -/
theorem short_case {b n u v a c : ℕ} (hb : 10 ^ (10 ^ 9) + 1 ≤ b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : min u v * Tsc (b - 1) ^ 37 ≤ b - 1) : False := by
  sorry

end F12B
