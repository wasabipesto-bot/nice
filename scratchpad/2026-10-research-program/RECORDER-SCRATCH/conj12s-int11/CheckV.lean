import F12S.PropV

/-! Axioms of the discharged field `propV` (expected: `propext`, `Classical.choice`, `Quot.sound`, or fewer). -/

#check @F12S.propV_holds
#print axioms F12S.propV_holds

/-! Cross-check by evaluation (independent of the proof): no `n < 2000` is nice in bases 2, 3, 6, 7, 11;
69 is nice in base 10. Expected: `[(2, []), (3, []), (6, []), (7, []), (11, [])]` and `[69]`. -/
#eval [2, 3, 6, 7, 11].map fun b => (b, (List.range 2000).filter fun n => decide (Niceness.Nice b n))
#eval (List.range 2000).filter fun n => decide (Niceness.Nice 10 n)
