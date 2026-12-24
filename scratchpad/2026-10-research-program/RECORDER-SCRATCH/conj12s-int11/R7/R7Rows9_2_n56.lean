import R7Rows9_2

/-! Round 7, leg 7 (builder F): kernel check of residual row 2 at M = 10^9, part N5, N6 (written by `gen/split9.py`). -/

namespace F12S.R7.C9

open F12S.R6.C69

theorem row9_2_n5 : n5OK sq9 pp9 tab9_13_50_34999_250000 tab9_19_250_7_125 row9_2 = true := by decide +kernel

theorem row9_2_n6 : n6OK sq64_9 tab9_13_50_34999_250000 tab9_19_250_7_125 row9_2 = true := by decide +kernel

end F12S.R7.C9
