import EvalRoot
open F12S.Eval
-- Newton only, 512 roots, summed
theorem m : Nat.ble (sumS (fun i => rootLo 8 i 7) 512) 0 = false := by decide +kernel
