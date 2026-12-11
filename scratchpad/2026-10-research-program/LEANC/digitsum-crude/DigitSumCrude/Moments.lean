import DigitSumCrude.Unimodal

/-!
# Moments of `U_N` and the lower bound near the centre (BLUEPRINT §3.15, D6.4, D6.5)

The moments are real sums: `z(x) = 2x − N(b − 1)` is written `2 * (x : ℝ) - N * ((b : ℝ) - 1)`.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- D6.4, second moment -/
theorem U_var {b : ℕ} (hb : 0 < b) (N : ℕ) :
    ∑ x ∈ Icc 0 (N * ((b : ℤ) - 1)), U b N x * (2 * (x : ℝ) - N * ((b : ℝ) - 1)) ^ 2
      = N * ((b : ℝ) ^ 2 - 1) / 3 := sorry

/-- D6.4, fourth moment -/
theorem U_fourth {b : ℕ} (hb : 2 ≤ b) (N : ℕ) :
    ∑ x ∈ Icc 0 (N * ((b : ℤ) - 1)), U b N x * (2 * (x : ℝ) - N * ((b : ℝ) - 1)) ^ 4
      ≤ (N : ℝ) ^ 2 * ((b : ℝ) ^ 2 - 1) ^ 2 / 3 := sorry

/-- D6.5: `U_N ≥ 1/(48bR)` within `bR/4` of the centre, `R = ⌊√N⌋` -/
theorem U_lower {b N : ℕ} (hb : 2 ≤ b) (hR : 1 ≤ N.sqrt) (x : ℤ)
    (hx : 4 * |2 * x - N * ((b : ℤ) - 1)| ≤ (b : ℤ) * N.sqrt) :
    1 / (48 * (b : ℝ) * N.sqrt) ≤ U b N x := sorry

end DigitSum
