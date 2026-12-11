import DigitSumExact.Defs
import DigitSumCore.Smooth

/-!
# λ_b (BLUEPRINT §3.16 `Lambda`; PROOF §0.1, Lemma 6.1 (b))
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- `1 ≤ λ_b` -/
theorem one_le_lam {b : ℕ} (hb : 2 ≤ b) : 1 ≤ lam b := sorry

/-- `λ_b ≤ L = log₂ b` -/
theorem lam_le_logb {b : ℕ} (hb : 2 ≤ b) : lam b ≤ Real.logb 2 b := sorry

/-- `λ_b = 1` for a prime power `b` -/
theorem lam_prime_pow {p j : ℕ} (hp : p.Prime) (hj : 1 ≤ j) : lam (p ^ j) = 1 := sorry

/-- Lemma 6.1 (b): `⌈λ_b K⌉` is a stabilisation index for denominators `≤ b^K` -/
theorem stabIndex_lam {b : ℕ} (hb : 2 ≤ b) (K : ℕ) : StabIndex b K ⌈lam b * K⌉₊ := sorry

/-- PROOF §0.3, parenthesis: for a prime power `b`, `D = K₁ + K₂ + a' + ⌈2.2A + m₀/3⌉ + 4` -/
theorem params_D_primePow {b : ℕ} (hb : IsPrimePow b) (d a' κ₀ : ℕ) (A : ℝ) :
    (params d b a' κ₀ A).D = (params d b a' κ₀ A).K₁ + (params d b a' κ₀ A).K₂ + a'
      + ⌈2.2 * A + ((params d b a' κ₀ A).m₀ : ℝ) / 3⌉₊ + 4 := sorry

end DigitSum
