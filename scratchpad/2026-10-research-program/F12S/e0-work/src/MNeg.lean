import EvalDefs
open F12S.Eval
-- must FAIL: true value 1.19389…, c = 1.1938 (0.0083 % below the true value 1.193895)
theorem m : checkB 1 12 1 7 3 1024 11938 10000 = true := by decide +kernel
