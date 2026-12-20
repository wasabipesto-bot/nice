import Row62
open LayerI.C62
/-- the kernel evaluates the checker on (L, N, r, u₀) = (2, 1, 1, 0) (standard axioms only). -/
theorem chk_2_1_1_0 : check62 2 1 1 0 = true := by decide +kernel
/-- c12_62, phase case (L, N, r, u₀) = (2, 1, 1, 0), as a real-number inequality. -/
theorem case_2_1_1_0 : Case62 2 1 1 0 :=
  @case62_of_check 2 1 1 0 chk_2_1_1_0 (by decide) (by decide) (by decide)
#print axioms case_2_1_1_0
