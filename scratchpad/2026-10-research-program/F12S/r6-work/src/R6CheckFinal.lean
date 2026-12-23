import R6Final

/-! Round 6, leg 15 check: axioms of J3 (as `c12_69_of_ledger'`) and its parts. Expected: at most `propext`,
`Classical.choice`, `Quot.sound`; no `Lean.ofReduceBool`, no `Lean.trustCompiler`. -/

#check @F12S.R6.c12_69_of_ledger'
#print axioms F12S.R6.c12_69_of_ledger'
#print axioms F12S.R6.line_contra
#print axioms F12S.R6.diag_contra
#print axioms F12S.R6.diag_case
