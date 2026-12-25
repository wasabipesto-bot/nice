import R13N1Rows

/-! Check file of leg N1 (round 13). Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof
from named hypotheses, not a Lean proof of conjecture 12. -/

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

example {i x : ℕ} (hi21 : 21 ≤ i) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ d y, Row39 d x y :=
  F12S.R13.end_rows13 hi21 hx1 hxm hend

example {i d x y : ℕ} (hi21 : 21 ≤ i) (hrow : Row39 d x y) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ (ε A lo hi : ℤ), Tst i (9 * 2 ^ i) d ((x : ℤ) ^ 3) (Zrow d y) x ε A
      ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((9 * 2 ^ i : ℕ) : ℝ) ^ 2) lo hi :=
  F12S.R13.end_tested13 hi21 hrow hx1 hxm hend

#print axioms F12S.R13.end_rows13
#print axioms F12S.R13.end_tested13
