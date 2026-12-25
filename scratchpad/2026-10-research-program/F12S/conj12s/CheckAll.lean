import F12S.Remaining6
import F12S.Remaining7
import F12S.Remaining9
import F12S.Remaining10
import F12S.Remaining11
import F12S.Next.C56
import F12S.Remaining12
import F12S.Remaining12M3
import F12S.Remaining13
import F12S.Remaining14
import R6Link
import R7Link
import R8SLink
import R7Rows9Ok
import R7Lines9
import F12S.Remaining15
import F12S.Remaining16
import F12S.Remaining17
import F12S.Remaining18
import F12S.Remaining19
import F12S.Remaining20
import R13S4Loops
import R13Fin
import R11OddEnds
import R12K1Count
import R12K5aScal
import R12F2NoEnd
import R9A1Master
import R9B2Split
import R9B4Line
import R9C1Fej
import R9C2Alg
import R9C5Tent
import R9D2Arcs
import R9D3Shift
import R9D3Master
import R9F_RoundLedger

/-! Axioms of the twenty-two forms of the main theorem (`conj12_of_inputs`, `conj12_of_remaining`,
`conj12_of_remaining2` … `conj12_of_remaining20`, with `conj12_of_remaining12_M3`), of every discharged or proved
statement, of the maps between `Remaining7` … `Remaining20`, of the nine theorems of rounds 6 to 15 that replace the
fields `c12_69`, `c12_63i`, `c12_55s`, `c12_62`, `c12_32`, `c12_34`, `c12_39`, `c12_40`, `c12_41` (`F12S.R6.c12_69_M3`,
`F12S.R7.c12_63i_M3`, `F12S.R8.S.c12_55s_M3`, `F12S.R9.c12_62_M3`, `F12S.R10.c12_32_R10`, `F12S.R11.c12_34_R11`,
`F12S.R12.c12_39_R12`, `F12S.R13.c12_40_R13`, `F12S.R14.c12_41_R15` from the halves `F12S.R14.c12_41a_R14` and
`F12S.R14.c12_41b_R15`) and of the
main intermediate results their auditors listed (`AUDIT-R6.md` §8 item 4, `AUDIT-R7.md` §8 item 5, `AUDIT-R8.md`
"For phase 2"; for round 9 the main results of its `R9CheckAllA`; for rounds 11 and 12 those of their phase-2
axiom lists, among them round 12's primed `count2'` and `k1_count2_false`, the negation of the frozen `count2`), with the links of each round's field types to the package's fields. Expected for each line: a
subset of `propext`, `Classical.choice`, `Quot.sound` (INT11: a subset is accepted, e.g. `rows69_survData` is
`[propext]`), or "does not depend on any axioms" (counted separately). `build-all.sh` counts the lines (181). -/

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

-- INT11: rounds 6, 7, 8 (`Remaining12` … `Remaining14`)
#check @F12S.conj12_of_remaining12
#check @F12S.conj12_of_remaining12_M3
#check @F12S.conj12_of_remaining13
#check @F12S.conj12_of_remaining14
#check @F12S.R6.c12_69_M3
#check @F12S.R7.c12_63i_M3
#check @F12S.R8.S.c12_55s_M3

#print axioms F12S.conj12_of_remaining12
#print axioms F12S.conj12_of_remaining12_M3
#print axioms F12S.conj12_of_remaining13
#print axioms F12S.conj12_of_remaining14
#print axioms F12S.remaining11_of_remaining12
#print axioms F12S.remaining12_of_remaining11
#print axioms F12S.remaining12_of_remaining13
#print axioms F12S.remaining13_of_remaining12
#print axioms F12S.remaining13_of_remaining14
#print axioms F12S.remaining14_of_remaining13

#print axioms F12S.R6.c12_69_M3
#print axioms F12S.R7.c12_63i_M3
#print axioms F12S.R8.S.c12_55s_M3

-- round 6 (AUDIT-R6.md §8 item 4)
#print axioms F12S.R6.c12_69_of_ledger'
#print axioms F12S.R6.c12_69_of_parts
#print axioms F12S.R6.rows69_ok
#print axioms F12S.R6.completeOK_rows69
#print axioms F12S.R6.rows69_survData
#print axioms F12S.R6.C69.complete_of_ok
#print axioms F12S.R6.C69.row_ok_of_pieces'
#print axioms F12S.R6.C69.row69_ok_of
#print axioms F12S.R6.LC.lines_cover_of_survData
#print axioms F12S.R6.L4.lines69_ok
#print axioms F12S.R6.cover69
#print axioms F12S.R6.row_sound'
#print axioms F12S.R6.fixed_line'
#print axioms F12S.R6.line_contra
#print axioms F12S.R6.diag_contra
#print axioms F12S.R6.no_4_4_4_8
#print axioms F12S.R6.step_dvd
#print axioms F12S.link69
#print axioms F12S.link69'

-- round 7 (AUDIT-R7.md §8 item 5 and Phase 2)
#print axioms F12S.R7.c12_63i_M3_of
#print axioms F12S.R7.c12_63i_M3_of69
#print axioms F12S.R7.c12_63i_of_parts
#print axioms F12S.R7.c12_63i_of_ledger'
#print axioms F12S.R7.field69big_of_ledger'
#print axioms F12S.R7.c12_63i_of
#print axioms F12S.R7.ledger63_of_parts
#print axioms F12S.R7.row_soundM
#print axioms F12S.R7.line_excludesM
#print axioms F12S.R7.fixed_lineM
#print axioms F12S.R7.C9.row_okM_of_check
#print axioms F12S.R7.C9.line_okM_of_check
#print axioms F12S.R7.LC9.cover63_of_B
#print axioms F12S.R7.rows9_ok
#print axioms F12S.R7.resid9_rs9
#print axioms F12S.R7.C9.lines9_ok
#print axioms F12S.R7.h9_rs9
#print axioms F12S.R7.LC9.cover63_rows69
#print axioms F12S.R7.pp9_eq
#print axioms F12S.R7.cls9_eq
#print axioms F12S.link63
#print axioms F12S.link63'
#print axioms F12S.link67
#print axioms F12S.link68

-- round 8 (AUDIT-R8.md "For phase 2" and Phase 2)
#print axioms F12S.R8.S.c12_55s_M3_of
#print axioms F12S.R8.S.c12_55s_of_ledger
#print axioms F12S.R8.S.stage_pass2_closed
#print axioms F12S.R8.S.t1_closed
#print axioms F12S.R8.S.t2_closed
#print axioms F12S.R8.S.s3r_of_ledger
#print axioms F12S.R8.S.C55.ledger55_holds
#print axioms F12S.R8.S.C55.rowErr_of_check
#print axioms F12S.R8.S.C55.complete55
#print axioms F12S.R8.S.test_sep_full
#print axioms F12S.R8.S.test_extract'
#print axioms F12S.R8.S.lemmaF_ii
#print axioms F12S.R8.S.hFi_026
#print axioms F12S.R8.S.stage_cross_H
#print axioms F12S.R8.S.stage_pair_H
#print axioms F12S.R8.S.cross_runs
#print axioms F12S.R8.S.middle_runs
#print axioms F12S.link55s
#print axioms F12S.link55s'

-- round 9: `Remaining15`, `F12S.R9.c12_62_M3` and main results of `R9CheckAllA`
#check @F12S.conj12_of_remaining15
#check @F12S.R9.c12_62_M3
#print axioms F12S.conj12_of_remaining15
#print axioms F12S.remaining14_of_remaining15
#print axioms F12S.remaining15_of_remaining14
#print axioms F12S.R9.c12_62_M3
#print axioms F12S.R9.c12_62_of_ledger
#print axioms F12S.R9.c12_62_M3_of
#print axioms F12S.R9.c12_62_M3_of_C6
#print axioms F12S.R9.ledger62
#print axioms F12S.R9.l6_cover
#print axioms F12S.R9.l9_rounds_ok
#print axioms F12S.R9.P62.progs_ok
#print axioms F12S.R9.two_shift
#print axioms F12S.R9.short_line
#print axioms F12S.R9.phase_main
#print axioms F12S.R9.small4_not_long

-- round 10 (stage 16): `Remaining16`, `F12S.R10.c12_32_R10`; the field `c12_32` has exactly the type `Field32`
example (R : F12S.Remaining11) : F12S.R10.Field32 := R.c12_32
example (R : F12S.Remaining11) : F12S.Remaining11 := { R with c12_32 := F12S.R10.c12_32_R10 }
#check @F12S.conj12_of_remaining16
#check @F12S.R10.c12_32_R10
#print axioms F12S.conj12_of_remaining16
#print axioms F12S.remaining15_of_remaining16
#print axioms F12S.remaining16_of_remaining15
#print axioms F12S.R10.c12_32_R10
#print axioms F12S.R10.field32_of_ends
#print axioms F12S.R10.even_ends
#print axioms F12S.R10.odd_ends

-- rounds 11 and 12 (INT12): `Remaining17`, `Remaining18`; the fields `c12_34`, `c12_39` have exactly the types
-- `Field34`, `Field39`
example (R : F12S.Remaining11) : F12S.R11.Field34 := R.c12_34
example (R : F12S.Remaining11) : F12S.Remaining11 := { R with c12_34 := F12S.R11.c12_34_R11 }
example (R : F12S.Remaining11) : F12S.R12.Field39 := R.c12_39
example (R : F12S.Remaining11) : F12S.Remaining11 := { R with c12_39 := F12S.R12.c12_39_R12 }
#check @F12S.conj12_of_remaining17
#check @F12S.conj12_of_remaining18
#check @F12S.R11.c12_34_R11
#check @F12S.R12.c12_39_R12
#print axioms F12S.conj12_of_remaining17
#print axioms F12S.conj12_of_remaining18
#print axioms F12S.remaining16_of_remaining17
#print axioms F12S.remaining17_of_remaining16
#print axioms F12S.remaining17_of_remaining18
#print axioms F12S.remaining18_of_remaining17
#print axioms F12S.R11.c12_34_R11
#print axioms F12S.R11.pair_final
#print axioms F12S.R11.odd_ends8
#print axioms F12S.R12.c12_39_R12
#print axioms F12S.R12.count2'
#print axioms F12S.R12.k1_count2_false
#print axioms F12S.R12.k5a_scalars
#print axioms F12S.R12.cube_end
#print axioms F12S.R12.tab_split
#print axioms F12S.R12.no_end_12

-- rounds 13, 14, 15 (INT13): `Remaining19`, `Remaining20`; the fields `c12_40`, `c12_41` have exactly the types
-- `Field40`, `Field41`
example (R : F12S.Remaining11) : F12S.R13.Field40 := R.c12_40
example (R : F12S.Remaining11) : F12S.Remaining11 := { R with c12_40 := F12S.R13.c12_40_R13 }
example (R : F12S.Remaining11) : F12S.R14.Field41 := R.c12_41
example (R : F12S.Remaining11) : F12S.Remaining11 := { R with c12_41 := F12S.R14.c12_41_R15 }
#check @F12S.conj12_of_remaining19
#check @F12S.conj12_of_remaining20
#check @F12S.R13.c12_40_R13
#check @F12S.R14.c12_41a_R14
#check @F12S.R14.c12_41b_R15
#check @F12S.R14.c12_41_R15
#print axioms F12S.conj12_of_remaining19
#print axioms F12S.conj12_of_remaining20
#print axioms F12S.remaining18_of_remaining19
#print axioms F12S.remaining19_of_remaining18
#print axioms F12S.remaining19_of_remaining20
#print axioms F12S.remaining20_of_remaining19
#print axioms F12S.R13.c12_40_R13
#print axioms F12S.R13.chkT_sound
#print axioms F12S.R13.chkU_sound
#print axioms F12S.R13.fin13
#print axioms F12S.R14.c12_41a_R14
#print axioms F12S.R15.c12_41b_legs
#print axioms F12S.R14.c12_41b_R15
#print axioms F12S.R14.c12_41_R15
