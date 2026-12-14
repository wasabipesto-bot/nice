import F12B.Fourier

/-!
# F12B.Drift: the drift estimate on the classes modulo `2r` (PROOF §3.2; CHECK-C §1(e), G5)
-/

namespace F12B

open Finset WeylTop

/-- a sum over `0 ≤ k < N` split into the residue classes modulo `q` -/
theorem sum_range_classes (q N : ℕ) (hq : 1 ≤ q) (F : ℕ → ℂ) :
    ∑ k ∈ range N, F k = ∑ ρ ∈ range q, ∑ i ∈ range ((N + q - 1 - ρ) / q), F (ρ + q * i) := by
  sorry

/-- along a class modulo `2r` the cube phase numerator moves by `-2 r i X m` up to `m² r ℤ` -/
theorem qY_class (m : ℕ) (X U α β : ℤ) (r k₀ i : ℕ) :
    ∃ w : ℤ, qY m X U α β (k₀ + 2 * r * i)
      = qY m X U α β k₀ - (m : ℤ) * (2 * r * i * X) + (m : ℤ) ^ 2 * (r * w) := by
  sorry

/-- **the drift bound**: if `r ν = p m` and `e₀ ≡ 2 p X (mod m)`, `0 < 2|e₀| ≤ m`, then
`|Σ_k e(ν Y(k)/m³)| ≤ r m / |e₀|` -/
theorem drift_bound {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (ν r p e₀ : ℤ) (hr : 1 ≤ r)
    (hrep : r * ν = p * m) (he : (m : ℤ) ∣ 2 * p * X - e₀) (he0 : e₀ ≠ 0) (he1 : 2 * |e₀| ≤ m) :
    ‖∑ i ∈ range N, ee ((ν : ℝ) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3)‖ * |(e₀ : ℝ)|
      ≤ r * m := by
  sorry

end F12B
