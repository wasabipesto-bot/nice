import DigitSumExact.Edge
import DigitSumExact.TheoremB

/-!
# §9.3 and §9.4 for any `D` (BLUEPRINT-T §2.2, §3.2; stage S1, milestone T2)

Copies of `epsB_le` (`Exact/Edge`) and `main_lower` (`Exact/TheoremB`) with `h : HypB …` replaced
by the hypotheses their proofs use.
-/

open Finset WeylTop Polynomial

namespace DigitSum

/-- §9.3 for any `D` (the proof of `epsB_le` with its uses of `HypB` replaced by hypotheses) -/
theorem epsB_le_gen {b w D : ℕ} (hb : 1000 ≤ b) (hD : 4 ≤ D) (hw : 2 * D ≤ w)
    (hN : 64 ≤ w - 2 * D) (s : ℤ) (C : ℝ) (hC0 : 0 ≤ C)
    (hC : C ≤ 0.33 * Real.sqrt (Real.log w)) (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * D / Real.sqrt w ≤ 1 / 1000) :
    epsU (w - 2 * D) * Real.exp (uB b w D s) < Real.exp (-nuM b w D s) ∧
    epsB b w D s ≤ 25 * ((C + 1) * D / Real.sqrt w) + 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ)) := sorry

/-- §9.4 for any `D` -/
theorem main_lower_gen {b w d a' κ₀ M D : ℕ} {P : ℤ[X]} {m₁ : ℤ} (hb : 1000 ≤ b)
    (PD : PolyData b w d a' κ₀ P m₁ M) (hD : 1 ≤ D) (hwd : a' + 2 * d + κ₀ + 2 ≤ w)
    (s : ℤ) (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * D / Real.sqrt w ≤ 1 / 1000) (hR : RP b P s ≠ 0) :
    1.36 * (b : ℝ)⁻¹ * (w : ℝ) ^ (-1.1535 : ℝ) ≤ ((b : ℝ) - 1) * nu b P m₁ M s * U b w s := sorry

end DigitSum
