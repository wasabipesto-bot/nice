import R6IntH
import R6M3

/-!
# R6IntM3 (builder D, leg D-INT): the closing compile once `build/R6M3.olean` exists

`Niceness.conj12` from the 19 hypotheses of `Remaining12` alone: the field `c12_69` is supplied by the round-6 ledger,
checked by the kernel (`F12S.R6.c12_69_M3`, `R6M3.lean`). In the package this is `F12S/Remaining12M3.lean`
(imports `F12S.Remaining12` instead of `R6IntH`).
-/

namespace F12S

/-- conjecture 12 from `Remaining12`, with `c12_69` replaced by its numeric ledger (built, not audited) -/
theorem conj12_of_remaining12_M3 (R : Remaining12) : Niceness.conj12 :=
  conj12_of_remaining12 R F12S.R6.c12_69_M3

end F12S

#print axioms F12S.conj12_of_remaining12_M3
