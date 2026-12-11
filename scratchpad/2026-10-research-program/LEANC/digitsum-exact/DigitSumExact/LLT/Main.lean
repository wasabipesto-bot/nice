import DigitSumExact.LLT.Integrals

/-!
# Lemma 8.1: the explicit local limit theorem for uniform digits (BLUEPRINT §3.16 `LLT.Main`)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- **Lemma 8.1.** `|σ_N√(2π)·U_N(x) − e^{−(x−c_N)²/(2σ_N²)}| ≤ ε_U*(N)` for `b ≥ 64`, `N ≥ 4` -/
theorem U_gaussian (b N : ℕ) (hb : 64 ≤ b) (hN : 4 ≤ N) (x : ℤ) :
    |Real.sqrt (sig2 b N) * Real.sqrt (2 * Real.pi) * U b N x
        - Real.exp (-((x : ℝ) - cen b N) ^ 2 / (2 * sig2 b N))| ≤ epsU N := sorry

/-- Lemma 8.1, last line: `ε_U*(N) ≤ 0.21/N` for `N ≥ 64` -/
theorem epsU_le {N : ℕ} (hN : 64 ≤ N) : epsU N ≤ 0.21 / N := sorry

end DigitSum
