import R9F_RoundData

/-! Round 9, leg L9 (builder M): kernel check of round 2 of TL section 2 (Mathlib-free). -/

namespace F12S.R9

theorem l9_rd2_ok : l9_roundOK l9_base l9_rd2 = true := by decide +kernel

end F12S.R9
