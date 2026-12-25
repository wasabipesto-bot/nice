import R11E6Top

/-! Leg L20 check: `top_ends8` against its frozen statement (copied from `sketch/round11/`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example {P : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) : TopEnds8 P :=
  top_ends8 hP hP2

end F12S.R11

#print axioms F12S.R11.top_ends8
