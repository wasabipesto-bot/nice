import DigitSumCore.Uniform

/-!
# `U_N` is symmetric and unimodal; total variation (BLUEPRINT §3.15, D6.1, D6.2)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- D6.1, symmetry -/
theorem U_symm {b : ℕ} (hb : 0 < b) (N : ℕ) (x : ℤ) :
    U b N (N * ((b : ℤ) - 1) - x) = U b N x := sorry

/-- D6.1, unimodality -/
theorem U_unimodal {b : ℕ} (hb : 0 < b) (N : ℕ) {x y : ℤ}
    (h : |2 * x - N * ((b : ℤ) - 1)| ≤ |2 * y - N * ((b : ℤ) - 1)|) : U b N y ≤ U b N x := sorry

/-- D6.2, total variation -/
theorem U_tv {b : ℕ} (hb : 0 < b) (N : ℕ) (m : ℝ) (hm : ∀ x, U b N x ≤ m) :
    ∑ x ∈ Icc (-1) (N * ((b : ℤ) - 1)), |U b N (x + 1) - U b N x| ≤ 2 * m := sorry

end DigitSum
