import R9C6Phase17

/-!
# Round 9, leg L11, part 18: bookkeeping for the comparison with `lhs62` (`R9C6Phase18`)
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

theorem l11_coef_abs (w h : ℝ) (j : ℤ) : |coef w h j| = |coef w h (|j|)| := by
  rcases abs_cases j with ⟨h1, _⟩ | ⟨h1, _⟩
  · rw [h1]
  · rw [h1, coef_even]

/-- `Σ_{j<32} 2x_{(j+1)n} ≤ u` -/
theorem l11_line_weights' {w h : ℝ} (hh : 0 < h) {n : ℤ} (hn : n ≠ 0) :
    ∑ j ∈ range 32, 2 * |coef w h (((j : ℤ) + 1) * n)| ≤ ∑' j : ℤ, if j = 0 then 0 else |coef w h j| := by
  have hN : 1 ≤ n.natAbs := Int.natAbs_pos.mpr hn
  refine le_trans (le_of_eq ?_) (l11_line_weights (w := w) hh hN)
  have hIcc : (Icc (1 : ℕ) 32) = Ico 1 33 := by ext k; simp; omega
  rw [hIcc, sum_Ico_eq_sum_range]
  apply sum_congr rfl
  intro j _
  congr 1
  rw [l11_coef_abs w h (((j : ℤ) + 1) * n)]
  congr 2
  push_cast
  rw [abs_mul, abs_of_nonneg (by positivity : (0 : ℤ) ≤ (j : ℤ) + 1)]
  ring

/-- `wt (j+1) N = 2 x_{(j+1)n}` -/
theorem l11_wt_succ {n : ℤ} (hn : n ≠ 0) (j : ℕ) :
    LayerI.C62.wt (j + 1) n.natAbs = 2 * |coef LayerI.C62.wR LayerI.C62.hR (((j : ℤ) + 1) * n)| := by
  unfold LayerI.C62.wt
  rw [if_neg (by omega)]
  have := l11_xR_eq (k := j + 1) (by omega) hn
  push_cast at this
  rw [this]

end F12S.R9
