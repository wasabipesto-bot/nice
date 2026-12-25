import R12N1aSin

/-! Check file of leg L12 (N1a `w72_le`): the frozen statement, restated and closed by the leg's theorem. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {j : ℕ} (hj1 : 1 ≤ j) (hj : j ≤ 143) :
    min 1 (2 * Fmin ((j : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 j : ℚ) : ℝ) :=
  w72_le hj1 hj

#print axioms w72_le

end F12S.R12
