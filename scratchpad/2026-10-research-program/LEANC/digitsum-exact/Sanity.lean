import DigitSumExact.Defs
open DigitSum WeylTop
-- casts in the definitions (X0 sanity checks; not part of the library)
example (d b a' κ₀ : ℕ) (A : ℝ) : (params d b a' κ₀ A).Y
    = ((params d b a' κ₀ A).m₀ : ℝ) / 3 + 1.2 * A + 2 + (params d b a' κ₀ A).τ₁ := rfl
example (N : ℕ) : epsU N = 0.2001 / (N : ℝ) + (1 + 0.7237 * Real.sqrt N) * Real.exp (-0.4111 * N)
    + 0.7237 * Real.sqrt N * (2 : ℝ) ^ (1 - (N : ℤ)) / ((N : ℝ) - 1) := rfl
example : -(2 : ℝ) ^ 2 = -4 := by norm_num
example : gE 6 = 4786 ∧ 2 * expA 6 + expC 6 + 4 = 14470 := by decide
