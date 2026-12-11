import DigitSumExact.LLT.Kernel

/-!
# The Gaussian integrals and T₁, T₂, T₃ (BLUEPRINT §3.16 `LLT.Integrals`, §6.2 N20–N23;
PROOF Lemma 8.1 (c)–(e), A5)

`aN b N = π²N(b² − 1)/6 = 2π²σ_N²`, `θ₀ = 1/(2b)`. The forms of `T1_le`, `T2_le`, `T3_le` are X0's
(the blueprint gives them by reference to 8.1 (c)–(e)); the runner of X1 may restate them (no final
statement depends on their form).
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial MeasureTheory

namespace DigitSum

/-- `a = π²N(b² − 1)/6` -/
noncomputable def aN (b N : ℕ) : ℝ := Real.pi ^ 2 * N * ((b : ℝ) ^ 2 - 1) / 6

/-- A5: `∫_ℝ e^{−aθ²} cos(2πθy) dθ = √(π/a)·e^{−π²y²/a}` -/
theorem gauss_cos {a : ℝ} (ha : 0 < a) (y : ℝ) :
    ∫ θ : ℝ, Real.exp (-a * θ ^ 2) * Real.cos (2 * Real.pi * θ * y)
      = Real.sqrt (Real.pi / a) * Real.exp (-Real.pi ^ 2 * y ^ 2 / a) := sorry

/-- A5: `∫_ℝ θ⁴ e^{−aθ²} dθ = (3/4)√π·a^{−5/2}` -/
theorem gauss_fourth {a : ℝ} (ha : 0 < a) :
    ∫ θ : ℝ, θ ^ 4 * Real.exp (-a * θ ^ 2) = (3 / 4) * Real.sqrt Real.pi * a ^ (-(5 / 2 : ℝ)) := sorry

/-- 8.1 (c): `σ_N√(2π)·T₁ ≤ 0.2001/N`, `T₁ = ∫_{|θ|≤θ₀} |𝒟^N − e^{−aθ²}|` -/
theorem T1_le {b N : ℕ} (hb : 64 ≤ b) (hN : 4 ≤ N) :
    Real.sqrt (sig2 b N) * Real.sqrt (2 * Real.pi) *
      ∫ θ in (-(1 / (2 * (b : ℝ))))..(1 / (2 * (b : ℝ))),
        |Dker b θ ^ N - Real.exp (-aN b N * θ ^ 2)| ≤ 0.2001 / N := sorry

/-- 8.1 (d): `σ_N√(2π)·T₂ ≤ 0.7237√N·(e^{−0.4111N} + 2^{1−N}/(N − 1))`,
`T₂ = ∫_{θ₀<|θ|≤1/2} |𝒟|^N` -/
theorem T2_le {b N : ℕ} (hb : 64 ≤ b) (hN : 4 ≤ N) :
    Real.sqrt (sig2 b N) * Real.sqrt (2 * Real.pi) *
      ((∫ θ in (-1 / 2 : ℝ)..(-(1 / (2 * (b : ℝ)))), |Dker b θ| ^ N)
        + ∫ θ in (1 / (2 * (b : ℝ)))..(1 / 2), |Dker b θ| ^ N)
      ≤ 0.7237 * Real.sqrt N * (Real.exp (-0.4111 * N) + 2 ^ (1 - (N : ℤ)) / (N - 1)) := sorry

/-- 8.1 (e): `σ_N√(2π)·T₃ ≤ e^{−0.4111N}`, `T₃ = ∫_{|θ|>θ₀} e^{−aθ²} = 2∫_{θ₀}^∞ e^{−aθ²}` -/
theorem T3_le {b N : ℕ} (hb : 64 ≤ b) (hN : 4 ≤ N) :
    Real.sqrt (sig2 b N) * Real.sqrt (2 * Real.pi) *
      (2 * ∫ θ in Set.Ioi (1 / (2 * (b : ℝ))), Real.exp (-aN b N * θ ^ 2))
      ≤ Real.exp (-0.4111 * N) := sorry

end DigitSum
