/-! Probe: does the kernel accelerate Nat.pow / shifts at large exponents? -/
theorem pA : (2 ^ 16777216) % 3 = 1 := by decide +kernel
theorem sA : ((1 <<< 201326592) >>> 201326591) = 2 := by decide +kernel
