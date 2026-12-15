import F6X.Defs
open F6A F6X in
theorem t : 3 * 2 ^ 35 ≤ 4 * boundX 35 := by decide +kernel
