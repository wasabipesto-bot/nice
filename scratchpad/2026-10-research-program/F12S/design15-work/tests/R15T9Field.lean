import R14F1Field
import R15T9Half

/-!
# Round 15 design: a test copy of the top (`R15T9Field`)

TEST FILE of the designer, not a leg and not part of the round: `R15F9Field`'s combination over the test copy
`R15T9Half` of the round's new `R15F9Half` (the shared `R15F9Half.olean` of round 14 is not overwritten by the
design). Part of a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of
conjecture 12.
-/

namespace F12S.R14

open F12S

theorem c12_41_test : Field41 := by
  intro i hi
  rcases Nat.lt_or_ge i 58 with h | h
  · exact c12_41a_R14 i hi (by omega)
  · exact c12_41b_R15 i h

end F12S.R14
