import R7Data9
import R6Data69

/-! Round 7, leg C-R7 (builder C): F's shared data at `10⁹` equals D's (Mathlib-free, by the kernel). -/

namespace F12S.R7

set_option maxRecDepth 100000

theorem pp9_eq : C9.pp9 = R6.C69.pp69 := by decide +kernel
theorem cls9_eq : C9.cls9 = R6.C69.cls69 := by decide +kernel

end F12S.R7
