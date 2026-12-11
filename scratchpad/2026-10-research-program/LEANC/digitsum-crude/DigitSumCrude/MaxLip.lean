import DigitSumCrude.Unimodal
import DigitSumCore.Phi

/-!
# The maximum of `U_N` and its Lipschitz bound (BLUEPRINT §3.15, D6.6, D6.3)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- D6.6 -/
theorem U_le {b N R : ℕ} (hb : 10 ≤ b) (hR : 1 ≤ R) (hRN : R ^ 2 ≤ N) (hN : 4 * b * N ≤ 2 ^ N)
    (x : ℤ) : U b N x ≤ 13 / ((b : ℝ) * R) := sorry

/-- D6.3 -/
theorem U_lip {b : ℕ} (hb : 0 < b) (N₁ N₂ : ℕ) (m₁ m₂ : ℝ) (h₁ : ∀ x, U b N₁ x ≤ m₁)
    (h₂ : ∀ x, U b N₂ x ≤ m₂) (x : ℤ) :
    |U b (N₁ + N₂) (x + 1) - U b (N₁ + N₂) x| ≤ 2 * m₁ * m₂ := sorry

end DigitSum
