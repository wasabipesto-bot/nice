import DigitSumCore.Compare
import DigitSumCore.Residue
import DigitSumCore.Uniform

/-!
# The generic Theorem B (BLUEPRINT §3.13)

`core_main` = `compare` + `inversion`; `core_B` with a flatness pair `(Lo, Hi)`; `core_rel`, the
relative form.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

variable {b w D d a e c f a' κ₀ K₁ K₂ Lam T₀ M : ℕ} {G Esmall : ℝ} {T : ℕ → ℕ}
  {P : ℤ[X]} {m₁ : ℤ}

/-- **Generic comparison and inversion** (Prop. 7.5 with Lemma 7.3). -/
theorem core_main (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHyp b w D a e c f a' κ₀ K₁ K₂ Lam T₀ G T Esmall) (PD : PolyData b w d a' κ₀ P m₁ M)
    (s : ℤ) :
    |prob M (fun t => (sP b w P m₁ t : ℤ) = s)
      - ((b : ℝ) - 1) * avg M (fun t => if P.eval (m₁ + t) ≡ s [ZMOD ((b : ℤ) - 1)]
          then U b (w - 2 * D) (s - sEdge b w D P m₁ t) else 0)|
      ≤ Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ G := sorry

/-- **Generic Theorem B (i)**: flatness of `U_N` on `[s − 2D(b−1), s]` gives the main term. -/
theorem core_B (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHyp b w D a e c f a' κ₀ K₁ K₂ Lam T₀ G T Esmall) (PD : PolyData b w d a' κ₀ P m₁ M)
    (s : ℤ) (Lo Hi : ℝ) (hLo : 0 < Lo)
    (hflat : ∀ v : ℤ, 0 ≤ v → v ≤ 2 * D * ((b : ℤ) - 1) →
      Lo ≤ U b (w - 2 * D) (s - v) ∧ U b (w - 2 * D) (s - v) ≤ Hi) :
    |prob M (fun t => (sP b w P m₁ t : ℤ) = s) - ((b : ℝ) - 1) * nu b P m₁ M s * U b w s|
      ≤ (Hi - Lo) / Lo * (((b : ℝ) - 1) * nu b P m₁ M s * U b w s)
        + (Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ G) := sorry

/-- **Generic Theorem B**, relative form. -/
theorem core_rel (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHyp b w D a e c f a' κ₀ K₁ K₂ Lam T₀ G T Esmall) (PD : PolyData b w d a' κ₀ P m₁ M)
    (s : ℤ) (Lo Hi : ℝ) (hLo : 0 < Lo)
    (hflat : ∀ v : ℤ, 0 ≤ v → v ≤ 2 * D * ((b : ℤ) - 1) →
      Lo ≤ U b (w - 2 * D) (s - v) ∧ U b (w - 2 * D) (s - v) ≤ Hi)
    (mlow Eadd : ℝ) (hm : 0 < mlow)
    (hmain : mlow ≤ ((b : ℝ) - 1) * nu b P m₁ M s * U b w s)
    (hE : Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ G ≤ Eadd) :
    ∃ ϑ : ℝ, |ϑ| ≤ (Hi - Lo) / Lo + Eadd / mlow ∧
      prob M (fun t => (sP b w P m₁ t : ℤ) = s) = ((b : ℝ) - 1) * nu b P m₁ M s * U b w s * (1 + ϑ) :=
  sorry

end DigitSum
