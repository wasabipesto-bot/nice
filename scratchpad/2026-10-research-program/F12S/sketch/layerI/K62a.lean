import C62Check
open LayerI.C62
set_option profiler true
set_option profiler.threshold 50
theorem k_2_1 : check62 2 1 1 0 = true := by decide +kernel
