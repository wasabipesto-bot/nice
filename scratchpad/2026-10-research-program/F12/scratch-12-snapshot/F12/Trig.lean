import F12.Defs

/-!
# The minorant polynomial (BLUEPRINT-F12 §3.1, departure D-2)

`Ψ(θ) = c₀ + 2 Σ_{h=1}^{2b-2} c_h cos(2πhθ)` with `c_h = ((2b - h) + sin(πh/b)/sin(π/b))/(4b²) ≥ 0`
satisfies `4b² Ψ(θ) (1 - cos 2πθ)(cos 2πθ - cos(π/b)) = (1 - cos 4πbθ)(1 - cos(π/b))`, hence
`Ψ(θ) ≤ 0` when `cos 2πθ < cos(π/b)`, i.e. when `‖θ‖ > 1/(2b)`.  It replaces the periodised
`sinc²(2z)/(1 - 4z²)` of XII5 Lemma 3 and needs no Poisson summation.
-/

namespace F12

open Finset Real

/-- Fejér telescoping: `(N + 2 Σ_{h=1}^{N-1} (N - h) cos(hx)) (1 - cos x) = 1 - cos(Nx)`. -/
theorem fejer_tel (N : ℕ) (x : ℝ) :
    ((N : ℝ) + 2 * ∑ h ∈ Icc 1 (N - 1), ((N : ℝ) - h) * cos (h * x)) * (1 - cos x)
      = 1 - cos (N * x) := by
  sorry

/-- Conjugate telescoping:
`2 Σ_{h=1}^{N-1} sin(hy) cos(hx) (cos x - cos y) = sin((N-1)y) cos(Nx) - sin(Ny) cos((N-1)x) + sin y`. -/
theorem conj_tel (N : ℕ) (hN : 1 ≤ N) (x y : ℝ) :
    (2 * ∑ h ∈ Icc 1 (N - 1), sin (h * y) * cos (h * x)) * (cos x - cos y)
      = sin (((N : ℝ) - 1) * y) * cos (N * x) - sin (N * y) * cos (((N : ℝ) - 1) * x) + sin y := by
  sorry

/-- `|sin(t α)| ≤ t sin α` for a natural `t` and `0 ≤ α ≤ π`. -/
theorem abs_sin_nat_mul_le (t : ℕ) {α : ℝ} (h0 : 0 ≤ α) (h1 : α ≤ π) :
    |sin (t * α)| ≤ t * sin α := by
  sorry

theorem ct_nonneg {b h : ℕ} (hb : 2 ≤ b) (hh : h ≤ 2 * b) : 0 ≤ ct b h := by
  sorry

theorem ct_zero {b : ℕ} (hb : 2 ≤ b) : ct b 0 = 1 / (2 * (b : ℝ)) := by
  sorry

/-- the resonant coefficient is exactly `(b + 2)/(4b²)` -/
theorem ct_res {b : ℕ} (hb : 2 ≤ b) : ct b (b - 1) = ((b : ℝ) + 2) / (4 * (b : ℝ) ^ 2) := by
  sorry

theorem ct_top {b : ℕ} (hb : 2 ≤ b) : ct b (2 * b - 2) ≤ 3 / (b : ℝ) ^ 4 := by
  sorry

theorem Psi_zero {b : ℕ} (hb : 2 ≤ b) : Psi b 0 = 1 := by
  sorry

/-- the closed form of `Ψ`, multiplied out -/
theorem Psi_closed {b : ℕ} (hb : 2 ≤ b) (θ : ℝ) :
    4 * (b : ℝ) ^ 2 * Psi b θ * (1 - cos (2 * π * θ)) * (cos (2 * π * θ) - cos (π / b))
      = (1 - cos (4 * π * b * θ)) * (1 - cos (π / b)) := by
  sorry

/-- **the minorant property** -/
theorem Psi_nonpos {b : ℕ} (hb : 2 ≤ b) {θ : ℝ} (h : cos (2 * π * θ) < cos (π / b)) :
    Psi b θ ≤ 0 := by
  sorry

/-- `cos t < cos(π/b)` for `π/b < t < 2π - π/b` -/
theorem cos_lt_of_mem {b : ℕ} (hb : 2 ≤ b) {t : ℝ} (h1 : π / b < t) (h2 : t < 2 * π - π / b) :
    cos t < cos (π / b) := by
  sorry

/-- an integer not divisible by `b` gives a point where `Ψ ≤ 0` -/
theorem cos_lt_of_not_dvd {b : ℕ} (hb : 2 ≤ b) {d : ℤ} (hd : ¬ (b : ℤ) ∣ d) :
    cos (2 * π * ((d : ℝ) / b)) < cos (π / b) := by
  sorry

/-- a phase whose digit is not `y` gives a point where `Ψ ≤ 0` -/
theorem cos_lt_of_digit_ne {b y : ℕ} {φ : ℝ} (hb : 2 ≤ b) (hy : y < b)
    (hint : ∀ z : ℤ, (b : ℝ) * φ ≠ z) (hne : ⌊(b : ℝ) * Int.fract φ⌋₊ ≠ y) :
    cos (2 * π * (φ - ((y : ℝ) + 1 / 2) / b)) < cos (π / b) := by
  sorry

end F12
