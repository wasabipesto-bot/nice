import EvalDefs
-- is Nat.log2 accelerated in the kernel? (it would take 3,000 / 30,000 unfoldings otherwise)
theorem a1 : Nat.log2 (Nat.pow 2 3000) = 3000 := by decide +kernel
