import R12C0Cube

/-! Check file of leg L3 (`R12C0Cube`): the frozen statement of C0 restated (copied from the sketch), and the
axioms. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {m : ℕ} (hm : 2 ≤ m) {X c₁ η : ℤ} (c₀ : ℝ) (hη : η = 1 ∨ η = -1) {T : ℕ} (hT : 1 ≤ T)
    (k₀ : ℤ) {h r : ℕ} {A : ℤ} (hr : 1 ≤ r) (hA : Int.gcd A r = 1) (hrel : (h : ℤ) * X * r = A * m)
    (hlin : (m : ℤ) ∣ h * c₁ * r) :
    let ηr : ℝ := if r % 2 = 0 then 1 / 2 else 0
    let θ : ℝ := |(A : ℝ) / m + ηr - round ((A : ℝ) / m + ηr)|
    let U : ℂ := Ucub m (Fq m X c₁ η c₀) T k₀ h
    ‖U‖ ≤ (1 + (r : ℝ) ^ 2 / (4 * (T : ℝ) ^ 2)) / √(r : ℝ) ∧
    (T ≤ r → ‖U‖ ≤ √(r : ℝ) / T) ∧
    (0 < θ → ‖U‖ ≤ (r : ℝ) ^ (3 / 2 : ℝ) / ((T : ℝ) ^ 2 * Real.sin (π * θ) ^ 2)) ∧
    ‖U‖ ≤ 1 / √(r : ℝ) * ∑ j ∈ Finset.range r, DT T (((η : ℝ) * A / m + ηr + j) / r) :=
  cube_bounds hm c₀ hη hT k₀ hr hA hrel hlin

#print axioms cube_bounds

end F12S.R12
