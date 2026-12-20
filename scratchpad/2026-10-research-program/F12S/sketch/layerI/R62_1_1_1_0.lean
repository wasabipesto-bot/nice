import Row62
open LayerI.C62
/-- the kernel evaluates the checker on (L, N, r, u₀) = (1, 1, 1, 0) (standard axioms only). -/
theorem chk_1_1_1_0 : check62 1 1 1 0 = true := by decide +kernel
/-- c12_62, phase case (L, N, r, u₀) = (1, 1, 1, 0), as a real-number inequality. -/
theorem case_1_1_1_0 : Case62 1 1 1 0 :=
  @case62_of_check 1 1 1 0 chk_1_1_1_0 (by decide) (by decide) (by decide)
#print axioms case_1_1_1_0
