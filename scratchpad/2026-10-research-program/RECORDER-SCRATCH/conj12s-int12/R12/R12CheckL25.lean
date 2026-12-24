import R12F1Rows

/-! Check file of leg L25 (`R12F1Rows`): the frozen statements of F1 and F1b restated (copied from the sketch),
and the axioms. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {i x : ℕ} (hi58 : 58 ≤ i) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ d y, Row39 d x y :=
  end_rows hi58 hx1 hxm hend

example {i d x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ (ε A lo hi : ℤ), Tested i (9 * 2 ^ i) d ((x : ℤ) ^ 3) (Zrow d y) x ε A 0 1
      ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((9 * 2 ^ i : ℕ) : ℝ) ^ 2) lo hi :=
  end_tested hi58 hrow hx1 hxm hend

#print axioms end_rows
#print axioms end_tested

end F12S.R12
