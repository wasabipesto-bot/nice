import EvalSum

/-! The measured row with N = 512, as a real inequality, through the proved evaluator. -/

namespace F12S.Eval
open Real Finset

set_option maxRecDepth 100000 in
theorem row512 :
    ∑ j ∈ Icc (1 : ℕ) 512, |sin (π * (1 / 7) * (j : ℝ))| * |sin (π * (3 / 1024) * (j : ℝ))| /
        (π ^ 2 * (3 / 1024) * (j : ℝ) ^ 2) ≤ 1182 / 1000 := by
  have := checkS_sound 512 1 7 3 1024 1182 1000 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by decide +kernel)
  simpa [coefR] using this

end F12S.Eval
