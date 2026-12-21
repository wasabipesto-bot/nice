import F12S.Remaining6
import F12S.Remaining7
import F12S.Remaining9
import F12S.Remaining10
import F12S.Remaining11
import F12S.Next.C56

/-! Axioms of the twelve forms of the main theorem (`conj12_of_inputs`, `conj12_of_remaining`,
`conj12_of_remaining2` … `conj12_of_remaining11`), of every discharged or proved statement, and of the maps between
`Remaining7` … `Remaining11`. Expected for each line: exactly `propext`, `Classical.choice`, `Quot.sound`.
`build-all.sh` counts the lines (54). -/

open F12S

/-- `c12_55n_holds` has exactly the type of the field `In55.c12_55n`: it fills that field -/
example (N : F12S.C55.In55) : F12S.C55.In55 := { N with c12_55n := F12S.C55.N.c12_55n_holds }

#check @F12S.conj12_of_remaining6
#check @F12S.conj12_of_remaining7
#check @F12S.conj12_of_remaining8
#check @F12S.conj12_of_remaining9
#check @F12S.conj12_of_remaining10
#check @F12S.conj12_of_remaining11

#print axioms F12S.conj12_of_inputs
#print axioms F12S.conj12_of_remaining
#print axioms F12S.conj12_of_remaining2
#print axioms F12S.conj12_of_remaining3
#print axioms F12S.conj12_of_remaining4
#print axioms F12S.conj12_of_remaining5
#print axioms F12S.conj12_of_remaining6
#print axioms F12S.conj12_of_remaining7
#print axioms F12S.conj12_of_remaining8
#print axioms F12S.conj12_of_remaining9
#print axioms F12S.conj12_of_remaining10
#print axioms F12S.conj12_of_remaining11

#print axioms F12S.endpoints
#print axioms F12S.propV_holds
#print axioms F12S.C70.c12_70_holds
#print axioms F12S.Next.c12_59_holds
#print axioms F12S.Next.c12_63_holds
#print axioms F12S.Next.C56.c12_56_holds
#print axioms F12S.Next.c12_0_holds
#print axioms F12S.C57.c12_57_holds
#print axioms F12S.C55.c12_55_holds
#print axioms F12S.C55.N.c12_55n_holds
#print axioms F12S.C43.c12_43L0_holds
#print axioms Lumen.FiniteSquare.small_square
#print axioms F12S.c12_65a_holds
#print axioms F12S.C55.c12_55_holds'
#print axioms F12S.Smooth.smooth_big
#print axioms F12S.Smooth.c12_45_holds'
#print axioms F12S.Smooth.c12_46_holds'
#print axioms F12S.remaining8_of_remaining7
#print axioms F12S.remaining8_of_remaining9
#print axioms F12S.remaining9_of_remaining8
#print axioms F12S.c12_55f_of_shapes
#print axioms F12S.f62_of_units
#print axioms Lumen.Dyadic.no_long
#print axioms Lumen.Dyadic.c12_37
#print axioms Lumen.Seven.no_long
#print axioms Lumen.Seven.c12_58
#print axioms F12S.c12_37_of_six
#print axioms F12S.c12_58_of_six
#print axioms F12S.remaining9_of_remaining10
#print axioms F12S.remaining10_of_remaining9
#print axioms Lumen.Mixed.c12_46r
#print axioms Lumen.Mixed.c12_45r
#print axioms Lumen.FourThree.c12_38
#print axioms Lumen.FourThree.no_long
#print axioms Lumen.UnitPairs.wide
#print axioms Lumen.UnitPairs.c12_65b
#print axioms F12S.c12_65b_of_ordinary
#print axioms F12S.c12_38_of_six
#print axioms F12S.c12_46r_of_six
#print axioms F12S.c12_45r_of_six
#print axioms F12S.remaining10_of_remaining11
#print axioms F12S.remaining11_of_remaining10
