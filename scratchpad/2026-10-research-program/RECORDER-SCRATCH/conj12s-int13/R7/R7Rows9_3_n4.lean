import R7Rows9_3

/-! Round 7, leg 7 (builder F): kernel check of residual row 3 at M = 10^9, part N4 (written by `gen/split9.py`). -/

namespace F12S.R7.C9

open F12S.R6.C69

theorem row9_3_n4 : n4OK cls9 row9_3 = true := by decide +kernel

end F12S.R7.C9
