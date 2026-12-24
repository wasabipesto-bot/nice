import R11M1Quad

/-! Leg L6 check: M1b `mid_quad` against its frozen statement (`sketch/round11/R11Layer.lean`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example : ∀ {m a c u v : ℕ} (hu : 1 ≤ u) (hv : 1 ≤ v) (hae : Even a) (hce : Even c),
    (∃ (c₁ : ℤ) (γ : ℝ), ∀ k : ℤ, Fcut m a c u v v k =
        (X1 a c : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) + (-(X1 a c : ℝ) / m + 8 * (c₁ : ℝ)) * k + γ) ∧
    (∃ (c₁ : ℤ) (γ : ℝ), ∀ k : ℤ, Fcut m a c u v (cut7 u v) k =
        (X7 a c : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) + (-(X7 a c : ℝ) / m + 8 * (c₁ : ℝ)) * k + γ) :=
  @mid_quad

end F12S.R11

#print axioms F12S.R11.mid_quad
