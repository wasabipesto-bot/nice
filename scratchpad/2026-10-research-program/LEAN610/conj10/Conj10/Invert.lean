import Conj10.Expand

/-!
# `Conj10.Invert`: from the characteristic functions to the point count
(BLUEPRINT-10 §6.8; PROOF §8, first half; D7)

Milestone T4. Nothing proved yet.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum

namespace Conj10

/-- the model's count at `v`: `Σ_{n∈A_b} P(Bin(b − 4D, 1/2) = v − S_edge(n))` -/
noncomputable def qmod10 (b w₂ w₃ D N₁ M v : ℕ) : ℝ :=
  ∑ t ∈ (range M).filter (Cong b N₁),
    if Sedge b w₂ w₃ D N₁ t ≤ v then
      ((b - 4 * D).choose (v - Sedge b w₂ w₃ D N₁ t) : ℝ) / 2 ^ (b - 4 * D) else 0

theorem chi10_coeff {b w₂ w₃ N₁ M : ℕ} (hw : w₂ + w₃ = b) (θ : ℝ) :
    chi10 b w₂ w₃ N₁ M θ = ∑ v ∈ range (b + 1),
      ((((range M).filter (fun t => Cong b N₁ t ∧ Scnt b w₂ w₃ N₁ t = v)).card : ℝ) : ℂ)
        * ee (θ * v) := by
  sorry

theorem mu_pow (θ : ℝ) (N : ℕ) :
    mu θ ^ N = ∑ y ∈ range (N + 1), (((N.choose y : ℝ) / 2 ^ N : ℝ) : ℂ) * ee (θ * y) := by
  sorry

theorem chiM10_coeff {b w₂ w₃ D N₁ M : ℕ} (hD : 4 * D ≤ b) (θ : ℝ) :
    chiM10 b w₂ w₃ D N₁ M θ
      = ∑ v ∈ range (b + 1), (qmod10 b w₂ w₃ D N₁ M v : ℂ) * ee (θ * v) := by
  sorry

theorem inversion10 {b w₂ w₃ D N₁ M : ℕ} (hw : w₂ + w₃ = b) (hD : 4 * D ≤ b) (E : ℝ)
    (hE : ∀ θ : ℝ, ‖chi10 b w₂ w₃ N₁ M θ - chiM10 b w₂ w₃ D N₁ M θ‖ ≤ E) (s : ℕ) (hs : s ≤ b) :
    |(((range M).filter (fun t => Cong b N₁ t ∧ Scnt b w₂ w₃ N₁ t = s)).card : ℝ)
      - qmod10 b w₂ w₃ D N₁ M s| ≤ E := by
  sorry

end Conj10
