import DigitSumCrude.Moments
import DigitSumCrude.MaxLip

/-!
# The flatness pair `(Lo, Hi)` for `core_B` (BLUEPRINT §3.15, D6.7)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- D6.7 -/
theorem U_flat {b N : ℕ} (D : ℕ) (s : ℤ) (hb : 10 ≤ b) (hR : 3 ≤ N.sqrt)
    (hN : 8 * b * N ≤ 2 ^ (N / 2))
    (hwin : ∀ v : ℤ, 0 ≤ v → v ≤ 2 * D * ((b : ℤ) - 1) →
      4 * |2 * (s - v) - N * ((b : ℤ) - 1)| ≤ (b : ℤ) * N.sqrt) :
    ∃ Lo Hi : ℝ, 1 / (48 * (b : ℝ) * N.sqrt) ≤ Lo ∧ (Hi - Lo) / Lo ≤ 292032 * D / N.sqrt ∧
      ∀ v : ℤ, 0 ≤ v → v ≤ 2 * D * ((b : ℤ) - 1) → Lo ≤ U b N (s - v) ∧ U b N (s - v) ≤ Hi :=
  sorry

end DigitSum
