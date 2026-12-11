import DigitSumExact.Params

/-!
# The additive error `E_small + E_big ≤ 2·b^{−1.2A−3/2}` (BLUEPRINT §3.16 `Eadd`, §6.1;
PROOF Proposition 7.5, its last paragraphs)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

variable {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ}

/-- the small frequencies: `E_small ≤ b^{−1.2A−3/2}` -/
theorem Es_le (h : HypB d b a' κ₀ w M A P m₁) :
    Esm d b a' κ₀ A ≤ (b : ℝ) ^ (-1.2 * A - 3 / 2) := sorry

/-- the large frequencies: `E_big ≤ b^{−1.2A−3/2}` -/
theorem Ebig_le (h : HypB d b a' κ₀ w M A P m₁) :
    Ebig b w (params d b a' κ₀ A).D (expA d) (expE d) (expC d) (expF d) a' κ₀
      (params d b a' κ₀ A).K₁ (params d b a' κ₀ A).K₂ (b ^ (params d b a' κ₀ A).m₀) (Real.log b + 4)
      ≤ (b : ℝ) ^ (-1.2 * A - 3 / 2) := sorry

/-- end of Proposition 7.5: `E_small + E_big ≤ 2·b^{−1.2A−3/2}` -/
theorem Eadd_le (h : HypB d b a' κ₀ w M A P m₁) :
    Esm d b a' κ₀ A
      + Ebig b w (params d b a' κ₀ A).D (expA d) (expE d) (expC d) (expF d) a' κ₀
        (params d b a' κ₀ A).K₁ (params d b a' κ₀ A).K₂ (b ^ (params d b a' κ₀ A).m₀) (Real.log b + 4)
      ≤ 2 * (b : ℝ) ^ (-1.2 * A - 3 / 2) := by
  have h1 := Es_le h; have h2 := Ebig_le h; linarith

end DigitSum
