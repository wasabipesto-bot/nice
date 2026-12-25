import R11W1Tab

/-! Leg L2 check: W1 `wtab_bound` against its frozen statement (`sketch/round11/R11Layer.lean`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example : ∀ {P : ℕ} (hP2 : 2000000 ≤ P) {j : ℕ} (hj1 : 1 ≤ j) (hj : j ≤ 15),
    2 * Fmin ((j : ℝ) * P / (8 * (P : ℝ) + 1)) ≤ ((wtab j : ℚ) : ℝ) :=
  @wtab_bound

end F12S.R11

#print axioms F12S.R11.wtab_bound
