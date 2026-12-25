import R14F1Field
import R15F9Half

/-!
# Rounds 14 and 15, the top (`R15F9Field`): the field `c12_41` from its two halves

FROZEN FILE (`F12S/DESIGN-ROUND14.md` Part 2). No `sorry` of its own. `c12_41_of_halves` is the combination;
`c12_41_R15 : Field41` is the field, from round 14's `c12_41a_R14 : Half41a` (`R14F1Field`) and round 15's
`c12_41b_R15 : Half41b` (`R15F9Half`, a stub until round 15 is built). Part of a Lean check of the assembly of a
written proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open F12S

/-- the combination of the two rounds: one case split on `i ≤ 57` -/
theorem c12_41_of_halves (h14 : Half41a) (h15 : Half41b) : Field41 := by
  intro i hi
  rcases Nat.lt_or_ge i 58 with h | h
  · exact h14 i hi (by omega)
  · exact h15 i h

/-- the field `c12_41` (the type `Field41` is the field's type, `R14Probe`) -/
theorem c12_41_R15 : Field41 := c12_41_of_halves c12_41a_R14 c12_41b_R15

end F12S.R14
