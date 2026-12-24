import R11E3Refl

/-! Leg L18 check: E3 `end_Qodd` against its frozen statement (`sketch/round11/R11Eight.lean`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example : ∀ {P x Q : ℕ} {h t : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P)
    (hev : Even x) (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) (hQo : Odd Q) (hQ9 : Q ≤ 9)
    (ht0 : t ≠ 0) (ht : |t| ≤ 17) (hrel : (Q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 8 * P * h + t), False :=
  @end_Qodd

end F12S.R11

#print axioms F12S.R11.end_Qodd
