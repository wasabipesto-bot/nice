import DigitSumCore.Basic

/-!
# Residues modulo `b − 1` (BLUEPRINT §3.12; PROOF Lemma 9.1, the zero case of (7.1))
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

theorem eval_modEq (P : ℤ[X]) {n n' q : ℤ} (h : n ≡ n' [ZMOD q]) :
    P.eval n ≡ P.eval n' [ZMOD q] :=
  Int.modEq_iff_dvd.2 ((Int.modEq_iff_dvd.1 h).trans (Polynomial.sub_dvd_eval_sub _ _ _))

/-- Lemma 9.1 -/
theorem nu_bracket {b M : ℕ} (hb : 2 ≤ b) (hM : 1 ≤ M) (P : ℤ[X]) (m₁ s : ℤ) :
    |((b : ℝ) - 1) * nu b P m₁ M s - RP b P s| ≤ RP b P s * (((b : ℝ) - 1) / M) := sorry

/-- the zero case -/
theorem RP_zero {b w M : ℕ} {P : ℤ[X]} {m₁ s : ℤ} (hb : 2 ≤ b)
    (hR : ∀ t < M, 0 ≤ P.eval (m₁ + t) ∧ P.eval (m₁ + t) < (b : ℤ) ^ w) (h0 : RP b P s = 0) :
    nu b P m₁ M s = 0 ∧ prob M (fun t => (sP b w P m₁ t : ℤ) = s) = 0 := sorry

end DigitSum
