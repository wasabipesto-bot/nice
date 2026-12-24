import R12F3End

/-! Check file of leg L27 (F3 `end_row3`): the frozen statement of `F12S/sketch/round12/R12Final.lean`,
verbatim, closed by the leg's theorem; the axioms. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {i x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row39 9 x y) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    (3 * (y : ℤ) ^ 3) % 512 ∈ Lumen.NineDyadic.ends :=
  end_row3 hi58 hrow hx1 hxm hend

#print axioms F12S.R12.end_row3

end F12S.R12
