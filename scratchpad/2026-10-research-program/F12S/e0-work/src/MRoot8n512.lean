import EvalRoot
open F12S.Eval
-- 512 roots x^(1/8), x = i/7, both sides computed and certificate-checked by the kernel
theorem m : allS (fun i => and (rootLoOK 8 i 7 (rootLo 8 i 7)) (rootHiOK 8 i 7 (rootHi 8 i 7))) 512 = true := by
  decide +kernel
