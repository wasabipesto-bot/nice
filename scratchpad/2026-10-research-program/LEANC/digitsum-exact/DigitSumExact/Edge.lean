import DigitSumExact.LLT.Main
import DigitSumExact.Defs

/-!
# The edge average (Lemma 8.2) and the size of ε(b, w, s) (§9.3)

BLUEPRINT §3.16 `Edge`, §6.1. `edge_pair` is the flatness pair `(Lo, Hi)` that `core_B` takes, with
`(Hi − Lo)/Lo = ε(b, w, s)` identically.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- Lemma 8.2 as a flatness pair for `core_B` (`N' = w − 2D`, `X = D(b − 1)`) -/
theorem edge_pair {b w D : ℕ} (hb : 64 ≤ b) (hw : 2 * D ≤ w) (hN : 4 ≤ w - 2 * D) (s : ℤ)
    (hpos : epsU (w - 2 * D) * Real.exp (uB b w D s) < Real.exp (-nuM b w D s)) :
    let Lo := (Real.exp (-uB b w D s) * Real.exp (-nuM b w D s) - epsU (w - 2 * D))
      / (Real.sqrt (sig2 b (w - 2 * D)) * Real.sqrt (2 * Real.pi))
    let Hi := (Real.exp (-uB b w D s) * Real.exp (nuP b w D s) + epsU (w - 2 * D))
      / (Real.sqrt (sig2 b (w - 2 * D)) * Real.sqrt (2 * Real.pi))
    0 < Lo ∧
    (∀ v : ℤ, 0 ≤ v → v ≤ 2 * D * ((b : ℤ) - 1) →
      Lo ≤ U b (w - 2 * D) (s - v) ∧ U b (w - 2 * D) (s - v) ≤ Hi) ∧
    (Hi - Lo) / Lo = epsB b w D s := sorry

/-- §9.3 (the content of Theorem B (ii)): the hypothesis of (i) holds and
`ε(b, w, s) ≤ 25λ + 0.43·w^{−1/3}` -/
theorem epsB_le {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ} (h : HypB d b a' κ₀ w M A P m₁)
    (s : ℤ) (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * (params d b a' κ₀ A).D / Real.sqrt w ≤ 1 / 1000) :
    epsU (w - 2 * (params d b a' κ₀ A).D) * Real.exp (uB b w (params d b a' κ₀ A).D s)
      < Real.exp (-nuM b w (params d b a' κ₀ A).D s) ∧
    epsB b w (params d b a' κ₀ A).D s
      ≤ 25 * ((C + 1) * (params d b a' κ₀ A).D / Real.sqrt w) + 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ)) :=
  sorry

end DigitSum
