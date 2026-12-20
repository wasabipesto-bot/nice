import F12S.Remaining2
import F12S.Next.C56

/-! Auditor's own check file for the next-level audit: printed types, axioms, definitions, and an Expr-level
comparison (`==`) of every field of `Remaining2` against its source (`Remaining` for the 15 kept fields, `In59`/`In63`
for the 12 new ones), of `Rows` against `Remaining`, and of the types of `c12_59_holds`, `c12_63_holds`,
`c12_56_holds` against the fields they fill. -/

set_option pp.proofs true

section types
#check @F12S.Next.c12_59_holds
#check @F12S.Next.c12_63_holds
#check @F12S.Next.C56.c12_56_holds
#check @F12S.Remaining2.toRemaining
#check @F12S.conj12_of_remaining2
#check @F12S.conj12_of_remaining
#check @Lumen.NineTranslates.nine_translates
end types

section axioms
#print axioms F12S.Next.c12_59_holds
#print axioms F12S.Next.c12_63_holds
#print axioms F12S.Next.C56.c12_56_holds
#print axioms F12S.Remaining2.toRemaining
#print axioms F12S.conj12_of_remaining2
#print axioms F12S.Remaining2.rows
#print axioms F12S.Remaining2.in59
#print axioms F12S.Remaining2.in63
#print axioms F12S.Next.nine_three_empty
#print axioms F12S.Next.smooth23
#print axioms F12S.Next.exc57_closed
#print axioms F12S.Next.exc56_closed
#print axioms F12S.Next.class_digit_short
#print axioms F12S.Next.long_digit
#print axioms Lumen.NineTranslates.nine_translates
end axioms

section defs
#print F12S.Next.IsGPow2
#print F12S.Next.Six
#print F12S.Next.NineCls
#print F12S.Next.Exc57
#print F12S.Next.Cond56
#print F12S.Next.Window12
#print F12S.C70.Window
#print F12S.C70.lab
#print F12S.ElevenT
#print F12S.InClasses
#print F12S.Rel
#print F12S.gN
#print F12S.IsGP
#print F12S.IsPow2
#print F12S.Adm
#print F12S.NoTwoRun
#print F12S.Long
#print Lumen.HeavyNine.classes
#print F12S.Remaining2.toRemaining
#print F12S.Remaining2.rows
#print F12S.Remaining2.in59
#print F12S.Remaining2.in63
#print F12S.conj12_of_remaining2
end defs

open Lean Meta in
#eval show MetaM Unit from do
  let env ← getEnv
  let fr := (getStructureFields env `F12S.Remaining).toList
  let f2 := (getStructureFields env `F12S.Remaining2).toList
  let f59 := (getStructureFields env `F12S.Next.In59).toList
  let f63 := (getStructureFields env `F12S.Next.In63).toList
  let frw := (getStructureFields env `F12S.Next.Rows).toList
  logInfo m!"Remaining2 fields ({f2.length}): {f2}"
  logInfo m!"Remaining2 has c12_59 or c12_63: {f2.contains `c12_59 || f2.contains `c12_63}"
  let kept := fr.filter (fun n => n != `c12_59 && n != `c12_63)
  logInfo m!"Remaining2 = kept ++ In59 ++ In63 (in order): {f2 == kept ++ f59 ++ f63}"
  let fieldTy (s f : Name) : MetaM Expr := do
    let t := (← getConstInfo (s ++ f)).type
    if t.bindingBody!.hasLooseBVars then throwError "field {f} depends on self"
    return t.bindingBody!
  let mut allOk := true
  for f in f2 do
    let src := if kept.contains f then `F12S.Remaining else if f59.contains f then `F12S.Next.In59 else `F12S.Next.In63
    let ok := (← fieldTy `F12S.Remaining2 f) == (← fieldTy src f)
    allOk := allOk && ok
    logInfo m!"Remaining2.{f} Expr-equal to {src}.{f}: {ok}"
  for f in frw do
    let ok := (← fieldTy `F12S.Next.Rows f) == (← fieldTy `F12S.Remaining f)
    allOk := allOk && ok
    logInfo m!"Rows.{f} Expr-equal to Remaining.{f}: {ok}"
  -- theorem types: strip the leading non-dependent binders (Rows, In59, In63)
  let strip (t : Expr) (k : Nat) : MetaM Expr := do
    let mut t := t
    for _ in [0:k] do
      if t.bindingBody!.hasLooseBVars then throwError "dependent binder"
      t := t.bindingBody!
    return t
  let t59 ← strip (← getConstInfo `F12S.Next.c12_59_holds).type 2
  let t63 ← strip (← getConstInfo `F12S.Next.c12_63_holds).type 3
  let t56 := (← getConstInfo `F12S.Next.C56.c12_56_holds).type
  let ok59 := t59 == (← fieldTy `F12S.Remaining `c12_59)
  let ok63 := t63 == (← fieldTy `F12S.Remaining `c12_63)
  let ok56 := t56 == (← fieldTy `F12S.Next.In59 `c12_56)
  logInfo m!"c12_59_holds (after Rows, In59) Expr-equal to Remaining.c12_59: {ok59}"
  logInfo m!"c12_63_holds (after Rows, In59, In63) Expr-equal to Remaining.c12_63: {ok63}"
  logInfo m!"c12_56_holds Expr-equal to In59.c12_56: {ok56}"
  logInfo m!"binder types of c12_59_holds: {(← getConstInfo `F12S.Next.c12_59_holds).type.bindingDomain!}, {(← getConstInfo `F12S.Next.c12_59_holds).type.bindingBody!.bindingDomain!}"
  logInfo m!"ALL-EXPR-EQUAL: {allOk && ok59 && ok63 && ok56}"

/- Usage at the level of proof terms: the field projections of `In59`, `In63`, `Rows` that occur in the proof
terms reachable from `conj12_of_remaining2` (following every constant whose name starts with `F12S`). -/
open Lean Meta in
#eval show MetaM Unit from do
  let env ← getEnv
  let mut seen : NameSet := {}
  let mut todo : List Name := [`F12S.conj12_of_remaining2]
  while !todo.isEmpty do
    let n := todo.head!
    todo := todo.tail!
    if seen.contains n then continue
    seen := seen.insert n
    let some ci := env.find? n | continue
    let mut cs := ci.type.getUsedConstants
    if let some v := ci.value? (allowOpaque := true) then cs := cs ++ v.getUsedConstants
    for c in cs do
      if (`F12S).isPrefixOf c && !seen.contains c then todo := c :: todo
  for s in [`F12S.Next.In59, `F12S.Next.In63, `F12S.Next.Rows] do
    for f in (getStructureFields env s).toList do
      logInfo m!"{s}.{f} occurs in the proof of conj12_of_remaining2: {seen.contains (s ++ f)}"
  logInfo m!"Remaining2 projections reachable: {((getStructureFields env `F12S.Remaining2).toList.filter (fun f => seen.contains (`F12S.Remaining2 ++ f))).length} of 27"
