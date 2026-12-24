import R13Chk
/-! timing sample 2: a block of NB (6) at i = 21: 2,500 values of u (2,500 cube roots, 5,000 digit checks) -/
theorem t21 : R13K.chkU 21 2500 100000 = true := by decide +kernel
