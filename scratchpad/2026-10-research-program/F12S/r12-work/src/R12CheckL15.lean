import R12C7Pairs

/-! Check file of leg L15 (`R12C7Pairs`): the frozen statement of C7 restated (copied from the sketch), and the
axioms. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi)
    (h8 : d = 8 → c₁ = 0 ∧ η = 1 ∧ c₀ = (X : ℝ) / (m : ℝ) ^ 2) :
    ∃ (q : ℕ) (H t : ℤ), (q : ℤ) * Z = (m : ℤ) * H + t ∧ Int.gcd H q = 1 ∧ (q, t.natAbs) ∈ Tab d :=
  pairs hT h8

#print axioms pairs

end F12S.R12
