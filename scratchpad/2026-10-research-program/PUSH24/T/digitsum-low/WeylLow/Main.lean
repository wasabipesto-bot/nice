import WeylLow.Vinogradov2
import WeylLow.Quadratic
import WeylLow.Expo2

/-!
# Theorem A′ (BLUEPRINT-T §1.5; stage S2, milestone W3)

`main_case2` is `WeylTop.main_case` with Lemma V′ (`vinogradov2`) for `vinogradov` and the new
constants; `invTopLow_step` the step `d + 2 → d + 3` (pattern of `WeylTop.invTop_step`);
`invTopLow` the induction from `invTop_one`, `invTop_two`.
-/

open Finset WeylTop

namespace WeylLow

/-- §1.5, the main case of the step with Lemma V′ (degree `k + 2` from `k + 1`). -/
theorem main_case2 (k a e c f : ℕ) (hf : k + 1 ≤ f) (ih : InvTop (k + 1) a e c f)
    (γ : ℕ → ℝ) (M : ℕ) (hM : 1 ≤ M) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hS : δ * M ≤ ‖weyl (k + 2) γ M‖)
    (hX1 : 2 ^ (a + 3 * e + 4) * δ⁻¹ ^ (2 * e + 2) ≤ (M : ℝ))
    (hX2 : 2 ^ (a + 3 * e + c + 3 * f + 6) * δ⁻¹ ^ (2 * e + 2 * f + 2) ≤ (M : ℝ) ^ (k + 1)) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ (k + 2) * (2 ^ (2 * a + 6 * e + 5) * δ⁻¹ ^ (4 * e + 2)) ∧
      distInt (Q * γ (k + 2)) ≤
        2 ^ (a + 3 * e + 3 * f + c + 5) * δ⁻¹ ^ (2 * f + 2 * e + 2) * ((M : ℝ)⁻¹) ^ (k + 2) := sorry

/-- The step of Theorem A′, degree `d + 3` from `d + 2`. -/
theorem invTopLow_step (d : ℕ)
    (ih : InvTop (d + 2) (lowA (d + 2)) (lowE (d + 2)) (lowC (d + 2)) (lowF (d + 2))) :
    InvTop (d + 3) (lowA (d + 3)) (lowE (d + 3)) (lowC (d + 3)) (lowF (d + 3)) := sorry

/-- **Theorem A′.** -/
theorem invTopLow (d : ℕ) (hd : 1 ≤ d) : InvTop d (lowA d) (lowE d) (lowC d) (lowF d) := sorry

end WeylLow
