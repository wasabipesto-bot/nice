import R11E1Ineq

/-! Leg L16 check: `end_ineq` against its frozen statement (copied from `sketch/round11/`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P) (hev : Even x)
    (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) :
    ¬ P ∣ x ∧ Ineq7 P (127 / 1000) (((x / 2 : ℕ) : ℤ) ^ 3) :=
  end_ineq hP hP2 hx1 hxm hev hend

end F12S.R11

#print axioms F12S.R11.end_ineq
