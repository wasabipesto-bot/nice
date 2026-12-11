import DigitSumCore.Uniform
import DigitSumCore.Phi
import DigitSumCore.Smooth

/-!
# The model and the inversion (BLUEPRINT §3.10; PROOF Lemmas 7.2, 7.3, D1)

`DigitSumCore.Smooth` is imported for `xJ` (an addition to the import list of BLUEPRINT §1.2,
see `NOTES.md`).
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- `χ(θ) = E_{n∈I} e(θ s_P(n))` -/
noncomputable def chi (b w : ℕ) (P : ℤ[X]) (m₁ : ℤ) (M : ℕ) (θ : ℝ) : ℂ :=
  (M : ℂ)⁻¹ * ∑ t ∈ range M, ee (θ * sP b w P m₁ t)

/-- `F̂_θ(h)` -/
noncomputable def Fhat (b w : ℕ) (θ : ℝ) (h : ℕ) : ℂ :=
  ∏ i ∈ range w, phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - θ)

/-- `F̂_{θ,J}(h)`: the model transform (edge exact, middle centred at `x_J`) -/
noncomputable def FhatJ (b w D : ℕ) (θ : ℝ) (J h : ℕ) : ℂ :=
  (∏ i ∈ range D ∪ Ico (w - D) w, phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - θ)) *
    ∏ i ∈ Ico D (w - D),
      (phi b ((xJ b J : ℝ) - θ) * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - (xJ b J : ℝ)))

/-- `χ_J(θ)` -/
noncomputable def chiJ (b w D : ℕ) (P : ℤ[X]) (m₁ : ℤ) (M : ℕ) (θ : ℝ) (J : ℕ) : ℂ :=
  (phi b ((xJ b J : ℝ) - θ)) ^ (w - 2 * D) * ((M : ℂ)⁻¹ * ∑ t ∈ range M,
    ee ((θ - (xJ b J : ℝ)) * sEdge b w D P m₁ t) * ee ((J : ℝ) * pval P m₁ t / ((b : ℝ) - 1)))

/-- the model's coefficient `q(v)` (D1) -/
noncomputable def qmod (b w D : ℕ) (P : ℤ[X]) (m₁ : ℤ) (M v : ℕ) : ℝ :=
  ((b : ℝ) - 1) * avg M (fun t => if ((b : ℤ) - 1) ∣ ((sP b w P m₁ t : ℤ) - v)
    then U b (w - 2 * D) ((v : ℤ) - sEdge b w D P m₁ t) else 0)

/-- (7.2) -/
theorem chi_expansion {b w M : ℕ} {P : ℤ[X]} {m₁ : ℤ} (hb : 2 ≤ b)
    (hR : ∀ t < M, 0 ≤ P.eval (m₁ + t) ∧ P.eval (m₁ + t) < (b : ℤ) ^ w) (θ : ℝ) :
    chi b w P m₁ M θ = ∑ h ∈ range (b ^ w), Fhat b w θ h * Zc b w P m₁ M h := sorry

/-- (7.2) for the model -/
theorem chiJ_expansion {b w D M J : ℕ} {P : ℤ[X]} {m₁ : ℤ} (hw : 2 * D ≤ w) (hb : 3 ≤ b)
    (hJ : J < b - 1) (hR : ∀ t < M, 0 ≤ P.eval (m₁ + t) ∧ P.eval (m₁ + t) < (b : ℤ) ^ w)
    (θ : ℝ) :
    chiJ b w D P m₁ M θ J = ∑ h ∈ range (b ^ w), FhatJ b w D θ J h * Zc b w P m₁ M h := sorry

/-- D1 (i) -/
theorem chi_coeff {b w M : ℕ} {P : ℤ[X]} {m₁ : ℤ} (hb : 0 < b) (θ : ℝ) :
    chi b w P m₁ M θ = ∑ v ∈ range (w * (b - 1) + 1),
      (prob M (fun t => sP b w P m₁ t = v) : ℂ) * ee (θ * v) := sorry

/-- D1 (ii) -/
theorem chiMod_coeff {b w D M : ℕ} {P : ℤ[X]} {m₁ : ℤ} (hw : 2 * D ≤ w) (hb : 3 ≤ b)
    (hR : ∀ t < M, 0 ≤ P.eval (m₁ + t) ∧ P.eval (m₁ + t) < (b : ℤ) ^ w) (θ : ℝ) :
    ∑ J ∈ range (b - 1), chiJ b w D P m₁ M θ J
      = ∑ v ∈ range (w * (b - 1) + 1), (qmod b w D P m₁ M v : ℂ) * ee (θ * v) := sorry

/-- D1 (iii): the inversion, (7.1) -/
theorem inversion {b w D M : ℕ} {P : ℤ[X]} {m₁ : ℤ} (hw : 2 * D ≤ w) (hb : 3 ≤ b)
    (hR : ∀ t < M, 0 ≤ P.eval (m₁ + t) ∧ P.eval (m₁ + t) < (b : ℤ) ^ w) (E : ℝ)
    (hE : ∀ θ : ℝ, ‖chi b w P m₁ M θ - ∑ J ∈ range (b - 1), chiJ b w D P m₁ M θ J‖ ≤ E)
    (s : ℤ) :
    |prob M (fun t => (sP b w P m₁ t : ℤ) = s)
      - ((b : ℝ) - 1) * avg M (fun t => if P.eval (m₁ + t) ≡ s [ZMOD ((b : ℤ) - 1)]
          then U b (w - 2 * D) (s - sEdge b w D P m₁ t) else 0)| ≤ E := sorry

end DigitSum
