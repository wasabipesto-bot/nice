import F12S.Remaining3

/-! Axioms of the C57 discharge and of the theorem with `Remaining3` (expected exactly `propext`,
`Classical.choice`, `Quot.sound`), and the type check of `c12_57_holds` against the field. -/

open F12S F12S.Next

/-- `c12_57_holds` has exactly the type of the field `In59.c12_57`: it fills that field -/
example (I : In59) : In59 := { I with c12_57 := F12S.C57.c12_57_holds }
/-- and of the field `Remaining2.c12_57` -/
example (R : Remaining2) : Remaining2 := { R with c12_57 := F12S.C57.c12_57_holds }

#check @F12S.conj12_of_remaining3
#print axioms F12S.C57.placed_half
#print axioms F12S.C57.placed_both
#print axioms F12S.C57.c12_57_holds
#print axioms F12S.Remaining3.toRemaining2
#print axioms F12S.conj12_of_remaining3
