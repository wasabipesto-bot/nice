import R12C4Even

/-! Check file of leg L9 (`R12C4Even`): the frozen statement of C4 restated (copied from the sketch), and the
axioms. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi) (k₀ : ℤ) {h : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hgrid : ¬ (m / Kgrid d) ∣ h) :
    ‖Ucub m (Fq m X c₁ η c₀) (T39 m) k₀ h‖ < 13 / 10000 :=
  even_small hT k₀ hh1 hh2 hgrid

#print axioms even_small

end F12S.R12
