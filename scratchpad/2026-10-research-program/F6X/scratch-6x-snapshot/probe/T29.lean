import F6X.Defs
open F6A F6X in
theorem t : 3 * 2 ^ 29 ≤ 4 * boundX 29 := by decide +kernel
