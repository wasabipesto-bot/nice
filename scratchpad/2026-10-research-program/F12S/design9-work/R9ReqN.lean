import R8Defs
/-! design-9 probe: the requested type of `master_alias` typechecks (statement only). -/
namespace F12S.R8.Probe9
open Real Finset F12S F12S.R6 F12S.R8
theorem master_alias {m x : ℕ} (hm : 16000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hg : 1 ≤ gN m x)
    (hL : Long (m + 1) x) {a : ℝ} (ha : 0 < a) (ha2 : 1 / ((m : ℝ) + 1) ≤ 1 / 2 - a)
    {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hw1 : w + h < 1)
    (harc : w + h < (gN m x : ℝ) * (1 / 10 - 5 / 16000000)) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧ ∃ k₀ : ℤ,
      let g : ℝ := gN m x
      let T : ℕ := ((m + 9) / 10 - 5) / 2
      let X : ℝ := (x : ℝ) ^ 3
      let F : ℝ → ℝ := fun γ => ‖(1 / ((T : ℂ) ^ 2)) * ∑ v ∈ Finset.Ioo (-(T : ℤ)) T,
          (((T : ℤ) - |v| : ℤ) : ℂ) *
            Complex.exp (2 * π * Complex.I * (γ * ((v : ℝ) * ((v : ℝ) - 1) / 2) + γ * (k₀ + 1 / (m : ℝ)) * v))‖
      w * a ^ 2 / g ≤
        (∑' s : ℤ, if s = 0 then 0 else w * Hs a (s / g) * Hs a (-(s / g)) / g * F (s / g * X)) +
        ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
          ∑' s : ℤ,
            |coef w h ij.2| * Hs a (ij.2 * R / m + s / g) * Hs a (ij.1 - (ij.2 * R / m + s / g)) / g *
              F ((ij.2 * R / m + s / g + ij.1 / m) * X) := by
  sorry
end F12S.R8.Probe9
