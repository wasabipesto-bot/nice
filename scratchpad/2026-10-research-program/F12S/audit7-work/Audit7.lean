import F12S.Remaining7
import Exclusion

/-! Auditor's check file for round INT7 (`c12_65a`, `Remaining7`). Not part of the package. -/

namespace Audit7

/-- converse map: every field of `Remaining7` by bare projection from `Remaining6` -/
theorem remaining7_of_remaining6 (R : F12S.Remaining6) : F12S.Remaining7 where
  c12_1 := R.c12_1
  c12_9 := R.c12_9
  c12_44 := R.c12_44
  c12_15E := R.c12_15E
  c12_16 := R.c12_16
  c12_32 := R.c12_32
  c12_34 := R.c12_34
  c12_13 := R.c12_13
  c12_37 := R.c12_37
  c12_64 := R.c12_64
  c12_65b := R.c12_65b
  c12_67 := R.c12_67
  c12_68 := R.c12_68
  c12_69 := R.c12_69
  c12_41 := R.c12_41
  c12_58 := R.c12_58
  c12_35 := R.c12_35
  c12_40 := R.c12_40
  c12_38 := R.c12_38
  c12_46 := R.c12_46
  c12_62 := R.c12_62
  c12_63i := R.c12_63i
  c12_39 := R.c12_39
  c12_45 := R.c12_45
  c12_55f := R.c12_55f
  c12_55s := R.c12_55s

/-- the field of `remaining6_of_remaining7 R` is `c12_65a_holds` (types must agree for this to typecheck) -/
example (R : F12S.Remaining7) : (F12S.remaining6_of_remaining7 R).c12_65a = F12S.c12_65a_holds := rfl

/-- the statement of `c12_65a_holds` is the field type, up to definitional equality -/
example : F12S.Remaining6 → True := fun R =>
  have _h : (R.c12_65a) = (F12S.c12_65a_holds) := rfl
  trivial

end Audit7

open Lean Meta Elab Command

-- syntactic (Expr `==`) comparisons and provenance of constants
#eval show CommandElabM Unit from liftTermElabM do
  let env ← getEnv
  let modOf (n : Name) : String :=
    match env.getModuleIdxFor? n with
    | some i => toString (env.header.moduleNames[i.toNat]!)
    | none => "(this file)"
  let projBody (s f : Name) : MetaM Expr := do
    let ci ← getConstInfo (s ++ f)
    let ty := ci.type
    unless ty.isForall do throwError "{s ++ f}: not a forall"
    let b := ty.bindingBody!
    if b.hasLooseBVars then throwError "{s ++ f}: field type depends on self"
    return b
  -- the field and the two theorems
  let fld ← projBody `F12S.Remaining6 `c12_65a
  let hold := (← getConstInfo `F12S.c12_65a_holds).type
  let lum := (← getConstInfo `Lumen.FiniteSquare.c12_65a).type
  logInfo m!"c12_65a_holds type == Remaining6.c12_65a field type (Expr ==): {hold == fld}"
  logInfo m!"Lumen.FiniteSquare.c12_65a type == field type (Expr ==): {lum == fld}"
  let cs := fld.getUsedConstants
  logInfo m!"constants in the field type of c12_65a, with their modules:\n{String.intercalate "\n" (cs.toList.map fun c => s!"{c}  [{modOf c}]")}"
  -- every field of Remaining7 against Remaining6
  let f6 := getStructureFields env `F12S.Remaining6
  let f7 := getStructureFields env `F12S.Remaining7
  logInfo m!"Remaining6: {f6.size} fields; Remaining7: {f7.size} fields"
  logInfo m!"Remaining7 fields = Remaining6 fields minus c12_65a, same order: {f7 == f6.filter (· != `c12_65a)}"
  let mut same : Nat := 0
  for f in f7 do
    let a ← projBody `F12S.Remaining6 f
    let b ← projBody `F12S.Remaining7 f
    if a == b then same := same + 1 else logInfo m!"DIFFERENT type: {f}"
  logInfo m!"fields of Remaining7 whose type is Expr-identical to Remaining6's: {same} of {f7.size}"
  -- conj12_of_remaining7 : Remaining7 → Niceness.conj12
  let ct := (← getConstInfo `F12S.conj12_of_remaining7).type
  logInfo m!"conj12_of_remaining7 type is (Remaining7 → Niceness.conj12) syntactically: {ct.isArrow && ct.bindingDomain! == mkConst `F12S.Remaining7 && ct.bindingBody! == mkConst `Niceness.conj12}"
  logInfo m!"Niceness.conj12 is from module {modOf `Niceness.conj12}; F12S.Long from {modOf `F12S.Long}; F12S.t0 from {modOf `F12S.t0}"
  -- remaining6_of_remaining7: shape of every argument of Remaining6.mk
  let v ← match (← getConstInfo `F12S.remaining6_of_remaining7) with
    | .thmInfo t => pure t.value
    | .defnInfo d => pure d.value
    | _ => throwError "remaining6_of_remaining7: no value"
  lambdaTelescope v fun xs body => do
    let R := xs[0]!
    let fn := body.getAppFn
    let args := body.getAppArgs
    logInfo m!"remaining6_of_remaining7 body head: {fn}, {args.size} arguments"
    let mut bare : Nat := 0
    let mut other : Array String := #[]
    for i in [:args.size] do
      let a := args[i]!
      let isProj := match a with
        | .proj `F12S.Remaining7 _ e => e == R
        | _ => a.isApp && a.appArg! == R && a.getAppNumArgs == 1 && a.getAppFn.isConst &&
                 (a.getAppFn.constName!.getPrefix == `F12S.Remaining7) &&
                 (a.getAppFn.constName!.getString! == (f6[i]!).getString!)
      if isProj then bare := bare + 1 else other := other.push s!"{f6[i]!} := {a}"
    logInfo m!"bare projections of the same field: {bare}; other arguments: {other}"

-- the auto-bound-implicit setting a bare `lean` run gives every file of the build
#eval show CommandElabM Unit from do
  let o ← getOptions
  logInfo m!"autoImplicit = {Lean.Elab.autoImplicit.get o}, relaxedAutoImplicit = {Lean.Elab.relaxedAutoImplicit.get o}"

set_option pp.fullNames true in
#check @F12S.c12_65a_holds
set_option pp.fullNames true in
#check @Lumen.FiniteSquare.c12_65a
set_option pp.fullNames true in
#check @F12S.Remaining6.c12_65a
set_option pp.fullNames true in
#check @F12S.conj12_of_remaining7
#print F12S.remaining6_of_remaining7
#print F12S.c12_65a_holds

#print axioms F12S.conj12_of_remaining7
#print axioms F12S.remaining6_of_remaining7
#print axioms F12S.c12_65a_holds
#print axioms Lumen.FiniteSquare.c12_65a
#print axioms Lumen.FiniteSquare.small_square
#print axioms F12S.conj12_of_remaining6
#print axioms Audit7.remaining7_of_remaining6
