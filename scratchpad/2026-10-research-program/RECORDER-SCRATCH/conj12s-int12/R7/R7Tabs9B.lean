import R7Data9
import R7Tables9

/-! Round 7, leg 7 (builder F): kernel checks of the shared data and the coefficient tables of the residual rows at M = 10^9, part B. -/

namespace F12S.R7.C9

open F12S.R6.C69

set_option maxRecDepth 100000

theorem tab9_153_200_134991_1000000_ok : tabOK sq9 tab9_153_200_134991_1000000 = true := by decide +kernel

theorem tab9_1_4_1_8_ok : tabOK sq9 tab9_1_4_1_8 = true := by decide +kernel

theorem tab9_19_250_7_125_ok : tabOK sq9 tab9_19_250_7_125 = true := by decide +kernel

theorem tab9_3_25_3_100_ok : tabOK sq9 tab9_3_25_3_100 = true := by decide +kernel

theorem tab9_4_25_1_25_ok : tabOK sq9 tab9_4_25_1_25 = true := by decide +kernel

end F12S.R7.C9
