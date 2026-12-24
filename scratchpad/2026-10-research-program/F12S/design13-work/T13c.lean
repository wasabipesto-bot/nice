import R13Chk
/-! timing sample 3: a small block of NB (3) at i = 57: row h = 1, grid indices j = 1, 2 -/
theorem t57 : R13K.chkJ 57 1 2 1 = true := by decide +kernel
