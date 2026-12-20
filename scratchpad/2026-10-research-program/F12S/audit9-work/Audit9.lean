import F12S.Remaining10

/-! Auditor's check file for round INT9 (`C37C58`, `Remaining10`, the contributed `DyadicRow`, `SevenRow`). Not part
of the package. -/

open Lean Meta Elab Command

#check @F12S.conj12_of_remaining10
#check @F12S.remaining9_of_remaining10
#check @F12S.remaining10_of_remaining9
#check @F12S.c12_37_of_six
#check @F12S.c12_58_of_six
#check @Lumen.Dyadic.c12_37
#check @Lumen.Seven.c12_58
#check @Niceness.conj12

/-- transitive closure of the constants used (types, values, constructors) from `roots`, not descending into
library constants (a library constant cannot mention a package constant). -/
def cone (env : Environment) (roots : List Name) : NameSet := Id.run do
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

/-- does `e` contain a ∀/λ binder whose domain is `t` (i.e. `t` taken as a hypothesis)? -/
def hasHypOf (e t : Expr) : Bool :=
  (e.find? fun s => match s with
    | .forallE _ d _ _ => d == t
    | .lam _ d _ _ => d == t
    | _ => false).isSome

#eval show CommandElabM Unit from liftTermElabM do
  let env ← getEnv
  let modOf (n : Name) : String :=
    match env.getModuleIdxFor? n with
    | some i => toString (env.header.moduleNames[i.toNat]!)
    | none => "(this file)"
  let projBody (s f : Name) : MetaM Expr := do
    let ci ← getConstInfo (s ++ f)
    let b := ci.type.bindingBody!
    if b.hasLooseBVars then throwError "{s ++ f}: field type depends on self"
    return b
  logInfo m!"module of Niceness.conj12: {modOf `Niceness.conj12}"
  logInfo m!"type of conj12_of_remaining10 == (Remaining10 → Niceness.conj12): {(← getConstInfo `F12S.conj12_of_remaining10).type == (← mkArrow (mkConst `F12S.Remaining10) (mkConst `Niceness.conj12))}"
  -- (2) Remaining10 against Remaining9
  let f9 := getStructureFields env `F12S.Remaining9
  let f10 := getStructureFields env `F12S.Remaining10
  logInfo m!"fields: Remaining9 {f9.size}, Remaining10 {f10.size}"
  logInfo m!"Remaining10 fields = Remaining9 fields minus c12_37, c12_58, same order: {f10 == f9.filter (fun f => f != `c12_37 && f != `c12_58)}"
  let mut same : Nat := 0
  for f in f10 do
    if (← projBody `F12S.Remaining9 f) == (← projBody `F12S.Remaining10 f) then same := same + 1
    else logInfo m!"R9/R10 DIFFERENT type: {f}"
  logInfo m!"R10 field types Expr-identical to R9's: {same} of {f10.size}"
  let c37 ← projBody `F12S.Remaining9 `c12_37
  let c58 ← projBody `F12S.Remaining9 `c12_58
  logInfo m!"c12_37 type: {c37}\nc12_58 type: {c58}"
  let mut r10mention : List Name := []
  for f in f10 do
    let t ← projBody `F12S.Remaining10 f
    if (t.find? (· == c37)).isSome || (t.find? (· == c58)).isSome then r10mention := f :: r10mention
  logInfo m!"Remaining10 fields whose type contains the c12_37 or c12_58 type: {r10mention}"
  -- (3) the two theorems: six binder domains and the conclusion, Expr level
  let six : List Name := [`c12_64, `c12_65b, `c12_67, `c12_68, `c12_69, `c12_63i]
  for (thm, fld) in [(`F12S.c12_37_of_six, `c12_37), (`F12S.c12_58_of_six, `c12_58)] do
    let mut t := (← getConstInfo thm).type
    let mut ok := true
    for f in six do
      let d := t.bindingDomain!
      if d.hasLooseBVars then ok := false
      if d != (← projBody `F12S.Remaining9 f) then
        ok := false
        logInfo m!"{thm}: binder for {f} DIFFERS"
      t := t.bindingBody!
    logInfo m!"{thm}: six binder domains closed and Expr-identical to Remaining9 fields {six}: {ok}"
    logInfo m!"{thm}: conclusion closed: {!t.hasLooseBVars}; == Remaining9.{fld} type: {t == (← projBody `F12S.Remaining9 fld)}"
  -- Given against Remaining9, and the contributed theorems' types
  let fg := getStructureFields env `Lumen.Dyadic.Given
  logInfo m!"Lumen.Dyadic.Given fields: {fg}"
  let mut sameG : Nat := 0
  for f in fg do
    if (← projBody `Lumen.Dyadic.Given f) == (← projBody `F12S.Remaining9 f) then sameG := sameG + 1
  logInfo m!"Given field types Expr-identical to Remaining9's: {sameG} of {fg.size}"
  let tD := (← getConstInfo `Lumen.Dyadic.c12_37).type
  let tS := (← getConstInfo `Lumen.Seven.c12_58).type
  logInfo m!"Lumen.Dyadic.c12_37 : Given → (c12_37 type): {tD.bindingDomain! == mkConst `Lumen.Dyadic.Given && tD.bindingBody! == c37}"
  logInfo m!"Lumen.Seven.c12_58 : Given → (c12_58 type): {tS.bindingDomain! == mkConst `Lumen.Dyadic.Given && tS.bindingBody! == c58}"
  -- the values of the maps
  for n in [`F12S.c12_37_of_six, `F12S.c12_58_of_six, `F12S.remaining9_of_remaining10,
      `F12S.remaining10_of_remaining9, `F12S.conj12_of_remaining10] do
    logInfo m!"value of {n}:\n{((← getConstInfo n).value? (allowOpaque := true)).get!}"
  -- arguments of remaining9_of_remaining10: each a bare projection of R, or c12_37_of_six/c12_58_of_six on projections
  let v := ((← getConstInfo `F12S.remaining9_of_remaining10).value? (allowOpaque := true)).get!
  let body := v.bindingBody!
  let args := body.getAppArgs
  logInfo m!"remaining9_of_remaining10 body head: {body.getAppFn}, {args.size} args"
  let isProj (e : Expr) : Option Name :=
    match e with
    | .app (.const n _) (.bvar 0) => if n.getPrefix == `F12S.Remaining10 then some n.getString!.toName else none
    | .proj `F12S.Remaining10 i (.bvar 0) => some (f10[i]!)
    | _ => none
  let mut report : Array String := #[]
  let mut bad : Nat := 0
  for (a, f) in args.toList.zip f9.toList do
    match isProj a with
    | some p => report := report.push s!"{f} := R.{p}"; if p != f then bad := bad + 1
    | none =>
      let h := a.getAppFn
      let as := a.getAppArgs.toList.map isProj
      report := report.push s!"{f} := {h} {as}"
      if !(as.all Option.isSome) then bad := bad + 1
      if as.map (·.getD `none) != six then bad := bad + 1
  logInfo m!"{report}\nnon-conforming arguments: {bad}"
  -- (4a) cones
  let watch : List Name := [`F12S.Remaining9, `F12S.Remaining9.c12_37, `F12S.Remaining9.c12_58, `F12S.Remaining8,
    `F12S.Remaining7, `F12S.Remaining3, `F12S.Inputs, `F12S.Next.Rows, `F12S.Next.In59, `F12S.Next.In63,
    `F12S.conj12_of_remaining9, `F12S.Next.c12_0_holds, `F12S.endpoints,
    `sorryAx, `Lean.ofReduceBool, `Lean.trustCompiler]
  for root in [`Lumen.Dyadic.c12_37, `Lumen.Seven.c12_58, `F12S.c12_37_of_six, `F12S.c12_58_of_six,
      `F12S.remaining9_of_remaining10, `F12S.conj12_of_remaining10, `F12S.conj12_of_remaining9] do
    let s := cone env [root]
    let pkg := s.toList.filter fun n => !(modOf n).startsWith "Mathlib" && !(modOf n).startsWith "Init" &&
      !(modOf n).startsWith "Std" && !(modOf n).startsWith "Lean" && !(modOf n).startsWith "Batteries" &&
      !(modOf n).startsWith "Aesop" && !(modOf n).startsWith "Qq"
    logInfo m!"cone of {root}: {s.size} constants, {pkg.length} outside the libraries"
    let present := watch.filter s.contains
    logInfo m!"  watched constants present: {present}"
    let mut hyp37 : List Name := []
    let mut hyp58 : List Name := []
    let mut men37 : List Name := []
    let mut men58 : List Name := []
    let mut structs : List Name := []
    for n in pkg do
      if let some ci := env.find? n then
        let es := [ci.type] ++ (match ci.value? (allowOpaque := true) with | some v => [v] | none => [])
        if es.any (hasHypOf · c37) then hyp37 := n :: hyp37
        if es.any (hasHypOf · c58) then hyp58 := n :: hyp58
        if es.any (fun e => (e.find? (· == c37)).isSome) then men37 := n :: men37
        if es.any (fun e => (e.find? (· == c58)).isSome) then men58 := n :: men58
        if isStructure env n then
          for f in getStructureFields env n do
            if let some fi := env.find? (n ++ f) then
              let b := fi.type.bindingBody!
              if b == c37 || b == c58 then structs := n :: structs
    logInfo m!"  constants taking the c12_37 type as a hypothesis (binder domain in type or value): {hyp37}"
    logInfo m!"  constants taking the c12_58 type as a hypothesis: {hyp58}"
    logInfo m!"  constants whose type or value mentions the c12_37 type at all: {men37}"
    logInfo m!"  constants whose type or value mentions the c12_58 type at all: {men58}"
    logInfo m!"  structures in the cone with a field of the c12_37 or c12_58 type: {structs.eraseDups}"
    let mods := (pkg.map modOf).eraseDups
    logInfo m!"  modules of the cone outside the libraries ({mods.length}): {mods}"

#print axioms F12S.conj12_of_remaining10
#print axioms F12S.remaining9_of_remaining10
#print axioms F12S.remaining10_of_remaining9
#print axioms F12S.c12_37_of_six
#print axioms F12S.c12_58_of_six
#print axioms Lumen.Dyadic.c12_37
#print axioms Lumen.Dyadic.no_long
#print axioms Lumen.Seven.c12_58
#print axioms Lumen.Seven.no_long
#print axioms F12S.conj12_of_remaining9
