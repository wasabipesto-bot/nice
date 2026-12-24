import F12S.Remaining12
import R6M3

/-!
# F12S.Remaining12M3: conjecture 12 from `Remaining12`, with `c12_69` supplied by round 6's Lean theorem

`Niceness.conj12` from the 19 hypotheses of `Remaining12` alone: the field `c12_69` is `F12S.R6.c12_69_M3`
(`R6/R6M3.lean`), proved in Lean from its numeric ledger, checked by the kernel. State: the stand-alone theorem
is audited (`AUDIT-R6.md`); integrated in round INT11; integration audit pending.
The package remains a Lean check of the assembly of conjecture 12 from named hypotheses, not a Lean proof of
conjecture 12.
-/

namespace F12S

/-- conjecture 12 from `Remaining12`, with `c12_69` from round 6's `c12_69_M3` -/
theorem conj12_of_remaining12_M3 (R : Remaining12) : Niceness.conj12 :=
  conj12_of_remaining12 R F12S.R6.c12_69_M3

end F12S

#print axioms F12S.conj12_of_remaining12_M3
