import R7Data9
import R7Tables9

/-! Round 7, leg 7 (builder F): kernel checks of the shared data and the coefficient tables of the residual rows at M = 10^9, part A. -/

namespace F12S.R7.C9

open F12S.R6.C69

set_option maxRecDepth 100000

theorem sq9_ok : sqOK sq9 = true := by decide +kernel

theorem sq64_9_ok : sq64OK sq64_9 = true := by decide +kernel

theorem tab9_51_200_44997_1000000_ok : tabOK sq9 tab9_51_200_44997_1000000 = true := by decide +kernel

theorem tab9_13_50_34999_250000_ok : tabOK sq9 tab9_13_50_34999_250000 = true := by decide +kernel

theorem tab9_17_50_14999_250000_ok : tabOK sq9 tab9_17_50_14999_250000 = true := by decide +kernel

theorem tab9_117_200_314991_1000000_ok : tabOK sq9 tab9_117_200_314991_1000000 = true := by decide +kernel

end F12S.R7.C9
