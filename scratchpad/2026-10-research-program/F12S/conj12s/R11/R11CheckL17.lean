import R11E2Rel

/-! Leg L17 check: `rel_of_ineq` against its frozen statement (copied from `sketch/round11/`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example {P : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) {Z : ℤ} (hZ : ¬ (P : ℤ) ∣ Z) {err : ℝ}
    (herr : err ≤ 127 / 1000) (h7 : Ineq7 P err Z) :
    ∃ (Q : ℕ) (h t : ℤ), 1 ≤ Q ∧ Q ≤ 9 ∧ Q ≠ 8 ∧ (err ≤ 95 / 1000 → Q ≤ 7) ∧ Int.gcd h Q = 1 ∧ t ≠ 0 ∧
      |t| ≤ 17 ∧ (Even Q → |t| ≠ 16) ∧ (Q : ℤ) * Z = 8 * P * h + t :=
  rel_of_ineq hP hP2 hZ herr h7

end F12S.R11

#print axioms F12S.R11.rel_of_ineq
