import DigitSumCore.Basic
import DigitSumCore.Dist
import WeylTop.Main

/-!
# Large `Z(h)` forces `h/b^w` onto a major arc (BLUEPRINT §3.7; PROOF Lemma 5.1)

Theorem A enters as the hypothesis `hA : InvTop d a e c f`.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- Lemma 5.1 -/
theorem transfer {b w d a e c f a' κ₀ M T h : ℕ} {P : ℤ[X]} {m₁ : ℤ}
    (hA : InvTop d a e c f) (hd : 1 ≤ d) (hb : 2 ≤ b) (PD : PolyData b w d a' κ₀ P m₁ M)
    (hT : 1 ≤ T) (hh : h < b ^ w) (hZ : 1 / (T : ℝ) ≤ ‖Zc b w P m₁ M h‖) :
    InArc b w (QT b a e a' T) (VT b c f κ₀ T) h := sorry

end DigitSum
