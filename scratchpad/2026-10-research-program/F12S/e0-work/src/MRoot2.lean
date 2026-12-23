import EvalRoot
open F12S.Eval
-- 4,096 roots x^(1/2), x = i/7, both sides computed and certificate-checked by the kernel
theorem m : allS (fun i => and (rootLoOK 2 i 7 (rootLo 2 i 7)) (rootHiOK 2 i 7 (rootHi 2 i 7))) 4096 = true := by
  decide +kernel
