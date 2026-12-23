import R6EncSound

/-! Round 6, leg 4: axioms of the enclosure soundness theorems (expected: at most `propext`, `Classical.choice`,
`Quot.sound`; NOT `Lean.ofReduceBool`, `Lean.trustCompiler`), and one measured row-sized evaluation through
`R6Enc`/`R6EncSound`: a 4,096-term coefficient sum as a real inequality, by `decide +kernel`. -/

namespace F12S.R6.Enc

open Real Finset

#print axioms pi_lo
#print axioms pi_hi
#print axioms sinHiX_sound
#print axioms absSinHiN_sound
#print axioms absSinHi_sound
#print axioms absSinHi_rat
#print axioms coefU_le
#print axioms coefU_sound
#print axioms coef_abs_le_coefU
#print axioms checkS_sound
#print axioms checkB_sound
#print axioms rootLoOK_sound
#print axioms rootHiOK_sound
#print axioms rootLoOKQ_sound
#print axioms rootHiOKQ_sound
#print axioms sqrtLo_sound
#print axioms sqrtHi_sound
#print axioms sqrtLoQ_sound
#print axioms sqrtHiQ_sound
#print axioms logUpOK_sound
#print axioms logLoOK_sound
#print axioms allS_sound

set_option profiler true in
/-- measured row: Σ_{j=1}^{4096} |coef(1/7, 3/1024, j)| ≤ 1.206 (w = 1/7, h = 3/1024) -/
theorem row4096 : ∑ j ∈ Icc (1 : ℕ) 4096, |sin (π * (1 / 7) * (j : ℝ))| * |sin (π * (3 / 1024) * (j : ℝ))| /
    (π ^ 2 * (3 / 1024) * (j : ℝ) ^ 2) ≤ 1206 / 1000 := by
  have := checkS_sound 4096 1 7 3 1024 1206 1000 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by decide +kernel)
  simpa [coefR] using this

#print axioms row4096

end F12S.R6.Enc
