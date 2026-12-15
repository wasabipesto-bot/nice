/-! Probe: Nat.mul with a result above 2^24 bits (small factor; big × big). -/
theorem mA : (((1 <<< 201326592) * 3) >>> 201326592) = 3 := by decide +kernel
theorem mB : (((1 <<< 20000000) * (1 <<< 20000000)) >>> 40000000) = 1 := by decide +kernel
theorem aA : (((1 <<< 201326592) + (1 <<< 201326592) - 1) >>> 201326592) = 1 := by decide +kernel
