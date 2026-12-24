import R13Chk
/-! timing sample 1: parts of NB (3) at i = 27: row 1 (j = 1..17), row 2 (j = 1..24 of 143), row 3 (j = 1..17) -/
theorem t27a : R13K.chkJ 27 1 17 1 = true := by decide +kernel
theorem t27b : R13K.chkJ 27 2 24 1 = true := by decide +kernel
theorem t27c : R13K.chkJ 27 3 17 1 = true := by decide +kernel
