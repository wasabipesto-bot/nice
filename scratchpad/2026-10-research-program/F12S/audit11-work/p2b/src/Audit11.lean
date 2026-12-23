import R6IntM3
import R6Link

/-! Round-6 auditor's own check file (phase 2b). -/

open F12S

/-- the link, both directions (elaborator + kernel defeq) -/
example (R : Remaining11) : R6.Field69 := R.c12_69
example (R : Remaining11) (h : R6.Field69) : Remaining11 := { R with c12_69 := h }

open Lean Meta in
/-- Expr identity of `Field69`'s value with the type of the field `Remaining11.c12_69` -/
#eval show MetaM Unit from do
  let some (.defnInfo d) := (← getEnv).find? ``F12S.R6.Field69 | throwError "Field69 not a definition"
  let ci ← getConstInfo ``F12S.Remaining11.c12_69
  match ci.type with
  | .forallE _ _ body _ =>
    IO.println s!"AUDIT field type mentions self: {body.hasLooseBVars}"
    IO.println s!"AUDIT Expr identical: {d.value == body}"
    IO.println s!"AUDIT Expr identical up to mdata/instantiation: {(← instantiateMVars d.value).consumeMData == body.consumeMData}"
    IO.println s!"AUDIT defeq: {← isDefEq d.value body}"
  | _ => IO.println "AUDIT unexpected field type"

#check @F12S.R6.c12_69_M3
#check @F12S.conj12_of_remaining12_M3
#print axioms F12S.R6.c12_69_M3
#print axioms F12S.conj12_of_remaining12_M3
#print axioms F12S.conj12_of_remaining12
#print axioms F12S.conj12_of_remaining11
#print axioms F12S.remaining11_of_remaining12
#print axioms F12S.remaining12_of_remaining11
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
