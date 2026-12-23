import EvalRoot
open F12S.Eval
-- 4,096 log certificate checks with supplied exponents (stand-in a = 0 lower with q = 1, a = 12·256 upper)
theorem m : allS (fun i => and (logLoOK 256 i 1 0) (logUpOK 256 i 7 3072)) 4096 = true := by
  decide +kernel
/-- example: log₂ 3 ∈ [405/256, 406/256], real statement -/
theorem log3 : (405 : ℝ) / 256 ≤ Real.logb 2 ((3 : ℕ) / (1 : ℕ)) ∧ Real.logb 2 ((3 : ℕ) / (1 : ℕ)) ≤ (406 : ℝ) / 256 := by
  refine ⟨?_, ?_⟩
  · exact_mod_cast logLoOK_sound 256 3 1 405 (by norm_num) (by norm_num) (by decide +kernel)
  · exact_mod_cast logUpOK_sound 256 3 1 406 (by norm_num) (by norm_num) (by norm_num) (by decide +kernel)
#print axioms log3
