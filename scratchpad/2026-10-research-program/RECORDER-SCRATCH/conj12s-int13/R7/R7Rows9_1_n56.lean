import R7Rows9_1

/-! Round 7, leg 7 (builder F): kernel check of residual row 1 at M = 10^9, part N5, N6 (written by `gen/split9.py`). -/

namespace F12S.R7.C9

open F12S.R6.C69

theorem row9_1_n5 : n5OK sq9 pp9 tab9_51_200_44997_1000000 tab9_1_4_1_8 row9_1 = true := by decide +kernel

theorem row9_1_n6 : n6OK sq64_9 tab9_51_200_44997_1000000 tab9_1_4_1_8 row9_1 = true := by decide +kernel

end F12S.R7.C9
