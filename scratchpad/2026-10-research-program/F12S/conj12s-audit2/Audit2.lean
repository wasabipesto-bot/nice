import F12S.Remaining
import F12S.C70.ProbeC70

/-! Auditor's own check file for the discharge audit: printed types, axioms, and a syntactic (Expr-level)
comparison of the discharged theorems' types and of `Remaining`'s fields with the fields of `Inputs`. -/

section types
#check @F12S.propV_holds
#check @F12S.C70.c12_70_holds
#check @F12S.Remaining.toInputs
#check @F12S.conj12_of_remaining
#check @F12S.conj12_of_inputs
end types

section axioms
#print axioms F12S.propV_holds
#print axioms F12S.PropV.propV_holds
#print axioms F12S.C70.c12_70_holds
#print axioms F12S.Remaining.toInputs
#print axioms F12S.conj12_of_remaining
#print axioms F12S.C70.not_long_of_window
#print axioms F12S.C70.badic_digit
#print axioms F12S.C70.row3
#print axioms F12S.C70.row9
#print axioms F12S.C70.row4
#print axioms Lumen.ThreeResiduals.placed
#print axioms Lumen.ThreeResiduals.translate8
#print axioms Lumen.ThreeResiduals.shortTranslate8
end axioms

section engines
#check @Lumen.ThreeResiduals.placed
#check @Lumen.ThreeResiduals.translate8
#check @Lumen.ThreeResiduals.shortTranslate8
#print Lumen.Wall.digit
#print Lumen.Wall.raw
#print Lumen.Wall.phase
#print Lumen.Wall.scale
#print Lumen.HeavyNine.Z
#print Lumen.HeavyNine.raw
#print F12S.C70.lab
#print F12S.C70.Window
#check @F12S.C70.not_long_of_window
#check @F12S.C70.lowOK_inj
#check @F12S.C70.highOK_inj
#check @F12S.C70.dig_low_eq_lab
#check @F12S.C70.fracDig_eq_lab
#check @F12S.C70.badic_digit
#check @F12S.C70.row3
#check @F12S.C70.row9
#check @F12S.C70.row4
#check @F12S.C70.resid_rows
#print Niceness.dig
#print F12S.Long
#print F12S.Exc70
end engines

section structures
#print F12S.Remaining
#print F12S.Inputs
end structures

/- Expr-level equality (`==`, up to binder names) of: the type of each discharged theorem against its field of
`Inputs`; each field of `Remaining` against the same field of `Inputs`; the field list of `Remaining` against that
of `Inputs` minus `propV`, `c12_70`. -/
open Lean Meta in
#eval show MetaM Unit from do
  let env ← getEnv
  let fi := (getStructureFields env `F12S.Inputs).toList
  let fr := (getStructureFields env `F12S.Remaining).toList
  logInfo m!"Inputs fields ({fi.length}): {fi}"
  logInfo m!"Remaining fields ({fr.length}): {fr}"
  logInfo m!"Remaining = Inputs minus propV, c12_70 (in order): {fr == fi.filter (fun n => n != `propV && n != `c12_70)}"
  let fieldTy (s f : Name) : MetaM Expr := do
    let t := (← getConstInfo (s ++ f)).type
    -- `(self : s) → ty`; the field types do not mention `self`
    if t.bindingBody!.hasLooseBVars then throwError "field {f} depends on self"
    return t.bindingBody!
  let mut allOk := true
  for f in fr do
    let a ← fieldTy `F12S.Inputs f
    let b ← fieldTy `F12S.Remaining f
    let ok := a == b
    allOk := allOk && ok
    logInfo m!"field {f}: Expr-equal to Inputs.{f}: {ok}"
  let tv := (← getConstInfo `F12S.propV_holds).type
  let t70 := (← getConstInfo `F12S.C70.c12_70_holds).type
  let okV := tv == (← fieldTy `F12S.Inputs `propV)
  let ok70 := t70 == (← fieldTy `F12S.Inputs `c12_70)
  logInfo m!"propV_holds type Expr-equal to Inputs.propV: {okV}"
  logInfo m!"c12_70_holds type Expr-equal to Inputs.c12_70: {ok70}"
  logInfo m!"ALL-EXPR-EQUAL: {allOk && okV && ok70}"
