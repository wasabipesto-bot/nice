import R11A1Alg

/-! Leg L22 check: A1 `pair_alg` against its frozen statement (`sketch/round11/R11Eight.lean`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example : ∀ {P A C QA QC : ℕ} {hA tA hC tC : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
    (hA1 : 1 ≤ A) (hA4 : A < 4 * P) (hC1 : 1 ≤ C) (hC4 : C < 4 * P) (hAC : A ≠ C)
    (hpar : ¬ (Even A ∧ Even C)) (hEA : EndRel P A QA hA tA) (hEC : EndRel P C QC hC tC)
    (hM7 : MidRel P (3 * (A : ℤ) ^ 2 * (C : ℤ) - 2 * (A : ℤ) ^ 3))
    (hM1 : MidRel P (3 * (A : ℤ) * (C : ℤ) ^ 2 - 2 * (C : ℤ) ^ 3)),
    Odd A ∧ Odd C ∧ (QA = 4 ∨ QC = 4) ∧ (QA = 2 ∨ QA = 4) ∧ (QC = 2 ∨ QC = 4) ∧
      ((|tA| = QA ∧ |tC| = QC) ∨ (|tA| = 3 * QA ∧ |tC| = 3 * QC)) ∧
      ((P : ℤ) ∣ (C : ℤ) - A ∨ (P : ℤ) ∣ (C : ℤ) + A) :=
  @pair_alg

end F12S.R11

#print axioms F12S.R11.pair_alg
