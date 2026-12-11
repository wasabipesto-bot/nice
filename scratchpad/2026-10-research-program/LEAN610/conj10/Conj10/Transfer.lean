import Conj10.Expand
import Conj10.Weyl2

/-!
# `Conj10.Transfer`: a large `Z` forces both frequencies onto major arcs
(BLUEPRINT-10 §6.6; Lemma 6.1; D2.2)

Milestone T4. Proved: `phase_poly` (S0, from the scratch package).
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum

namespace Conj10

/-- the phase of `Z10` as a cubic polynomial in `t` -/
theorem phase_poly (β₂ β₃ : ℝ) (N₁ t : ℕ) :
    β₂ * (((N₁ + t) ^ 2 : ℕ) : ℝ) + β₃ * (((N₁ + t) ^ 3 : ℕ) : ℝ)
      = (β₂ * N₁ ^ 2 + β₃ * N₁ ^ 3) + (2 * β₂ * N₁ + 3 * β₃ * N₁ ^ 2) * t
        + (β₂ + 3 * β₃ * N₁) * (t : ℝ) ^ 2 + β₃ * (t : ℝ) ^ 3 := by
  push_cast; ring

/-- `Z10` is a cubic Weyl sum in `t` -/
theorem Z10_eq_weyl {b : ℕ} (hb : 2 ≤ b) (w₂ w₃ N₁ M j : ℕ) (h : ℕ × ℕ) :
    ∃ γ : ℕ → ℝ,
      γ 3 = (j : ℝ) / ((b : ℝ) - 1) + (h.2 : ℝ) / (b : ℝ) ^ w₃ ∧
      γ 2 = ((j : ℝ) / ((b : ℝ) - 1) + (h.1 : ℝ) / (b : ℝ) ^ w₂)
              + 3 * ((j : ℝ) / ((b : ℝ) - 1) + (h.2 : ℝ) / (b : ℝ) ^ w₃) * N₁ ∧
      weyl 3 γ M = (M : ℂ) * Z10 b w₂ w₃ N₁ M j h := by
  sorry

/-- D2.2, the rational -/
theorem arc_of_dist {b w Q V j h : ℕ} (hb : 2 ≤ b) (hQ : 1 ≤ Q) (X : ℝ)
    (hX : distInt (Q * ((j : ℝ) / ((b : ℝ) - 1) + (h : ℝ) / (b : ℝ) ^ w)) ≤ X)
    (hV : X ≤ (V : ℝ) / (b : ℝ) ^ w) :
    InArc b w (Q * b) V h := by
  sorry

theorem transfer10 {b w₂ w₃ N₁ M a e c f T j : ℕ} {h : ℕ × ℕ} (hW : InvTwo a e c f)
    (hb : 2 ≤ b) (S : Setup b w₂ w₃ N₁ M) (hT : 1 ≤ T)
    (hZ : 1 / (T : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖) :
    InArc b w₂ (QT b a e 1 T) (VT b (c + 2) f 2 T) h.1 ∧
      InArc b w₃ (QT b a e 1 T) (VT b (c + 2) f 2 T) h.2 := by
  sorry

end Conj10
