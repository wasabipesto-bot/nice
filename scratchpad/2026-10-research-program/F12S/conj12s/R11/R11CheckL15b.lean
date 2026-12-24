import R11OddEnds

/-! Leg L15b check: `odd_ends8` against its frozen statement (`sketch/round11/R11Eight.lean`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example : ∀ {P : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P), OddEnds8 P :=
  @odd_ends8

end F12S.R11

#print axioms F12S.R11.odd_ends8
