/-! Probe: k = 25 and k = 26 sized numerals (S = 26·2^25 = 872,415,232 bits; 27·2^26 = 1,811,939,328 bits), default limit;
2^30 and 2^30 + 1 bits. -/
theorem q25 : ((1 <<< 872415232) >>> 872415231) = 2 := by decide +kernel
theorem q26 : ((1 <<< 1811939328) >>> 1811939327) = 2 := by decide +kernel
theorem e30a : ((1 <<< 1073741823) >>> 1073741822) = 2 := by decide +kernel
theorem e30b : ((1 <<< 1073741824) >>> 1073741823) = 2 := by decide +kernel
