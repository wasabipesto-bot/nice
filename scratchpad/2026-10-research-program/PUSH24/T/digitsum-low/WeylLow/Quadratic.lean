import WeylTop.Main
import WeylLow.Vinogradov2

/-!
# Theorem A′ for `d = 2` (BLUEPRINT-T §1.4; stage S2, milestone W2)

`quad_main` is the main case `M ≥ 2⁸δ⁻³` with the joint bound `Q·‖Qγ₂‖ ≤ 2⁶δ⁻⁴M⁻²`;
`invTop_two` adds the small case (`WeylTop.small_case 2 3 2 13 4`). `claim_R` is (ii),
`sum_inv_sqrt_le` the elementary sum of (iii). The sub-lemmas `quad_vdc` (1), `off_class_le` (i),
`on_class_le` (iii) of §3.3 are left to the leg (informal in the blueprint; note that `1/(2‖βh‖)`
needs a convention at `‖βh‖ = 0`).
-/

open Finset WeylTop

namespace WeylLow

/-- Claim R (BLUEPRINT-T §1.4 (ii)). -/
theorem claim_R (M δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hM : 2 ^ 8 * δ⁻¹ ^ 3 ≤ M) :
    M + 40 / 3 * M * (1 + Real.log (2 * M)) ≤ δ ^ 2 * M ^ 2 / 2 := sorry

/-- `Σ_{j=1}^{J} 1/√j ≤ 2√J` (BLUEPRINT-T §1.4 (iii)). -/
theorem sum_inv_sqrt_le (J : ℕ) :
    ∑ j ∈ Icc 1 J, 1 / Real.sqrt j ≤ 2 * Real.sqrt J := sorry

/-- §1.4, the quadratic main case, with the joint bound `Q·‖Qγ₂‖`. -/
theorem quad_main (γ : ℕ → ℝ) (M : ℕ) (hM : 1 ≤ M) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hS : δ * M ≤ ‖weyl 2 γ M‖) (hX : 2 ^ 8 * δ⁻¹ ^ 3 ≤ (M : ℝ)) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ 3 * δ⁻¹ ^ 2 ∧
      (Q : ℝ) * distInt (Q * γ 2) ≤ 2 ^ 6 * δ⁻¹ ^ 4 * ((M : ℝ)⁻¹) ^ 2 := sorry

/-- Theorem A′ for `d = 2`. -/
theorem invTop_two : InvTop 2 3 2 13 4 := sorry

end WeylLow
