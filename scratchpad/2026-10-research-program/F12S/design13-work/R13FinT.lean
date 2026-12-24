import R13Glue_21
import R13Glue_57

/-! Round 13 design test (not a leg): the pattern of the generated module `R13Fin` (`interval_cases i`, then the
cover of the exponent) on the two exponents whose glue was compiled in the design. A Lean check of the assembly
from named hypotheses, not a Lean proof of conjecture 12. -/

namespace F12S.R13

example {i d x y : ℕ} (hi21 : 21 ≤ i) (hi57 : i ≤ 21) (hrow : F12S.R12.Row39 d x y)
    (hxm : x < 9 * 2 ^ i) (hn : Nec i d (F12S.R12.Zrow d y)) :
    x + 3 = 9 * 2 ^ i ∨ R13K.endsOK i (9 * 2 ^ i) x = true := by
  interval_cases i
  · exact G21.fin hrow hxm hn

example {i d x y : ℕ} (hi21 : 57 ≤ i) (hi57 : i ≤ 57) (hrow : F12S.R12.Row39 d x y)
    (hxm : x < 9 * 2 ^ i) (hn : Nec i d (F12S.R12.Zrow d y)) :
    x + 3 = 9 * 2 ^ i ∨ R13K.endsOK i (9 * 2 ^ i) x = true := by
  interval_cases i
  · exact G57.fin hrow hxm hn

end F12S.R13

#print axioms F12S.R13.G57.fin
