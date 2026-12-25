import R15T9Field

/-!
# Round 15 design: the probe of the frozen top (`R15Probe`)

SKETCH FILE (`F12S/DESIGN-ROUND15.md` Part 2), not a leg. Compiled by the designer over the test copies
`R15T9Half` (the text of the round's `R15F9Half`) and `R15T9Field` (the top over it): the type of the top is
`Field41`, the half is `Half41b`, and the axioms of the top are printed (with the stubs in place the list
contains the placeholder's axiom; after the round it must be `[propext, Classical.choice, Quot.sound]`). Part of a Lean check
of the assembly of a written proof from named hypotheses, not a Lean proof of conjecture 12.
-/

open F12S F12S.R14

example : Field41 := c12_41_test
example : Half41b := c12_41b_R15
example : Half41b = (∀ i, 58 ≤ i → NoTwoRun (3 * 2 ^ i + 1)) := rfl
example : Field41 = (∀ i, 23 ≤ i → NoTwoRun (3 * 2 ^ i + 1)) := rfl
#print axioms c12_41_test
#print axioms F12S.R15.c12_41b_legs
#print axioms F12S.R15.tab_complete41
#print axioms F12S.R15.v2_T58p
#print axioms Lumen.ThreeDyadic.diagonal
