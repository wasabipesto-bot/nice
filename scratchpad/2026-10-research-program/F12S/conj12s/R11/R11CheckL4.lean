import R11Y2Gauss

/-! Leg L4 check: Y2 `gauss_gen` against its frozen statement (`sketch/round11/R11Layer.lean`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example : ∀ {m T : ℕ} (hm : 2 ≤ m) (hT : 1 ≤ T) (F : ℤ → ℝ) (X : ℤ) (β γ : ℝ)
    (hF : ∀ k : ℤ, F k = (X : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) + β * k + γ) (k₀ h : ℤ),
    let r : ℕ := m / Nat.gcd m (h * X).natAbs
    (T ≤ r → ‖Ugen m F T k₀ h‖ ≤ √(r : ℝ) / T) ∧
    (r = 1 → ‖Ugen m F T k₀ h‖ = DT T ((h : ℝ) * β / m)) :=
  @gauss_gen

end F12S.R11

#print axioms F12S.R11.gauss_gen
