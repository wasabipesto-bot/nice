import Row62
open LayerI.C62
/-- the kernel evaluates the checker on (L, N, r, u₀) = (1, 4, 5, 2) (standard axioms only). -/
theorem chk_1_4_5_2 : check62 1 4 5 2 = true := by decide +kernel
/-- c12_62, phase case (L, N, r, u₀) = (1, 4, 5, 2), as a real-number inequality. -/
theorem case_1_4_5_2 : Case62 1 4 5 2 :=
  @case62_of_check 1 4 5 2 chk_1_4_5_2 (by decide) (by decide) (by decide)
#print axioms case_1_4_5_2
