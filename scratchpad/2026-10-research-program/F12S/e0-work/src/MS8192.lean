import EvalDefs
open F12S.Eval
theorem m : checkS 8192 1 7 3 1024 1208 1000 = true := by decide +kernel
