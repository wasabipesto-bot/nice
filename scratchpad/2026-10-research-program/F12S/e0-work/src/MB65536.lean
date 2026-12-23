import EvalDefs
open F12S.Eval
-- N = 65,536 in ONE declaration (true value ≈ 1.19578; c = 1.21)
theorem m : checkB 1 16 1 7 3 1024 121 100 = true := by decide +kernel
