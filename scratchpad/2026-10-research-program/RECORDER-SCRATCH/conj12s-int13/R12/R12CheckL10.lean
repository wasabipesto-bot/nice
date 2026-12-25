import R12C4bGrid

/-! Check file of leg L10 (`R12C4bGrid`): the frozen statement of C4b restated (copied from the sketch), and the
axioms. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi) :
    ∃ k₀ : ℤ, (1 / 2 : ℝ) ≤ ∑ j ∈ Finset.Icc 1 (2 * Kgrid d - 1),
        2 * Fmin (((j * (m / Kgrid d) : ℕ) : ℝ) / ((m : ℝ) + 1)) *
          ‖Ucub m (Fq m X c₁ η c₀) (T39 m) k₀ ((j * (m / Kgrid d) : ℕ) : ℤ)‖
      + 13 / 10000 * (2 * ((m : ℝ) + 1) / (T39 m : ℝ)) + 8 / ((m : ℝ) + 1) ^ 3 :=
  grid_cert hT

#print axioms grid_cert

end F12S.R12
