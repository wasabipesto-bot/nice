import R11C5Spec

/-! Leg L24 check: `special_digits` against its frozen statement (copied from `sketch/round11/`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx : x = 4 * P + 2 ∨ x = 4 * P - 2) :
    ¬ JGe (8 * P + 1) x (E8 P) ∧ ¬ KGe (8 * P + 1) x (E8 P) :=
  special_digits hP hP2 hx

end F12S.R11

#print axioms F12S.R11.special_digits
