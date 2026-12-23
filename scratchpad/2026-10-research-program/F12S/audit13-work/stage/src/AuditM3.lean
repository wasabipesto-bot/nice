import R8SM3
import R8SLink
import F12S.Remaining11

/-! Round-8 auditor (phase 2): the final theorem against the package field, and the axioms. -/

-- the final theorem, assigned to the package's field (kernel definitional-equality check)
example (R : F12S.Remaining11) : F12S.Remaining11 := { R with c12_55s := F12S.R8.S.c12_55s_M3 }
-- and the field read back as Field55s (other direction)
example (R : F12S.Remaining11) : F12S.R8.S.Field55s := R.c12_55s
-- the field's type written out by hand from Remaining11 (l. 88-90), proved by c12_55s_M3 with no unfolding hint
open Niceness in
example : ∀ i n u v a c, 41 ≤ i → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < 7 * 2 ^ i + 1 → c < 7 * 2 ^ i + 1 →
    Nat.digits (7 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a → Nice (7 * 2 ^ i + 1) n →
    ¬ (7 * 2 ^ i ≤ 10 * u ∧ F12S.gN (7 * 2 ^ i) a = 7) ∧ ¬ (7 * 2 ^ i ≤ 10 * v ∧ F12S.gN (7 * 2 ^ i) c = 7) :=
  F12S.R8.S.c12_55s_M3

#check @F12S.R8.S.c12_55s_M3
#check @F12S.Remaining11.c12_55s
#print F12S.R8.S.Field55s

#print axioms F12S.R8.S.c12_55s_M3
#print axioms F12S.R8.S.c12_55s_M3_of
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
