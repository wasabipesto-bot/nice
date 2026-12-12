import DigitSumCore.Generic
import DigitSumLow.Dyadic.Level
import DigitSumLow.Dyadic.Big

/-!
# The generic theorem with dyadic shells (BLUEPRINT-T §1.6, §3.3; stage S3, milestone D2)

`shells_dy` is `shells` with `level_mass_dy` and the field `hsmall` of `CoreHypD`; `compare_dy`,
`core_main_dy`, `core_B_dy`, `core_rel_dy` are `compare`, `core_main`, `core_B`, `core_rel` for a
`CoreHypD` (`G = ln b + 4`). `shell_point` and `avg_mul_left` are private in the core and copied
(statements here; `avg_mul_left` with its one-line proof).
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

variable {b w D d a e c f a' κ₀ K₁ K₂ Lam T₀ M : ℕ} {Esmall : ℝ} {T : ℕ → ℕ}
  {P : ℤ[X]} {m₁ : ℤ}

/-- D4, one frequency (copy of the private `shell_point` of `DigitSumCore/Compare`) -/
private theorem shell_point (T : ℕ → ℕ) (hpos : ∀ j, 0 < T j) (z : ℝ) (hz : z < 1 / (T 0 : ℝ)) :
    ∀ J, 1 / (T J : ℝ) ≤ z →
      z ≤ ∑ j ∈ range J, (if 1 / (T (j + 1) : ℝ) ≤ z then 1 / (T j : ℝ) else 0) := sorry

/-- copy of the private `avg_mul_left` of `DigitSumCore/Generic` -/
private theorem avg_mul_left (M : ℕ) (c : ℝ) (F : ℕ → ℝ) :
    avg M (fun t => c * F t) = c * avg M F := by
  unfold avg; rw [← Finset.mul_sum, mul_div_assoc]

/-- D4 with dyadic levels: the small frequencies -/
theorem shells_dy (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall)
    (PD : PolyData b w d a' κ₀ P m₁ M) (θ : ℝ) :
    ∑ h ∈ (range (b ^ w)).filter (fun h => ‖Zc b w P m₁ M h‖ < 1 / (T₀ : ℝ)),
        ‖Delta b w D θ h‖ * ‖Zc b w P m₁ M h‖
      ≤ Esmall := sorry

theorem compare_dy {b w D d a e c f a' κ₀ K₁ K₂ Lam T₀ M : ℕ} {Esmall : ℝ} {T : ℕ → ℕ}
    {P : ℤ[X]} {m₁ : ℤ} (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall)
    (PD : PolyData b w d a' κ₀ P m₁ M) (θ : ℝ) :
    ‖chi b w P m₁ M θ - ∑ J ∈ range (b - 1), chiJ b w D P m₁ M θ J‖
      ≤ Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ (Real.log b + 4) := sorry

theorem core_main_dy (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall) (PD : PolyData b w d a' κ₀ P m₁ M)
    (s : ℤ) :
    |prob M (fun t => (sP b w P m₁ t : ℤ) = s)
      - ((b : ℝ) - 1) * avg M (fun t => if P.eval (m₁ + t) ≡ s [ZMOD ((b : ℤ) - 1)]
          then U b (w - 2 * D) (s - sEdge b w D P m₁ t) else 0)|
      ≤ Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ (Real.log b + 4) := sorry

theorem core_B_dy (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall) (PD : PolyData b w d a' κ₀ P m₁ M)
    (s : ℤ) (Lo Hi : ℝ) (hLo : 0 < Lo)
    (hflat : ∀ v : ℤ, 0 ≤ v → v ≤ 2 * D * ((b : ℤ) - 1) →
      Lo ≤ U b (w - 2 * D) (s - v) ∧ U b (w - 2 * D) (s - v) ≤ Hi) :
    |prob M (fun t => (sP b w P m₁ t : ℤ) = s) - ((b : ℝ) - 1) * nu b P m₁ M s * U b w s|
      ≤ (Hi - Lo) / Lo * (((b : ℝ) - 1) * nu b P m₁ M s * U b w s)
        + (Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ (Real.log b + 4)) := sorry

theorem core_rel_dy {b w D d a e c f a' κ₀ K₁ K₂ Lam T₀ M : ℕ} {Esmall : ℝ} {T : ℕ → ℕ}
    {P : ℤ[X]} {m₁ : ℤ} (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall) (PD : PolyData b w d a' κ₀ P m₁ M)
    (s : ℤ) (Lo Hi : ℝ) (hLo : 0 < Lo)
    (hflat : ∀ v : ℤ, 0 ≤ v → v ≤ 2 * D * ((b : ℤ) - 1) →
      Lo ≤ U b (w - 2 * D) (s - v) ∧ U b (w - 2 * D) (s - v) ≤ Hi)
    (mlow Eadd : ℝ) (hm : 0 < mlow)
    (hmain : mlow ≤ ((b : ℝ) - 1) * nu b P m₁ M s * U b w s)
    (hE : Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ (Real.log b + 4) ≤ Eadd) :
    ∃ ϑ : ℝ, |ϑ| ≤ (Hi - Lo) / Lo + Eadd / mlow ∧
      prob M (fun t => (sP b w P m₁ t : ℤ) = s)
        = ((b : ℝ) - 1) * nu b P m₁ M s * U b w s * (1 + ϑ) := sorry

end DigitSum
