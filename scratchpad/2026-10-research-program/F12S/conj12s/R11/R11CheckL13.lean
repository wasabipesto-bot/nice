import R11O1Class

/-! Leg L13 check: O1 `odd_class8` against its frozen statement (`sketch/round11/R11Eight.lean`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example : ∀ {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P) (hod : ¬ Even x)
    (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)),
    (∃ (q : ℕ) (A τ : ℤ), Odd q ∧ q ≤ 15 ∧ Odd A ∧ Int.gcd A q = 1 ∧ Odd τ ∧ |τ| ≤ 300 ∧
        (q : ℤ) * (x : ℤ) ^ 3 = 4 * P * A + τ) ∨
    (∃ A τ : ℤ, Odd τ ∧ |τ| ≤ 300 ∧ (x : ℤ) ^ 3 = 8 * P * A + τ) :=
  @odd_class8

end F12S.R11

#print axioms F12S.R11.odd_class8
