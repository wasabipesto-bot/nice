import F12B.Decomp
import F12B.Binary

/-!
# F12B.Long: both runs long, `m < min u v · T^37` (PROOF §5.2; CHECK-A ledger; CHECK-B G4, S3)
-/

namespace F12B

open Finset WeylTop

/-- the mixed coefficient: `gcd(c²(3a - 2c), m)` divides `V²(27U - 8V)` (PROOF §5.2, "the
difference of cubes") -/
theorem mixed_gcd {m : ℕ} {a c q U V : ℤ} (ha : (m : ℤ) ∣ q * a ^ 3 - U)
    (hc : (m : ℤ) ∣ q * c ^ 3 - V) :
    (Int.gcd (c ^ 2 * (3 * a - 2 * c)) m : ℤ) ∣ V ^ 2 * (27 * U - 8 * V) := by
  sorry

/-- the two mixed remainders do not both vanish (CHECK-B S3) -/
theorem mixed_ne {U V : ℤ} (hU : U ≠ 0) :
    V ^ 2 * (27 * U - 8 * V) ≠ 0 ∨ U ^ 2 * (27 * V - 8 * U) ≠ 0 := by
  sorry

/-- from the four monomials to every cube coefficient (PROOF §5.2, "Since the sum of absolute
coefficients … is at most 64") -/
theorem form_relation {m : ℕ} {u v a c : ℕ} {D r₀ r₁ r₂ r₃ : ℤ} {Rb : ℕ}
    (h₀ : (m : ℤ) ∣ D * (a : ℤ) ^ 3 - r₀) (h₁ : (m : ℤ) ∣ D * ((a : ℤ) ^ 2 * c) - r₁)
    (h₂ : (m : ℤ) ∣ D * ((a : ℤ) * (c : ℤ) ^ 2) - r₂) (h₃ : (m : ℤ) ∣ D * (c : ℤ) ^ 3 - r₃)
    (b₀ : |r₀| ≤ Rb) (b₁ : |r₁| ≤ Rb) (b₂ : |r₂| ≤ Rb) (b₃ : |r₃| ≤ Rb) (k : ℕ) :
    ∃ E : ℤ, |E| ≤ 64 * Rb ∧ (m : ℤ) ∣ D * X3 u v a c k - E := by
  sorry

/-- both runs long: `gcd(a³, m), gcd(c³, m) ≤ 4 T^74` and neither `a²` nor `c²` vanishes mod `m` -/
theorem long_gcd {b n u v a c : ℕ} (hb : 10 ^ (10 ^ 9) + 1 ≤ b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * Tsc (b - 1) ^ 37) :
    Int.gcd ((a : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 4 * Tsc (b - 1) ^ 74 ∧
    Int.gcd ((c : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 4 * Tsc (b - 1) ^ 74 ∧
    ¬ ((b - 1 : ℕ) : ℤ) ∣ (a : ℤ) ^ 2 ∧ ¬ ((b - 1 : ℕ) : ℤ) ∣ (c : ℤ) ^ 2 := by
  sorry

/-- both runs long: the two end relations with a common multiplier (PROOF §5.2, first display) -/
theorem long_ends {b n u v a c : ℕ} (hb : 10 ^ (10 ^ 9) + 1 ≤ b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * Tsc (b - 1) ^ 37) :
    ∃ q U V : ℤ, 1 ≤ q ∧ q ≤ Tsc (b - 1) ^ 530 ∧ U ≠ 0 ∧ |U| ≤ Tsc (b - 1) ^ 454 ∧
      V ≠ 0 ∧ |V| ≤ Tsc (b - 1) ^ 454 ∧
      ((b - 1 : ℕ) : ℤ) ∣ q * (a : ℤ) ^ 3 - U ∧ ((b - 1 : ℕ) : ℤ) ∣ q * (c : ℤ) ^ 3 - V := by
  sorry

/-- both runs long: one multiplier for the four monomials (PROOF §5.2, `Lift.allFour` and the
ledger) -/
theorem long_common {b n u v a c : ℕ} (hb : 10 ^ (10 ^ 9) + 1 ≤ b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * Tsc (b - 1) ^ 37) :
    ∃ D r₀ r₁ r₂ r₃ : ℤ, 1 ≤ D ∧ D ≤ Tsc (b - 1) ^ 4624 ∧
      |r₀| ≤ Tsc (b - 1) ^ 4548 ∧ |r₁| ≤ Tsc (b - 1) ^ 4548 ∧
      |r₂| ≤ Tsc (b - 1) ^ 4548 ∧ |r₃| ≤ Tsc (b - 1) ^ 4548 ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * (a : ℤ) ^ 3 - r₀ ∧ ((b - 1 : ℕ) : ℤ) ∣ D * ((a : ℤ) ^ 2 * c) - r₁ ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * ((a : ℤ) * (c : ℤ) ^ 2) - r₂ ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * (c : ℤ) ^ 3 - r₃ := by
  sorry

/-- **the long case** -/
theorem long_case {b n u v a c : ℕ} (hb : 10 ^ (10 ^ 9) + 1 ≤ b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * Tsc (b - 1) ^ 37) : False := by
  sorry

end F12B
