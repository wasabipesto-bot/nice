import DigitSumExact.Eadd
import DigitSumExact.Edge

/-!
# Theorem B (PROOF §0.3; proof §9.2–§9.4; BLUEPRINT §3.16 `TheoremB`, §6.1)

`theoremB_i`, `theoremB_ii`, `theoremB_iii` are `Scratch/Defs.lean` verbatim; `theoremB_bracket` is
the bracket of (iii) (Lemma 9.1 with the bound on η_I of §9.1), which needs no window.
Here `p := params d b a' κ₀ A`.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- **Theorem B (i).** -/
theorem theoremB_i {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ} (h : HypB d b a' κ₀ w M A P m₁)
    (s : ℤ) (hpos : epsU (w - 2 * (params d b a' κ₀ A).D) * Real.exp (uB b w (params d b a' κ₀ A).D s)
      < Real.exp (-nuM b w (params d b a' κ₀ A).D s)) :
    |prob M (fun t => (sP b w P m₁ t : ℤ) = s) - ((b : ℝ) - 1) * nu b P m₁ M s * U b w s|
      ≤ epsB b w (params d b a' κ₀ A).D s * (((b : ℝ) - 1) * nu b P m₁ M s * U b w s)
        + 2 * (b : ℝ) ^ (-1.2 * A - 3 / 2) := sorry

/-- **Theorem B (ii).** -/
theorem theoremB_ii {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ} (h : HypB d b a' κ₀ w M A P m₁)
    (s : ℤ) (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * (params d b a' κ₀ A).D / Real.sqrt w ≤ 1 / 1000) :
    epsU (w - 2 * (params d b a' κ₀ A).D) * Real.exp (uB b w (params d b a' κ₀ A).D s)
      < Real.exp (-nuM b w (params d b a' κ₀ A).D s) ∧
    epsB b w (params d b a' κ₀ A).D s
      ≤ 25 * ((C + 1) * (params d b a' κ₀ A).D / Real.sqrt w) + 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ)) :=
  epsB_le h s C hC0 hC hs hlam

/-- **Theorem B (iii)**, the bracket: `(b − 1)ν_I(s) ∈ [R_P(s)(1 − η_I), R_P(s)(1 + η_I)]` with
`η_I = (b − 1)/M < 2b^{1−(w−κ₀−a')/d}` -/
theorem theoremB_bracket {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ}
    (h : HypB d b a' κ₀ w M A P m₁) (s : ℤ) :
    |((b : ℝ) - 1) * nu b P m₁ M s - RP b P s| ≤ RP b P s * (((b : ℝ) - 1) / M) ∧
    ((b : ℝ) - 1) / M < 2 * (b : ℝ) ^ (1 - ((w : ℝ) - κ₀ - a') / d) := sorry

/-- §9.4: the main term from below, `(b − 1)ν_I(s)U_w(s) ≥ 1.36·b^{−1}w^{−1.1535}` -/
theorem main_lower {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ} (h : HypB d b a' κ₀ w M A P m₁)
    (s : ℤ) (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * (params d b a' κ₀ A).D / Real.sqrt w ≤ 1 / 1000) (hR : RP b P s ≠ 0) :
    1.36 * (b : ℝ)⁻¹ * (w : ℝ) ^ (-1.1535 : ℝ) ≤ ((b : ℝ) - 1) * nu b P m₁ M s * U b w s := sorry

/-- **Theorem B (iii)**, the zero case and the relative form. -/
theorem theoremB_iii {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ} (h : HypB d b a' κ₀ w M A P m₁)
    (s : ℤ) (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * (params d b a' κ₀ A).D / Real.sqrt w ≤ 1 / 1000) :
    (RP b P s = 0 → prob M (fun t => (sP b w P m₁ t : ℤ) = s) = 0 ∧ nu b P m₁ M s = 0) ∧
    (RP b P s ≠ 0 →
      1.36 * (b : ℝ)⁻¹ * (w : ℝ) ^ (-1.1535 : ℝ) ≤ ((b : ℝ) - 1) * nu b P m₁ M s * U b w s ∧
      ∃ ϑ : ℝ, |ϑ| ≤ 25 * ((C + 1) * (params d b a' κ₀ A).D / Real.sqrt w)
            + 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ))
            + 1.48 * (b : ℝ) ^ (-1.2 * A - 1 / 2) * (w : ℝ) ^ (1.1535 : ℝ) ∧
        prob M (fun t => (sP b w P m₁ t : ℤ) = s)
          = ((b : ℝ) - 1) * nu b P m₁ M s * U b w s * (1 + ϑ)) ∧
    1.48 * (b : ℝ) ^ (-1.2 * A - 1 / 2) * (w : ℝ) ^ (1.1535 : ℝ) ≤ 1.48 * (b : ℝ) ^ (-(1 / 2 : ℝ)) :=
  sorry

end DigitSum
