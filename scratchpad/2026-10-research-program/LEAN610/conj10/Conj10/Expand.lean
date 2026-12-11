import Conj10.Basic
import Conj10.Local
import DigitSumCore.Model

/-!
# `Conj10.Expand`: transforms, `Z`, the two expansions (BLUEPRINT-10 §6.5; PROOF §2; D2.1)

Milestone T3. Nothing proved yet.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum

namespace Conj10

/-- `F̂_e(h) = ∏_{i<w} φ_θ(bⁱα)` -/
noncomputable def Flow (b w : ℕ) (θ : ℝ) (h : ℕ) : ℂ :=
  ∏ i ∈ range w, philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))

/-- `F̂_e^m(h)`: edge positions exact, middle positions `μ φ₁` -/
noncomputable def FlowM (b w D : ℕ) (θ : ℝ) (h : ℕ) : ℂ :=
  ∏ i ∈ range w, if i ∈ Ico D (w - D) then mu θ * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))
    else philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))

/-- `Δ(h₂, h₃)` -/
noncomputable def Delta10 (b w₂ w₃ D : ℕ) (θ : ℝ) (h : ℕ × ℕ) : ℂ :=
  Flow b w₂ θ h.1 * Flow b w₃ θ h.2 - FlowM b w₂ D θ h.1 * FlowM b w₃ D θ h.2

/-- `Z_j(h₂, h₃) = E_{t<M} e(j(n² + n³)/(b − 1) + h₂n²/b^{w₂} + h₃n³/b^{w₃})`, `n = N₁ + t` -/
noncomputable def Z10 (b w₂ w₃ N₁ M j : ℕ) (h : ℕ × ℕ) : ℂ :=
  (M : ℂ)⁻¹ * ∑ t ∈ range M,
    ee ((j : ℝ) * (((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℝ) / ((b : ℝ) - 1)
      + (h.1 : ℝ) * (((N₁ + t) ^ 2 : ℕ) : ℝ) / (b : ℝ) ^ w₂
      + (h.2 : ℝ) * (((N₁ + t) ^ 3 : ℕ) : ℝ) / (b : ℝ) ^ w₃)

/-- `χ(θ)·|A_b|` -/
noncomputable def chi10 (b w₂ w₃ N₁ M : ℕ) (θ : ℝ) : ℂ :=
  ∑ t ∈ (range M).filter (Cong b N₁), ee (θ * (Scnt b w₂ w₃ N₁ t : ℝ))

/-- `χ_mod(θ)·|A_b|` -/
noncomputable def chiM10 (b w₂ w₃ D N₁ M : ℕ) (θ : ℝ) : ℂ :=
  ∑ t ∈ (range M).filter (Cong b N₁), mu θ ^ (b - 4 * D) * ee (θ * (Sedge b w₂ w₃ D N₁ t : ℝ))

theorem ee_lowc (b w N : ℕ) (θ : ℝ) :
    ee (θ * (lowc b w N : ℝ)) = ∏ i ∈ range w, flow b θ (digit b i N) := by
  sorry

/-- Lemma 2.1 for `F_e` -/
theorem lowc_expansion {b w N : ℕ} (hb : 2 ≤ b) (hN : N < b ^ w) (θ : ℝ) :
    ee (θ * (lowc b w N : ℝ))
      = ∑ h ∈ range (b ^ w), Flow b w θ h * ee ((h : ℝ) * N / (b : ℝ) ^ w) := by
  sorry

theorem ee_lowcE {w D : ℕ} (hw : 2 * D ≤ w) (b N : ℕ) (θ : ℝ) :
    mu θ ^ (w - 2 * D) * ee (θ * (lowcE b w D N : ℝ))
      = ∏ i ∈ range w, (if i ∈ Ico D (w - D) then mu θ else flow b θ (digit b i N)) := by
  sorry

/-- Lemma 2.1 for `F_e^m` -/
theorem lowcE_expansion {b w D N : ℕ} (hb : 2 ≤ b) (hw : 2 * D ≤ w) (hN : N < b ^ w) (θ : ℝ) :
    mu θ ^ (w - 2 * D) * ee (θ * (lowcE b w D N : ℝ))
      = ∑ h ∈ range (b ^ w), FlowM b w D θ h * ee ((h : ℝ) * N / (b : ℝ) ^ w) := by
  sorry

/-- the congruence as an average of additive characters -/
theorem cong_char {b : ℕ} (hb : 2 ≤ b) (N₁ t : ℕ) :
    ((b : ℂ) - 1)⁻¹ * ∑ j ∈ range (b - 1),
        ee ((j : ℝ) * (((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℝ) / ((b : ℝ) - 1))
      = if Cong b N₁ t then 1 else 0 := by
  sorry

theorem norm_Z10_le_one (b w₂ w₃ N₁ M j : ℕ) (h : ℕ × ℕ) : ‖Z10 b w₂ w₃ N₁ M j h‖ ≤ 1 := by
  sorry

/-- §2.2–2.3 with the congruence expanded (D2) -/
theorem chi_sub10 {b w₂ w₃ D N₁ M : ℕ} (hb : 2 ≤ b) (S : Setup b w₂ w₃ N₁ M)
    (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (θ : ℝ) :
    chi10 b w₂ w₃ N₁ M θ - chiM10 b w₂ w₃ D N₁ M θ
      = ((b : ℂ) - 1)⁻¹ * ∑ j ∈ range (b - 1), (M : ℂ) *
          ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
            Delta10 b w₂ w₃ D θ h * Z10 b w₂ w₃ N₁ M j h := by
  sorry

end Conj10
