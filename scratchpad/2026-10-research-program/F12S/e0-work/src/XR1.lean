import EvalRoot
open F12S.Eval
-- certificate checks only (cheap stand-in candidates), 4,096
theorem m : allS (fun i => rootLoOK 8 i 7 (Nat.mul i 1000)) 4096 = true := by decide +kernel
