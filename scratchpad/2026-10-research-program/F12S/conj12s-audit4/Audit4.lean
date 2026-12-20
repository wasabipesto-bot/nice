import F12S.Remaining3

/-! Auditor's own check file (audit of `c12_0_holds`, `c12_57_holds`, `Remaining3`): printed types, axioms, and
Expr-level (`==`) comparisons of (1) every field of `Remaining3` against the field of the same name of `Remaining2`,
(2) the types of the three discharged theorems against the fields of `In59` and of `Remaining2`, and (3) the terms
of `toRemaining2` and `in59`: each constructor argument either the projection `Remaining3.<same name> R` or the
named theorem, nothing else. -/

set_option pp.proofs true

section types
#check @F12S.Next.c12_0_holds
#check @F12S.C57.c12_57_holds
#check @F12S.C57.placed_half
#check @F12S.C57.placed_both
#check @F12S.Remaining3.toRemaining2
#check @F12S.Remaining3.in59
#check @F12S.conj12_of_remaining3
#check @Lumen.SixClasses.small_four
#check @Lumen.SixClasses.scaled
#check @Lumen.ThreeResiduals.placed
end types

section axioms
#print axioms F12S.Next.c12_0_holds
#print axioms F12S.C57.c12_57_holds
#print axioms F12S.C57.placed_half
#print axioms F12S.C57.placed_both
#print axioms F12S.Remaining3.toRemaining2
#print axioms F12S.Remaining3.in59
#print axioms F12S.conj12_of_remaining3
#print axioms F12S.C57.zero_half
#print axioms F12S.C57.window_of_small_four
#print axioms F12S.C57.row3
#print axioms F12S.C57.row4
#print axioms F12S.C57.row7
#print axioms F12S.C57.g8
#print axioms F12S.Next.C56.c12_56_holds
#print axioms Lumen.SixClasses.small_four
end axioms

section defs
#print F12S.conj12_of_remaining3
#print Niceness.conj12
#print F12S.Next.Six
#print F12S.Next.Exc57
#print F12S.C70.Window
#print F12S.C70.lab
#print F12S.LowOK
#print F12S.HighOK
#print F12S.JGe
#print F12S.KGe
#print F12S.Lw
#print F12S.lead0
#print F12S.fracDig
end defs

open Lean Meta in
#eval show MetaM Unit from do
  let env ← getEnv
  let f2 := (getStructureFields env `F12S.Remaining2).toList
  let f3 := (getStructureFields env `F12S.Remaining3).toList
  let f59 := (getStructureFields env `F12S.Next.In59).toList
  let disc : List Name := [`c12_0, `c12_56, `c12_57]
  logInfo m!"Remaining3 fields ({f3.length}): {f3}"
  logInfo m!"Remaining3 = Remaining2 minus c12_0, c12_56, c12_57 (in order): {f3 == f2.filter (fun n => !disc.contains n)}"
  let fieldTy (s f : Name) : MetaM Expr := do
    let t := (← getConstInfo (s ++ f)).type
    if t.bindingBody!.hasLooseBVars then throwError "field {f} depends on self"
    return t.bindingBody!
  let mut ok := true
  for f in f3 do
    let a ← fieldTy `F12S.Remaining3 f
    let b ← fieldTy `F12S.Remaining2 f
    if a != b then ok := false; logInfo m!"DIFFERENT: {f}"
  logInfo m!"every Remaining3 field Expr-equal to Remaining2's: {ok}"
  -- the three theorems against In59's and Remaining2's fields
  for (f, c) in [(`c12_0, `F12S.Next.c12_0_holds), (`c12_56, `F12S.Next.C56.c12_56_holds),
      (`c12_57, `F12S.C57.c12_57_holds)] do
    let t := (← getConstInfo c).type
    let a ← fieldTy `F12S.Next.In59 f
    let b ← fieldTy `F12S.Remaining2 f
    logInfo m!"{c}: type == In59.{f}: {t == a}; type == Remaining2.{f}: {t == b}"
    if t != a || t != b then ok := false
  -- the terms of toRemaining2 and in59
  for (thm, mk, fs) in [(`F12S.Remaining3.toRemaining2, `F12S.Remaining2.mk, f2),
      (`F12S.Remaining3.in59, `F12S.Next.In59.mk, f59)] do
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
        if f == `c12_0 then .const `F12S.Next.c12_0_holds []
        else if f == `c12_56 then .const `F12S.Next.C56.c12_56_holds []
        else if f == `c12_57 then .const `F12S.C57.c12_57_holds []
        else .app (.const (`F12S.Remaining3 ++ f) []) (.bvar 0)
      if a != want then good := false; logInfo m!"{thm}: field {f} is {a}"
    logInfo m!"{thm}: {mk} applied to exactly the expected projections/theorems: {good}"
    if !good then ok := false
  -- conj12_of_remaining3's value
  let v ← match (← getConstInfo `F12S.conj12_of_remaining3) with
    | .thmInfo t => pure t.value
    | _ => throwError "no value"
  logInfo m!"conj12_of_remaining3 := {v}"
  logInfo m!"ALL-EXPR-EQUAL: {ok}"
