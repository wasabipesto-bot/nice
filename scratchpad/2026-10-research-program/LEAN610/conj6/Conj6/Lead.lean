import Conj6.Params

/-!
# `Conj6.Lead`: roots with one leading digit (BLUEPRINT-6 §4 D1, §5.1; replaces PROOF Lemma 1.1, Cor. 1.2)

Milestone S6. Imports `Conj6.Params` for `LL` (the blueprint allows a local definition or the import).
-/

set_option linter.unusedVariables false

namespace Conj6

/-- the leading digit `c₀` and the lengths `ℓ₂ + ℓ₃ = b` of every root `c₀ · b^(L-1) ≤ n < (c₀+1) · b^(L-1)` -/
theorem lead_ok {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    ∃ c₀ ℓ₂ ℓ₃ : ℕ, ℓ₂ + ℓ₃ = b ∧ 1 ≤ c₀ ∧ c₀ < b ∧ 2 * LL b - 1 ≤ ℓ₂ ∧ 3 * LL b - 2 ≤ ℓ₃ ∧
      ∀ n : ℕ, c₀ * b ^ (LL b - 1) ≤ n → n < (c₀ + 1) * b ^ (LL b - 1) →
        b ^ ℓ₂ ≤ b * n ^ 2 ∧ n ^ 2 < b ^ ℓ₂ ∧ b ^ ℓ₃ ≤ b * n ^ 3 ∧ n ^ 3 < b ^ ℓ₃ := sorry

end Conj6
