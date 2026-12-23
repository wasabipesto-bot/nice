import EvalRoot
open F12S.Eval
/-- example: √2 to 19 digits, real statement -/
theorem sqrt2_enc : (26087635650665564424 : ℝ) / (D : ℕ) ≤ Real.sqrt ((2 : ℕ) / (1 : ℕ)) ∧
    Real.sqrt ((2 : ℕ) / (1 : ℕ)) ≤ (26087635650665564425 : ℝ) / (D : ℕ) := by
  refine ⟨?_, ?_⟩
  · exact_mod_cast sqrtLo_sound 2 1 26087635650665564424 (by norm_num) (by decide +kernel)
  · exact_mod_cast sqrtHi_sound 2 1 26087635650665564425 (by norm_num) (by decide +kernel)
example : rootLo 2 2 1 = 26087635650665564424 := by decide +kernel
#print axioms sqrt2_enc
