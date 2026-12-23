import EvalRoot
open F12S.Eval
-- 4,096 sixth-root certificate checks with generator-style rational certificates u/v, v = 2^64
-- (candidates here: rootLo/rootHi, i.e. the same as a generator would print)
theorem m : allS (fun i => and (rootLoOKQ 6 i 7 (rootLo 6 i 7) D) (rootHiOKQ 6 i 7 (rootHi 6 i 7) D)) 64 = true := by
  decide +kernel
