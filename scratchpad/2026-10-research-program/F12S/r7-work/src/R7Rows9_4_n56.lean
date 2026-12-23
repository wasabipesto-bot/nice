import R7Rows9_4

/-! Round 7, leg 7 (builder F): kernel check of residual row 4 at M = 10^9, part N5, N6 (written by `gen/split9.py`). -/

namespace F12S.R7.C9

open F12S.R6.C69

theorem row9_4_n5 : n5OK sq9 pp9 tab9_117_200_314991_1000000 tab9_4_25_1_25 row9_4 = true := by decide +kernel

theorem row9_4_n6 : n6OK sq64_9 tab9_117_200_314991_1000000 tab9_4_25_1_25 row9_4 = true := by decide +kernel

end F12S.R7.C9
