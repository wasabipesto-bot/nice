import R11O2CaseI

/-! Leg L14 check: O2 `odd_caseI8` against its frozen statement (`sketch/round11/R11Eight.lean`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example : ∀ {P x q : ℕ} {A τ : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P)
    (hod : ¬ Even x) (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) (hq : Odd q) (hq15 : q ≤ 15)
    (hA : Odd A) (hco : Int.gcd A q = 1) (hτ : Odd τ) (hτ1 : |τ| ≤ 300)
    (hrel : (q : ℤ) * (x : ℤ) ^ 3 = 4 * P * A + τ), False :=
  @odd_caseI8

end F12S.R11

#print axioms F12S.R11.odd_caseI8
