import F6X.Defs
open F6A F6X in
theorem t : 3 * 2 ^ 31 ≤ 4 * boundX 31 := by decide +kernel
