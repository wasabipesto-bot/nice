import F12S.Remaining14
import R8SDataOK
import R8STab_0
import R8STab_1
import R8STab_2
import R8STab_3
import R8STab_4
import R8STab_5
import R8STab_6
import R8STab_7
import R8STab_8
import R8STab_9
import R8SLink

/-!
# R8SCheckAll: the axioms of round 8's results, printed in the package build. It has 60 lines, and each must be
`[propext, Classical.choice, Quot.sound]` or a subset. Builder F wrote it; builder A repaired it after audit defect D2
of round 8: names that do not exist were removed, and the M3 chain (`c12_55s_M3` …) and the audit's phase-2 list were added.
-/

#print axioms F12S.R8.S.C55.ledger55_holds
#print axioms F12S.R8.S.C55.rowErr_of_check
#print axioms F12S.R8.S.C55.rows55_ok
#print axioms F12S.R8.S.C55.complete55
#print axioms F12S.R8.S.c12_55s_of_ledger
#print axioms F12S.R8.S.test_sep'
#print axioms F12S.R8.S.test_sep_full
#print axioms F12S.R8.S.s3est
#print axioms F12S.R8.S.s3est_row
#print axioms F12S.R8.S.test_extract'
#print axioms F12S.R8.S.lemmaF_ii
#print axioms F12S.R8.S.hFi_026
#print axioms F12S.R8.S.hFii_A
#print axioms F12S.R8.S.t1_closed
#print axioms F12S.R8.S.t2_closed
#print axioms F12S.R8.S.stage_extract_H
#print axioms F12S.R8.S.stage_pass2_H
#print axioms F12S.R8.S.stage_pass2_closed
#print axioms F12S.R8.S.s3r_of_ledger
#print axioms F12S.R8.S.cross_runs
#print axioms F12S.R8.S.middle_runs
#print axioms F12S.R8.S.stage_cross_H
#print axioms F12S.R8.S.stage_pair_H
#print axioms F12S.R8.S.c12_55s_M3_of
#print axioms F12S.R8.S.c12_55s_M3
#print axioms F12S.link55s
#print axioms F12S.conj12_of_remaining14
#print axioms F12S.remaining14_of_remaining13
#print axioms F12S.R8.S.C55.row55_0_a
#print axioms F12S.R8.S.C55.row55_0_z
#print axioms F12S.R8.S.C55.row55_0_e
#print axioms F12S.R8.S.C55.row55_1_a
#print axioms F12S.R8.S.C55.row55_1_z
#print axioms F12S.R8.S.C55.row55_1_e
#print axioms F12S.R8.S.C55.row55_2_a
#print axioms F12S.R8.S.C55.row55_2_z
#print axioms F12S.R8.S.C55.row55_2_e
#print axioms F12S.R8.S.C55.row55_3_a
#print axioms F12S.R8.S.C55.row55_3_z
#print axioms F12S.R8.S.C55.row55_3_e
#print axioms F12S.R8.S.C55.row55_4_a
#print axioms F12S.R8.S.C55.row55_4_z
#print axioms F12S.R8.S.C55.row55_4_e
#print axioms F12S.R8.S.C55.row55_5_a
#print axioms F12S.R8.S.C55.row55_5_z
#print axioms F12S.R8.S.C55.row55_5_e
#print axioms F12S.R8.S.C55.row55_6_a
#print axioms F12S.R8.S.C55.row55_6_z
#print axioms F12S.R8.S.C55.row55_6_e
#print axioms F12S.R8.S.C55.sq55_ok
#print axioms F12S.R8.S.C55.tab55_13_25_13_500_ok
#print axioms F12S.R8.S.C55.tab55_14_25_3_100_ok
#print axioms F12S.R8.S.C55.tab55_1_2_9_100_ok
#print axioms F12S.R8.S.C55.tab55_1_4_13_200_ok
#print axioms F12S.R8.S.C55.tab55_39_50_3_125_ok
#print axioms F12S.R8.S.C55.tab55_3_100_1_50_ok
#print axioms F12S.R8.S.C55.tab55_3_50_3_125_ok
#print axioms F12S.R8.S.C55.tab55_43_100_1_20_ok
#print axioms F12S.R8.S.C55.tab55_92_125_3_125_ok
#print axioms F12S.R8.S.C55.tab55_9_20_7_50_ok
