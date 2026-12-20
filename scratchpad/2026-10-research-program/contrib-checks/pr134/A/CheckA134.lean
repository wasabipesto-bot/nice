import DyadicRow
import F12S.Remaining9
import F12S.C70.Final

/-! Referee A's check file for pull request 134 (not part of any package). -/

open Lean Meta Elab Command

/-- THE FIELD CHECK: a term of the type of `Remaining9.c12_37` from `R` using only the six projections. -/
theorem fieldcheck134 (R : F12S.Remaining9) : ∀ e, 24 ≤ e → F12S.NoTwoRun (2 ^ e + 1) :=
  Lumen.Dyadic.c12_37 ⟨R.c12_64, R.c12_65b, R.c12_67, R.c12_68, R.c12_69, R.c12_63i⟩

/-- the same term placed into the field itself: `R` with `c12_37` replaced (elaborates only if the type fits). -/
theorem fieldcheck134' (R : F12S.Remaining9) : F12S.Remaining9 :=
  { R with c12_37 := Lumen.Dyadic.c12_37 ⟨R.c12_64, R.c12_65b, R.c12_67, R.c12_68, R.c12_69, R.c12_63i⟩ }

#print axioms Lumen.Dyadic.no_long
#print axioms Lumen.Dyadic.c12_37
#print axioms fieldcheck134
#print axioms fieldcheck134'
#check @Lumen.Dyadic.c12_37
#check @Lumen.Dyadic.no_long

def cone134 (env : Environment) (roots : List Name) : NameSet := Id.run do
  let lib : List String := ["Mathlib", "Init", "Std", "Lean", "Batteries", "Aesop", "Qq", "ProofWidgets",
    "Plausible", "ImportGraph", "LeanSearchClient", "Lake"]
  let isLib (n : Name) : Bool :=
    match env.getModuleIdxFor? n with
    | some i => lib.contains (env.header.moduleNames[i.toNat]!.getRoot.toString)
    | none => false
  let mut seen : NameSet := {}
  let mut todo := roots
  let mut fuel := 10000000
  while fuel > 0 do
    fuel := fuel - 1
    match todo with
    | [] => break
    | n :: rest =>
      todo := rest
      if seen.contains n then continue
      seen := seen.insert n
      if isLib n then continue
      match env.find? n with
      | none => pure ()
      | some ci =>
        let mut cs := ci.type.getUsedConstants.toList
        if let some v := ci.value? (allowOpaque := true) then cs := cs ++ v.getUsedConstants.toList
        if let .inductInfo iv := ci then cs := cs ++ iv.ctors
        if let .ctorInfo cv := ci then cs := cs ++ [cv.induct]
        todo := cs ++ todo
  return seen

run_cmd liftTermElabM do
  let env ← getEnv
  let projBody (s f : Name) : MetaM Expr := do
    let ci ← getConstInfo (s ++ f)
    let b := ci.type.bindingBody!
    if b.hasLooseBVars then throwError "{s ++ f}: field type depends on self"
    return b
  -- the six fields of Given against Remaining9 (Expr identity), and order/count of Given
  let fg := getStructureFields env `Lumen.Dyadic.Given
  logInfo m!"Given fields: {fg}"
  for f in fg do
    let a ← projBody `Lumen.Dyadic.Given f
    let b ← projBody `F12S.Remaining9 f
    logInfo m!"Given.{f} Expr-identical to Remaining9.{f}: {a == b}; defeq: {← isDefEq a b}"
  -- the conclusion of c12_37 against the field
  let t := (← getConstInfo `Lumen.Dyadic.c12_37).type
  logInfo m!"c12_37 first binder: {t.bindingDomain!}; conclusion closed: {!t.bindingBody!.hasLooseBVars}"
  let c37 ← projBody `F12S.Remaining9 `c12_37
  logInfo m!"conclusion of Lumen.Dyadic.c12_37 Expr-identical to Remaining9.c12_37: {t.bindingBody! == c37}"
  logInfo m!"type of fieldcheck134 Expr-identical: {(← getConstInfo `fieldcheck134).type.bindingBody! == c37}"
  -- cones
  let watch : List Name := [`F12S.Remaining9, `F12S.Remaining8, `F12S.Remaining7, `F12S.Remaining6,
    `F12S.Remaining5, `F12S.Remaining4, `F12S.Remaining3, `F12S.Remaining2, `F12S.Remaining, `F12S.Inputs,
    `F12S.Next.In59, `F12S.Next.In63, `F12S.Next.Rows, `F12S.C55.In55, `F12S.C70.c12_70_holds,
    `F12S.Exc70, `F12S.c12_55f_of_shapes, `F12S.Remaining9.c12_37, `F12S.Remaining7.c12_55f,
    `sorryAx, `Lean.ofReduceBool, `Lean.trustCompiler]
  let c55f ← projBody `F12S.Remaining7 `c12_55f
  for root in [`Lumen.Dyadic.c12_37, `Lumen.Dyadic.no_long, `fieldcheck134] do
    let cone := cone134 env [root]
    let nonlib := cone.toList.filter fun n =>
      match env.getModuleIdxFor? n with
      | some i => !(["Mathlib", "Init", "Std", "Lean", "Batteries", "Aesop", "Qq", "ProofWidgets",
          "Plausible", "ImportGraph", "LeanSearchClient", "Lake"].contains
            (env.header.moduleNames[i.toNat]!.getRoot.toString))
      | none => true
    logInfo m!"cone of {root}: {cone.toList.length} constants, {nonlib.length} outside the libraries"
    for w in watch do
      logInfo m!"  {root} cone contains {w}: {cone.contains w}"
    -- constants of the cone whose type or value mentions the c12_37 or c12_55f type as a subterm
    let mut m37 : List Name := []
    let mut m55 : List Name := []
    for n in nonlib do
      if let some ci := env.find? n then
        let es := [ci.type] ++ (match ci.value? (allowOpaque := true) with | some v => [v] | none => [])
        if es.any (fun e => (e.find? (· == c37)).isSome) then m37 := n :: m37
        if es.any (fun e => (e.find? (· == c55f)).isSome) then m55 := n :: m55
    logInfo m!"  {root}: constants mentioning the c12_37 type: {m37}"
    logInfo m!"  {root}: constants mentioning the c12_55f type: {m55}"
    -- modules of the cone outside the libraries
    let mods := (nonlib.filterMap fun n => (env.getModuleIdxFor? n).map fun i =>
      toString env.header.moduleNames[i.toNat]!).eraseDups
    logInfo m!"  {root}: modules: {mods}"
    -- every Given projection used in the cone
    logInfo m!"  {root}: Given projections in cone: {fg.toList.filter fun f => cone.contains (`Lumen.Dyadic.Given ++ f)}"
  -- positive control: the package assembly's cone does contain c12_37 type / Remaining9
  let ctl := cone134 env [`F12S.conj12_of_remaining9]
  logInfo m!"control cone of conj12_of_remaining9 contains Remaining9.c12_37: {ctl.contains `F12S.Remaining9.c12_37}, c12_70_holds: {ctl.contains `F12S.C70.c12_70_holds}"
