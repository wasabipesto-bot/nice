import C6K2.G19
/-! C6-KERNEL2, k = 19: kernel checks (one declaration per equation). -/
set_option maxRecDepth 100000
theorem k19w : (C6K2.word2 19 209715 k19n == k19c0) = true := by decide +kernel
theorem k19s1 : (C6K2.runL 19 k19c1_L k19c0 == k19c1) = true := by decide +kernel
theorem k19f : C6K2.fin 19 209715 314573 k19n k19c1 = true := by decide +kernel
#print axioms k19f
