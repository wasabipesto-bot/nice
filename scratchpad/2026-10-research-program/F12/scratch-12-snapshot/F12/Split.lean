import F12.Defs

/-!
# The median split and the half-sample lemma (BLUEPRINT-F12 §3.4–3.5; XII5 Lemma 4, XII7 Lemmas H, S)
-/

namespace F12

open Finset WeylTop

/-- **Median split** (XII5 Lemma 4, without distinctness and with `|I|, |J| ≥ T/2` only). -/
theorem median_split (T : ℕ) (a b : ℕ → ℕ) :
    ∃ I J : Finset ℕ, I ⊆ range T ∧ J ⊆ range T ∧ T ≤ 2 * I.card ∧ T ≤ 2 * J.card ∧
      ((∀ i ∈ I, ∀ j ∈ J, b j ≤ a i) ∨ (∀ i ∈ I, ∀ j ∈ J, a i < b j)) := by
  sorry

/-- the pointwise majorant behind the half-sample lemma, `β = 7/10` -/
theorem majorant_unit {w : ℂ} (hw : ‖w‖ = 1) :
    w.re ≤ 99 / 280 + 1 / 2 * w.re + 5 / 28 * (w ^ 2).re ∧
      0 ≤ 99 / 280 + 1 / 2 * w.re + 5 / 28 * (w ^ 2).re := by
  sorry

/-- **Half-sample lemma** (XII7 Lemma H with `β = 7/10` in place of `1/√2`): a sub-sum of unit
vectors is controlled by the first two moments of the whole sample. -/
theorem half_sample (T : ℕ) (w : ℕ → ℂ) (hw : ∀ i, ‖w i‖ = 1) {I : Finset ℕ} (hI : I ⊆ range T) :
    ‖∑ i ∈ I, w i‖ ≤ 99 / 280 * T + 1 / 2 * ‖∑ i ∈ range T, w i‖
      + 5 / 28 * ‖∑ i ∈ range T, w i ^ 2‖ := by
  sorry

/-- if no integer within `R` of `z` is divisible by `m`, then `‖z/m‖ ≥ (R+1)/m` -/
theorem distInt_ge {m : ℕ} (hm : 0 < m) {z : ℤ} {R : ℕ}
    (hR : ∀ r : ℤ, |r| ≤ R → ¬ (m : ℤ) ∣ z - r) :
    ((R : ℝ) + 1) / m ≤ distInt ((z : ℝ) / m) := by
  sorry

/-- **XII7 Lemma S**: the progression `(l + i s) mod m`, read on the circle `ℝ/bℤ`, `b = m + 1`:
its `h`-th moment is a geometric sum up to `2πhT/b`. -/
theorem ap_sum {m T : ℕ} (hm : 2 ≤ m) (l s h : ℕ) :
    ‖∑ i ∈ range T, ee ((h : ℝ) * (((l + i * s) % m : ℕ) : ℝ) / ((m : ℝ) + 1))‖
      ≤ ‖∑ i ∈ range T, ee ((h : ℝ) * l / m + (h : ℝ) * s / m * i)‖
        + 2 * Real.pi * h * T / ((m : ℝ) + 1) := by
  sorry

theorem ap_sum_small {m T : ℕ} (hm : 2 ≤ m) (l s h R : ℕ)
    (hR : ∀ r : ℤ, |r| ≤ R → ¬ (m : ℤ) ∣ (h : ℤ) * s - r) :
    ‖∑ i ∈ range T, ee ((h : ℝ) * (((l + i * s) % m : ℕ) : ℝ) / ((m : ℝ) + 1))‖
      ≤ (m : ℝ) / (2 * ((R : ℝ) + 1)) + 2 * Real.pi * h * T / ((m : ℝ) + 1) := by
  sorry

end F12
