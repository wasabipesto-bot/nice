import R11C3Arc

/-! Round 11, leg L11 (C3), builder 4: the frozen statement of `arc_hit` (copied from
`F12S/sketch/round11/R11Layer.lean`), closed by the leg's theorem, and the axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example {P ys : ℕ} (hP : 0 < P) (hys : Odd ys) {εs : ℤ} (hεs : εs = 1 ∨ εs = -1) :
    let c₁ : ℤ := arcC P ys εs
    let ρ : ℤ := arcRho P ys εs
    let σ : ℤ := arcSig P ys εs
    0 ≤ ρ ∧ ρ < 4 ∧ 1 ≤ σ ∧ σ ≤ 2 * (P : ℤ) - 1 ∧
      (∀ a : ℤ, square (8 * P) (2 * ys) εs a =
        4 * ((c₁ + a * (ys : ℤ) ^ 2) % (2 * (P : ℤ))) + ρ +
          if σ ≤ (c₁ + a * (ys : ℤ) ^ 2) % (2 * (P : ℤ)) then 1 else 0) ∧
      ∀ (y : ℕ) (h v₀ k₀ C₀ n a : ℤ), 2 * (y : ℤ) ^ 3 = 4 * (P : ℤ) * h + v₀ →
        let k : ℤ := k₀ + 2 * n
        let Qv : ℤ := (y : ℤ) ^ 3 * (k * (k - 1)) + h * n + C₀
        let δ : ℤ := 8 * (P : ℤ) * (y : ℤ) ^ 3 * k₀ + (y : ℤ) ^ 3 - 8 * (P : ℤ) ^ 2 * (ρ + 1) + 4 * (P : ℤ) * σ -
          32 * (P : ℤ) ^ 2 * C₀ + 8 * (P : ℤ) * v₀ * n
        let z : ℤ := Qv % (2 * (P : ℤ))
        let zt : ℤ := z + if σ ≤ z then 0 else 2 * (P : ℤ)
        |δ| ≤ 16 * (P : ℤ) ^ 2 → 16 * (P : ℤ) ≤ 4 * (P : ℤ) * (zt - σ) + δ →
        4 * (P : ℤ) * (zt - σ) + δ ≤ 8 * (P : ℤ) ^ 2 - 16 * (P : ℤ) →
        (Qv - c₁ - a * (ys : ℤ) ^ 2) % (2 * (P : ℤ)) = 0 →
        digit (8 * P) (phase (8 * P) (2 * y) k / ((8 * P : ℕ) : ℝ)) = square (8 * P) (2 * ys) εs a :=
  arc_hit hP hys hεs

end F12S.R11

#print axioms F12S.R11.arc_hit
