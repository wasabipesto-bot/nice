import R9F_RoundData

/-! Round 9, leg L9 (builder M): kernel check of the shared data of the rounds (Mathlib-free). -/

namespace F12S.R9

theorem l9_base_ok : l9_baseOK l9_base = true := by decide +kernel

end F12S.R9
