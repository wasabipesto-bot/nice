import Ladder.Loc
import Conj10.Expand

/-!
# Ladder.ExpandL: the expansion for an arbitrary digit function (J2)

Skeleton S0 (BLUEPRINT-L §2.2, §6). Statements as in the blueprint; `sorry` where not yet proved.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10

namespace Ladder

noncomputable def FL (b w : ℕ) (f : ℕ → ℂ) (h : ℕ) : ℂ :=
  ∏ i ∈ range w, lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))

noncomputable def FLM (b w D : ℕ) (f : ℕ → ℂ) (h : ℕ) : ℂ :=
  ∏ i ∈ range w, if i ∈ Ico D (w - D)
    then lmean b f * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))
    else lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))

noncomputable def DeltaL (b w₂ w₃ D : ℕ) (f : ℕ → ℂ) (h : ℕ × ℕ) : ℂ :=
  FL b w₂ f h.1 * FL b w₃ f h.2 - FLM b w₂ D f h.1 * FLM b w₃ D f h.2

/-- the product of `f` over the `w` lowest digits -/
noncomputable def pdig (b w : ℕ) (f : ℕ → ℂ) (N : ℕ) : ℂ := ∏ i ∈ range w, f (digit b i N)

/-- the same over the edge positions -/
noncomputable def pdigE (b w D : ℕ) (f : ℕ → ℂ) (N : ℕ) : ℂ :=
  ∏ i ∈ range D ∪ Ico (w - D) w, f (digit b i N)

noncomputable def chiL (b w₂ w₃ N₁ M : ℕ) (f : ℕ → ℂ) : ℂ :=
  ∑ t ∈ (range M).filter (Cong b N₁),
    pdig b w₂ f ((N₁ + t) ^ 2) * pdig b w₃ f ((N₁ + t) ^ 3)

noncomputable def chiML (b w₂ w₃ D N₁ M : ℕ) (f : ℕ → ℂ) : ℂ :=
  ∑ t ∈ (range M).filter (Cong b N₁), lmean b f ^ (b - 4 * D) *
    (pdigE b w₂ D f ((N₁ + t) ^ 2) * pdigE b w₃ D f ((N₁ + t) ^ 3))

theorem pdig_expansion {b w N : ℕ} (hb : 2 ≤ b) (hN : N < b ^ w) (f : ℕ → ℂ) :
    pdig b w f N = ∑ h ∈ range (b ^ w), FL b w f h * ee ((h : ℝ) * N / (b : ℝ) ^ w) := sorry

theorem pdigE_mid {w D : ℕ} (hw : 2 * D ≤ w) (b : ℕ) (f : ℕ → ℂ) (N : ℕ) :
    lmean b f ^ (w - 2 * D) * pdigE b w D f N
      = ∏ i ∈ range w, (if i ∈ Ico D (w - D) then lmean b f else f (digit b i N)) := sorry

theorem pdigE_expansion {b w D N : ℕ} (hb : 2 ≤ b) (hw : 2 * D ≤ w) (hN : N < b ^ w)
    (f : ℕ → ℂ) :
    lmean b f ^ (w - 2 * D) * pdigE b w D f N
      = ∑ h ∈ range (b ^ w), FLM b w D f h * ee ((h : ℝ) * N / (b : ℝ) ^ w) := sorry

theorem chi_subL {b w₂ w₃ D N₁ M : ℕ} (hb : 2 ≤ b) (S : Setup b w₂ w₃ N₁ M)
    (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (f : ℕ → ℂ) :
    chiL b w₂ w₃ N₁ M f - chiML b w₂ w₃ D N₁ M f
      = ((b : ℂ) - 1)⁻¹ * ∑ j ∈ range (b - 1), (M : ℂ) *
          ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
            DeltaL b w₂ w₃ D f h * Z10 b w₂ w₃ N₁ M j h := sorry

end Ladder
