import R7Rows9_1

/-! Round 7, leg 7 (builder F): kernel check of residual row 1 at M = 10^9, part N4 (written by `gen/split9.py`). -/

namespace F12S.R7.C9

open F12S.R6.C69

theorem row9_1_n4 : n4OK cls9 row9_1 = true := by decide +kernel

end F12S.R7.C9
