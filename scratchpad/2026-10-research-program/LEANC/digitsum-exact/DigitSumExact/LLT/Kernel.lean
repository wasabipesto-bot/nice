import DigitSumCore.Uniform
import DigitSumExact.Defs

/-!
# The kernel 𝒟 and `U_N` as an integral (BLUEPRINT §3.16 `LLT.Kernel`, D8; PROOF Lemma 8.1 (a), (b))

`Defs` is imported for `cen` (c_N); BLUEPRINT §1.3 lists only `Core.Uniform`.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- `𝒟(θ) = sin(πbθ)/(b·sin(πθ))`, `𝒟(0) = 1` -/
noncomputable def Dker (b : ℕ) (θ : ℝ) : ℝ :=
  if θ = 0 then 1 else Real.sin (Real.pi * b * θ) / (b * Real.sin (Real.pi * θ))

/-- 8.1 (a): `φ₁(−θ) = e(θ(b − 1)/2)·𝒟(θ)` for `|θ| ≤ 1/2` -/
theorem phi_eq_Dker {b : ℕ} (hb : 0 < b) {θ : ℝ} (hθ : |θ| ≤ 1 / 2) :
    phi b (-θ) = ee (θ * ((b : ℝ) - 1) / 2) * (Dker b θ : ℂ) := sorry

/-- 8.1 (a): `U_N(x) = ∫_{−1/2}^{1/2} 𝒟(θ)^N cos(2πθ(x − c_N)) dθ` -/
theorem U_eq_integral {b : ℕ} (hb : 2 ≤ b) (N : ℕ) (x : ℤ) :
    U b N x = ∫ θ in (-1 / 2 : ℝ)..(1 / 2),
      Dker b θ ^ N * Real.cos (2 * Real.pi * θ * ((x : ℝ) - cen b N)) := sorry

/-- 8.1 (b), D8 (U): `0 < 𝒟(θ) ≤ exp(−(π²/6)(b² − 1)θ²)` for `0 < |θ| < 1/b` -/
theorem Dker_le {b : ℕ} (hb : 2 ≤ b) {θ : ℝ} (h0 : 0 < |θ|) (h1 : |θ| < 1 / b) :
    0 < Dker b θ ∧ Dker b θ ≤ Real.exp (-(Real.pi ^ 2 / 6) * ((b : ℝ) ^ 2 - 1) * θ ^ 2) := sorry

/-- 8.1 (b), D8 (L): `𝒟(θ) ≥ exp(−(π²/6)(b² − 1)θ² − (π⁴/135)(bθ)⁴)` for `|θ| ≤ 1/(2b)` -/
theorem Dker_ge {b : ℕ} (hb : 2 ≤ b) {θ : ℝ} (h1 : |θ| ≤ 1 / (2 * b)) :
    Real.exp (-(Real.pi ^ 2 / 6) * ((b : ℝ) ^ 2 - 1) * θ ^ 2 - (Real.pi ^ 4 / 135) * ((b : ℝ) * θ) ^ 4)
      ≤ Dker b θ := sorry

end DigitSum
