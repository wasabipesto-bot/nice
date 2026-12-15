/-! Probe: largest numeral the kernel accepts by default (bits 2^e - 1 + 2). -/
theorem b26 : ((1 <<< 67108864) >>> 67108863) = 2 := by decide +kernel
theorem b27 : ((1 <<< 134217728) >>> 134217727) = 2 := by decide +kernel
theorem b28 : ((1 <<< 268435456) >>> 268435455) = 2 := by decide +kernel
theorem b29 : ((1 <<< 536870912) >>> 536870911) = 2 := by decide +kernel
theorem b30 : ((1 <<< 1073741824) >>> 1073741823) = 2 := by decide +kernel
theorem b31 : ((1 <<< 2147483648) >>> 2147483647) = 2 := by decide +kernel
