import R15F9Field

/-!
# Round 15, the final probe (`R15Axioms`): the type and the axioms of the top

FROZEN FILE (`F12S/DESIGN-ROUND15.md` Part 8), the last module of the final chain; not a leg. It checks the types
of `c12_41_R15 : Field41` and of the half `c12_41b_R15 : Half41b` against their unfolded forms and prints their
axioms. Compiled by the designer over round 14's stub of `R15F9Half`, the two lists hold the placeholder's axiom;
at the end of the round both must be exactly `[propext, Classical.choice, Quot.sound]`. Part of a Lean check of
the assembly of a written proof from named hypotheses, not a Lean proof of conjecture 12.
-/

open F12S F12S.R14

example : Field41 := c12_41_R15
example : Half41b := c12_41b_R15
example : Half41b = (∀ i, 58 ≤ i → NoTwoRun (3 * 2 ^ i + 1)) := rfl
example : Field41 = (∀ i, 23 ≤ i → NoTwoRun (3 * 2 ^ i + 1)) := rfl
#print axioms F12S.R14.c12_41_R15
#print axioms F12S.R14.c12_41b_R15
