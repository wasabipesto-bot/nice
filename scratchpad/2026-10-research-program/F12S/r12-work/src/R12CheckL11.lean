import R12C5Odd

/-! Check file of leg L11 (`R12C5Odd`): the frozen statement of C5 restated (copied from the sketch), and the
axioms. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi) :
    ∃ (q : ℕ) (H t : ℤ), 1 ≤ q ∧ q ≤ 143 ∧ |t| ≤ 700 ∧ Int.gcd H q = 1 ∧ (q : ℤ) * Z = (m : ℤ) * H + t :=
  odd_rel hT

#print axioms odd_rel

end F12S.R12
