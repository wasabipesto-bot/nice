import Row62
open LayerI.C62
theorem chk_2_1_1_0 : check62 2 1 1 0 = true := by decide +kernel
set_option profiler true
theorem caseC : Case62 2 1 1 0 := @case62_of_check 2 1 1 0 chk_2_1_1_0 (by decide) (le_refl 1) (le_refl 1)
theorem caseD (h : check62 2 1 1 0 = true) : Case62 2 1 1 0 := @case62_of_check 2 1 1 0 h (by decide) (le_refl 1) (le_refl 1)
