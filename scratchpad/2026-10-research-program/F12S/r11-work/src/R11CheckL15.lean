import R11O3CaseII

/-! Leg L15 check: O3 `odd_caseII8` against its frozen statement (`sketch/round11/R11Eight.lean`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example : ∀ {P x : ℕ} {A τ : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P)
    (hod : ¬ Even x) (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) (hτ : Odd τ) (hτ1 : |τ| ≤ 300)
    (hrel : (x : ℤ) ^ 3 = 8 * P * A + τ), False :=
  @odd_caseII8

end F12S.R11

#print axioms F12S.R11.odd_caseII8
