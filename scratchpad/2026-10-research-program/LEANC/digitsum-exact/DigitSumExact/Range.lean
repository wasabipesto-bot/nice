import DigitSumExact.Params

/-!
# The range conditions of Theorem C (BLUEPRINT §3.16 `Range`, §6.2 N33; PROOF §10.1, §10.2)

`range_alpha` takes `a' ≤ log₂ w` (which is what §10.2 uses: `a' ≤ 1.4427·ln w`) instead of
`a' ≤ log₂ b`; it follows from `a' ≤ log₂ b` and `b ≤ w` in Theorem C, and from `2^{a'} ≤ w` in the
Remark (`theoremC_large`). `last_term_le` is the last step of §10.1 (both cases); it is not named in
the blueprint.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- §10.2: when `w ≥ b` (so `A = log_b w`), `W_low ≤ w` and `λ = (C + 1)D/√w ≤ 10⁻³` (κ₀ = 1) -/
theorem range_alpha {d b a' w : ℕ} {A C : ℝ} (hd : 2 ≤ d) (hb : B0 d ≤ b)
    (ha : (a' : ℝ) ≤ Real.logb 2 w) (hbw : b ≤ w) (hA : A = max 1 (Real.logb b w))
    (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w)) :
    (params d b a' 1 A).Wlow ≤ w ∧ (C + 1) * (params d b a' 1 A).D / Real.sqrt w ≤ 1 / 1000 := sorry

/-- §10.1, both cases: `1.48·b^{−1.2A−1/2}w^{1.1535} ≤ 1.48·b^{−1/2}w^{−0.0465}` for
`A = max(1, log_b w)` -/
theorem last_term_le {b w : ℕ} {A : ℝ} (hb : 2 ≤ b) (hw : 1 ≤ w) (hA : A = max 1 (Real.logb b w)) :
    1.48 * (b : ℝ) ^ (-1.2 * A - 1 / 2) * (w : ℝ) ^ (1.1535 : ℝ)
      ≤ 1.48 * (b : ℝ) ^ (-(1 / 2 : ℝ)) * (w : ℝ) ^ (-0.0465 : ℝ) := sorry

end DigitSum
