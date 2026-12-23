import EvalSum

/-! The measured row with N = 8192, as a real inequality, through the proved evaluator. -/

namespace F12S.Eval
open Real Finset

set_option maxRecDepth 100000 in
theorem row8192 :
    ∑ j ∈ Icc (1 : ℕ) 8192, |sin (π * (1 / 7) * (j : ℝ))| * |sin (π * (3 / 1024) * (j : ℝ))| /
        (π ^ 2 * (3 / 1024) * (j : ℝ) ^ 2) ≤ 1208 / 1000 := by
  have := checkS_sound 8192 1 7 3 1024 1208 1000 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by decide +kernel)
  simpa [coefR] using this

end F12S.Eval
