import EvalDefs
open F12S.Eval
theorem m : checkS 4096 1 7 3 1024 1206 1000 = true := by decide +kernel
