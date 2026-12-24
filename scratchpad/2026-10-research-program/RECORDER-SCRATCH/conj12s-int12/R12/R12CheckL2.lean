import R12G3Quad

/-! Check file of leg L2 (`R12G3Quad`): the frozen statement of G3 restated (copied from the sketch), and the
axioms. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {T r : ℕ} (hT : 1 ≤ T) (hr : 1 ≤ r) {A : ℤ} (hA : Int.gcd A r = 1) (β γ : ℝ) (ψ : ℤ → ℝ)
    (hψ : ∀ κ : ℤ, ∃ n : ℤ, ψ κ = (A : ℝ) / r * ((κ : ℝ) * ((κ : ℝ) - 1) / 2) + β * κ + γ + n) :
    let ηr : ℝ := if r % 2 = 0 then 1 / 2 else 0
    let θ : ℝ := |(r : ℝ) * β + ηr - round ((r : ℝ) * β + ηr)|
    let Q : ℂ := ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX (ψ κ)
    ‖Q‖ ≤ (1 + (r : ℝ) ^ 2 / (4 * (T : ℝ) ^ 2)) / √(r : ℝ) ∧
    (T ≤ r → ‖Q‖ ≤ √(r : ℝ) / T) ∧
    (0 < θ → ‖Q‖ ≤ (r : ℝ) ^ (3 / 2 : ℝ) / ((T : ℝ) ^ 2 * Real.sin (π * θ) ^ 2)) ∧
    ‖Q‖ ≤ 1 / √(r : ℝ) * ∑ j ∈ Finset.range r, DT T (β + (ηr + j) / r) :=
  quad_bounds hT hr hA β γ ψ hψ

#print axioms quad_bounds

end F12S.R12
