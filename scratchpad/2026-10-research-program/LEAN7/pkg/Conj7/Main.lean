/-
  Conj7.Main: the assembly. Constants: c₀ = 100, C = 1024, far scale 4/b, φ = 7/8,
  cap = (b-2)/32 pairs.  `conj7_holds : Niceness.conj7`.
-/
import Conj7.Slice
import Conj7.Matching

open Finset

namespace Conj7

/-- Averaging over the slices: at most `2m'` slices lose one pair. -/
theorem avg_bound {ι : Type*} [DecidableEq ι] (S cov : Finset ι) (mf : ι → ℕ) (m' : ℕ)
    (hcov : cov.card ≤ 2 * m') (h1 : ∀ i ∈ S, i ∉ cov → m' ≤ mf i)
    (h2 : ∀ i ∈ S, m' ≤ mf i + 1) (h32 : 32 * m' ≤ S.card) :
    ∑ i ∈ S, (7 / 8 : ℝ) ^ (mf i) ≤ (S.card : ℝ) * (15 / 16 : ℝ) ^ m' := by
  sorry

/-- The cap on the number of pairs. -/
def cap (b : ℕ) : ℕ := (b - 2) / 32

/-- Theorem 1 (crude form): with a valid matching `L` and `m' = min(|L|, cap b)`,
`|F| ≤ (15/16)^m'`. -/
theorem F_bound (b s c : ℕ) (hb : 100 < b) (hs : 1 ≤ s) (hc : 1 ≤ c) (hsc : s + c = b)
    (θ₁ θ₂ : ℝ) (L : List (Fin b × Fin b)) (hL : Valid (wph b s θ₁ θ₂) L) :
    ‖Niceness.splitFourier b s c θ₁ θ₂‖ ≤ (15 / 16 : ℝ) ^ (min L.length (cap b)) := by
  sorry

/-- The conjecture's inequality in the form `|F| ≤ exp(-out/C)`, large bases. -/
theorem main_large (b s c : ℕ) (hb : 100 < b) (hs : 1 ≤ s) (hc : 1 ≤ c) (hsc : s + c = b)
    (θ₁ θ₂ : ℝ) : ∃ α : ℝ, ‖Niceness.splitFourier b s c θ₁ θ₂‖ ≤
      Real.exp (-((Niceness.phasesOutside b s c θ₁ θ₂ α (100 / b) : ℕ) : ℝ) / 1024) := by
  sorry

/-- Small bases: the arc has length `≥ 1`, so nothing is outside. -/
theorem outside_small (b s c : ℕ) (hb0 : 0 < b) (hb : b ≤ 100) (hsc : s + c = b)
    (θ₁ θ₂ α : ℝ) : Niceness.phasesOutside b s c θ₁ θ₂ α (100 / b) = 0 := by
  sorry

/-- Every base, in the form `|F| ≤ exp(-out/C)`. -/
theorem main_all (b s c : ℕ) (hb : 2 ≤ b) (hs : 1 ≤ s) (hc : 1 ≤ c) (hsc : s + c = b)
    (θ₁ θ₂ : ℝ) : ∃ α : ℝ, ‖Niceness.splitFourier b s c θ₁ θ₂‖ ≤
      Real.exp (-((Niceness.phasesOutside b s c θ₁ θ₂ α (100 / b) : ℕ) : ℝ) / 1024) := by
  sorry

theorem conj7_holds : Niceness.conj7 := by
  refine ⟨100, 1024, by norm_num, by norm_num, ?_⟩
  intro b s c hb hsc hs hc δ θ₁ θ₂ hF
  obtain ⟨α, hα⟩ := main_all b s c hb hs hc hsc θ₁ θ₂
  refine ⟨α, ?_⟩
  have hb' : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  have h := hF.trans hα
  rw [Real.exp_le_exp] at h
  have : ((Niceness.phasesOutside b s c θ₁ θ₂ α (100 / b) : ℕ) : ℝ) ≤ 1024 * (δ * b) := by
    linarith
  linarith

end Conj7
