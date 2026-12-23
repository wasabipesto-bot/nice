import EvalDefs
open F12S.Eval
-- N = 65,536 as four declarations of 16,384 (block bounds 1.21 each, only the cost is measured)
theorem m1 : checkB 1 14 1 7 3 1024 121 100 = true := by decide +kernel
theorem m2 : checkB 16385 14 1 7 3 1024 121 100 = true := by decide +kernel
theorem m3 : checkB 32769 14 1 7 3 1024 121 100 = true := by decide +kernel
theorem m4 : checkB 49153 14 1 7 3 1024 121 100 = true := by decide +kernel
