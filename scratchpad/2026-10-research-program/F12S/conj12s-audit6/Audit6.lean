import F12S.Remaining6

/-! Auditor's own check file (audit of the C43 discharge and `Remaining6`): printed types, axioms, and Expr-level
(`==`) comparisons of (1) every field of `Remaining6` against the field of the same name of `Remaining5`,
(2) the type of `c12_43L0_holds` against the fields `In55.c12_43L0` and `Remaining5.c12_43L0`, (3) the terms of
`toRemaining5` and `in55`: each constructor argument the projection `Remaining6.<same name> R` or the named
theorem, nothing else, and (4) the values of the frozen `excl_IV_odd`/`excl_IV_even` (corollaries of `_gen`). -/

set_option pp.proofs true

section types
#check @F12S.C43.c12_43L0_holds
#check @F12S.Remaining6.toRemaining5
#check @F12S.Remaining6.in55
#check @F12S.conj12_of_remaining6
#check @F12S.C43.scaled_q
#check @F12S.C43.zero_half_q
#check @F12S.C43.excl_I
#check @F12S.C43.excl_H
#check @F12S.C43.excl_both
#check @F12S.C43.excl_IV_odd
#check @F12S.C43.excl_IV_odd_gen
#check @F12S.C43.excl_IV_even
#check @F12S.C43.excl_IV_even_gen
#check @F12S.C43.center_quarter
#check @F12S.C43.steps12
#check @F12S.C43.c391
#check @F12S.C43.c418
#check @F12S.C43.c4116
#check @F12S.C43.c4216
#check @F12S.C43.c7
#check @F12S.C43.c8
#check @F12S.C43.c9odd
#check @F12S.C43.c9154
#check @F12S.C43.c9227
#check @F12S.C43.c9254
#check @F12S.C70.not_long_of_window
#check @F12S.C57.center_half
#check @F12S.C57.half_bound
#check @F12S.C57.small_drift
#check @Lumen.ThreeResiduals.center
#check @Lumen.ThreeResiduals.nonzero
#check @Lumen.ThreeResiduals.zero
#check @Lumen.SixClasses.scale_choice
#check @Lumen.Wall.criterion
#check @Lumen.Wall.pair_raw
end types

section axioms
#print axioms F12S.C43.c12_43L0_holds
#print axioms F12S.C43.scaled_q
#print axioms F12S.C43.zero_half_q
#print axioms F12S.C43.excl_I
#print axioms F12S.C43.excl_H
#print axioms F12S.C43.excl_both
#print axioms F12S.C43.excl_IV_odd
#print axioms F12S.C43.excl_IV_even
#print axioms F12S.C43.excl_IV_odd_gen
#print axioms F12S.C43.excl_IV_even_gen
#print axioms F12S.C43.center_quarter
#print axioms F12S.C43.window_H
#print axioms F12S.C43.wallI
#print axioms F12S.C43.wallH
#print axioms F12S.C43.steps12
#print axioms F12S.C43.s1_core
#print axioms F12S.C43.c391
#print axioms F12S.C43.c418
#print axioms F12S.C43.c4116
#print axioms F12S.C43.c4216
#print axioms F12S.C43.c7
#print axioms F12S.C43.c8
#print axioms F12S.C43.c9odd
#print axioms F12S.C43.c9154
#print axioms F12S.C43.c9227
#print axioms F12S.C43.c9254
#print axioms F12S.Remaining6.toRemaining5
#print axioms F12S.Remaining6.in55
#print axioms F12S.conj12_of_remaining6
end axioms

section defs
#print F12S.C43.piPart
#print F12S.C43.ClassHyp
#print F12S.C55.TabL
#print F12S.C55.Pow3W
#print F12S.IsGP
#print F12S.Next.IsGPow2
#print F12S.IsPow2
#print F12S.Adm
#print F12S.Rel
#print F12S.gN
#print F12S.ElevenT
#print F12S.Long
#print F12S.C70.Window
#print F12S.C43.excl_IV_odd
#print F12S.C43.excl_IV_even
#print F12S.C43.c9154
#print F12S.C43.c9254
#print F12S.conj12_of_remaining6
end defs

open Lean Meta in
#eval show MetaM Unit from do
  let env ← getEnv
  let f5 := (getStructureFields env `F12S.Remaining5).toList
  let f6 := (getStructureFields env `F12S.Remaining6).toList
  let f55 := (getStructureFields env `F12S.C55.In55).toList
  logInfo m!"Remaining6 fields ({f6.length}): {f6}"
  logInfo m!"Remaining5 fields ({f5.length}): {f5}"
  logInfo m!"Remaining6 = Remaining5 minus c12_43L0 (in order): {f6 == f5.filter (fun n => n != `c12_43L0)}"
  let fieldTy (s f : Name) : MetaM Expr := do
    let t := (← getConstInfo (s ++ f)).type
    if t.bindingBody!.hasLooseBVars then throwError "field {f} depends on self"
    return t.bindingBody!
  let mut ok := f6 == f5.filter (fun n => n != `c12_43L0)
  for f in f6 do
    let a ← fieldTy `F12S.Remaining6 f
    let b ← fieldTy `F12S.Remaining5 f
    if a != b then ok := false; logInfo m!"DIFFERENT: {f}"
  logInfo m!"every Remaining6 field Expr-equal to Remaining5's: {ok}"
  let t := (← getConstInfo `F12S.C43.c12_43L0_holds).type
  let a ← fieldTy `F12S.C55.In55 `c12_43L0
  let b ← fieldTy `F12S.Remaining5 `c12_43L0
  logInfo m!"c12_43L0_holds: type == In55.c12_43L0: {t == a}; type == Remaining5.c12_43L0: {t == b}"
  if t != a || t != b then ok := false
  for (thm, mk, fs) in [(`F12S.Remaining6.toRemaining5, `F12S.Remaining5.mk, f5),
      (`F12S.Remaining6.in55, `F12S.C55.In55.mk, f55)] do
    let v ← match (← getConstInfo thm) with
      | .thmInfo t => pure t.value
      | .defnInfo d => pure d.value
      | _ => throwError "no value {thm}"
    let body := v.bindingBody!
    let fn := body.getAppFn
    let args := body.getAppArgs
    let mut good := fn.isConstOf mk && args.size == fs.length
    for (f, a) in fs.zip args.toList do
      let want : Expr :=
        if f == `c12_43L0 then .const `F12S.C43.c12_43L0_holds []
        else if f == `c12_55n then .const `F12S.C55.N.c12_55n_holds []
        else .app (.const (`F12S.Remaining6 ++ f) []) (.bvar 0)
      if a != want then good := false; logInfo m!"{thm}: field {f} is {a}"
    logInfo m!"{thm}: {mk} applied to exactly the expected projections/theorems ({args.size} args): {good}"
    if !good then ok := false
  let v ← match (← getConstInfo `F12S.conj12_of_remaining6) with
    | .thmInfo t => pure t.value
    | _ => throwError "no value"
  logInfo m!"conj12_of_remaining6 := {v}"
  logInfo m!"ALL-EXPR-EQUAL: {ok}"
