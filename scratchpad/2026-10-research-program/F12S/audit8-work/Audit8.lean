import F12S.Remaining9

/-! Auditor's check file for round INT8 (`Remaining8`, `Remaining9`, `C55.Assembly2`, `Smooth.*`). Not part of the
package. -/

open Lean Meta Elab Command

#check @F12S.conj12_of_remaining8
#check @F12S.conj12_of_remaining9
#check @Niceness.conj12

/-- the transitive closure of the constants used (types, values, constructors) starting from `roots`, descending
only into constants that are not from the libraries (Mathlib, core, Batteries, ...): no library constant can mention
a package constant. -/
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
  -- (2) Remaining8 against Remaining7, Expr level
  let f7 := getStructureFields env `F12S.Remaining7
  let f8 := getStructureFields env `F12S.Remaining8
  let f9 := getStructureFields env `F12S.Remaining9
  logInfo m!"fields: Remaining7 {f7.size}, Remaining8 {f8.size}, Remaining9 {f9.size}"
  logInfo m!"Remaining8 fields = Remaining7 fields minus c12_55f, same order: {f8 == f7.filter (· != `c12_55f)}"
  let mut same8 : Nat := 0
  for f in f8 do
    if (← projBody `F12S.Remaining7 f) == (← projBody `F12S.Remaining8 f) then same8 := same8 + 1
    else logInfo m!"R7/R8 DIFFERENT type: {f}"
  logInfo m!"R8 field types Expr-identical to R7's: {same8} of {f8.size}"
  -- (3) Remaining9 against Remaining8
  let f9exp := f8.map fun f => if f == `c12_45 then `c12_45r else if f == `c12_46 then `c12_46r else f
  logInfo m!"Remaining9 fields = Remaining8 fields with c12_45 -> c12_45r, c12_46 -> c12_46r in place: {f9 == f9exp}"
  let mut same9 : Nat := 0
  for f in f8 do
    if f == `c12_45 || f == `c12_46 then continue
    if (← projBody `F12S.Remaining8 f) == (← projBody `F12S.Remaining9 f) then same9 := same9 + 1
    else logInfo m!"R8/R9 DIFFERENT type: {f}"
  logInfo m!"R9 unchanged field types Expr-identical to R8's: {same9} of {f8.size - 2}"
  -- c12_45r / c12_46r against the `small` hypotheses of the primed theorems (4th binder)
  let smallOf (n : Name) : MetaM Expr := do
    let t := (← getConstInfo n).type
    let t := t.bindingBody!.bindingBody!.bindingBody!
    return t.bindingDomain!
  logInfo m!"c12_45r == small of c12_45_holds': {(← projBody `F12S.Remaining9 `c12_45r) == (← smallOf `F12S.Smooth.c12_45_holds')}"
  logInfo m!"c12_46r == small of c12_46_holds': {(← projBody `F12S.Remaining9 `c12_46r) == (← smallOf `F12S.Smooth.c12_46_holds')}"
  -- conclusion of the primed theorems against the full fields
  let concl (n : Name) (k : Nat) : MetaM Expr := do
    let mut t := (← getConstInfo n).type
    for _ in [0:k] do t := t.bindingBody!
    if t.hasLooseBVars then throwError "{n}: conclusion depends on hypotheses"
    return t
  logInfo m!"conclusion of c12_45_holds' == R8 field c12_45: {(← concl `F12S.Smooth.c12_45_holds' 4) == (← projBody `F12S.Remaining8 `c12_45)}"
  logInfo m!"conclusion of c12_46_holds' == R8 field c12_46: {(← concl `F12S.Smooth.c12_46_holds' 4) == (← projBody `F12S.Remaining8 `c12_46)}"
  logInfo m!"conclusion of c12_46_of_r == R8 field c12_46: {(← concl `F12S.Smooth.c12_46_of_r 3) == (← projBody `F12S.Remaining8 `c12_46)}"
  logInfo m!"conclusion of c12_46_of_r == In59 field c12_46: {(← concl `F12S.Smooth.c12_46_of_r 3) == (← projBody `F12S.Next.In59 `c12_46)}"
  -- (2) c12_55_holds' against Remaining3.c12_55 and In63.c12_55
  let c55 ← concl `F12S.C55.c12_55_holds' 7
  logInfo m!"conclusion of C55.c12_55_holds' (after its 7 hypotheses) == Remaining3 field c12_55: {c55 == (← projBody `F12S.Remaining3 `c12_55)}"
  logInfo m!"conclusion of C55.c12_55_holds' == old C55.c12_55_holds conclusion type used before: {c55 == (← projBody `F12S.Next.In63 `c12_55)}"
  logInfo m!"type of C55.c12_55_holds':\n{(← getConstInfo `F12S.C55.c12_55_holds').type}"
  -- (4) the copies: type of the copy == type of the original with its first binder (I : In59) removed
  for (o, c) in [(`F12S.Next.long_digit, `F12S.Smooth.long_digit_c0), (`F12S.Smooth.smooth_big, `F12S.Smooth.smooth_big_c0),
                 (`F12S.Smooth.c12_46_holds', `F12S.Smooth.c12_46_of_r)] do
    let tyO := (← getConstInfo o).type
    let tyC := (← getConstInfo c).type
    let b := tyO.bindingBody!
    logInfo m!"{o}: first binder type {tyO.bindingDomain!}; rest closed: {!b.hasLooseBVars}; == type of {c}: {b == tyC}"
  logInfo m!"c12_0_holds type == In59 field c12_0: {(← getConstInfo `F12S.Next.c12_0_holds).type == (← projBody `F12S.Next.In59 `c12_0)}"
  -- the abbreviations against the fields (definitional, reducible)
  for (a, s, f) in [(`F12S.C55.F39, `F12S.Remaining8, `c12_39), (`F12S.C55.F45, `F12S.Remaining8, `c12_45),
      (`F12S.C55.F55s, `F12S.Remaining8, `c12_55s), (`F12S.C55.F62, `F12S.Remaining8, `c12_62),
      (`F12S.C55.F63i, `F12S.Remaining8, `c12_63i)] do
    let v := ((← getConstInfo a).value? (allowOpaque := true)).get!
    logInfo m!"{a} body == {s}.{f} type: {v == (← projBody s f)}"
  -- (2)/(8) the dependency cones
  let c55f ← projBody `F12S.Remaining7 `c12_55f
  let c43 ← projBody `F12S.Remaining5 `c12_43L0
  let c55n ← projBody `F12S.Remaining4 `c12_55n
  let watch : List Name := [`F12S.C55.In55, `F12S.C43.c12_43L0_holds, `F12S.C55.N.c12_55n_holds,
    `F12S.Remaining7, `F12S.Remaining6, `F12S.Remaining5, `F12S.Remaining4, `F12S.Remaining8, `F12S.Remaining3,
    `F12S.C55.c12_55_holds, `F12S.C55.c12_55_holds', `F12S.C55.class_digit, `F12S.C55.smooth_rows, `F12S.C55.smooth_rows',
    `F12S.Smooth.smooth_big, `F12S.Smooth.smooth_big_c0, `F12S.Smooth.c12_46_holds', `F12S.Smooth.c12_45_holds',
    `F12S.c12_55f_of_shapes, `F12S.f62_of_units, `sorryAx, `Lean.ofReduceBool, `Lean.trustCompiler]
  -- the last root is a positive control: the old chain must show In55, c12_43L0_holds, c12_55n_holds and the c12_55f type
  for root in [`F12S.conj12_of_remaining9, `F12S.conj12_of_remaining8, `F12S.conj12_of_remaining7] do
    let s := cone env [root]
    let pkg := s.toList.filter fun n => !(modOf n).startsWith "Mathlib" && !(modOf n).startsWith "Init" &&
      !(modOf n).startsWith "Std" && !(modOf n).startsWith "Lean" && !(modOf n).startsWith "Batteries" &&
      !(modOf n).startsWith "Aesop" && !(modOf n).startsWith "Qq"
    logInfo m!"cone of {root}: {s.size} constants, {pkg.length} outside the libraries"
    for w in watch do
      logInfo m!"  {root} cone contains {w}: {s.contains w}"
    -- any constant of the cone whose type or value contains the field type of c12_55f (or c12_43L0, c12_55n)
    let mut hits55f : List Name := []
    let mut hits43 : List Name := []
    let mut hits55n : List Name := []
    for n in pkg do
      if let some ci := env.find? n then
        let es := [ci.type] ++ (match ci.value? (allowOpaque := true) with | some v => [v] | none => [])
        if es.any (fun e => (e.find? (· == c55f)).isSome) then hits55f := n :: hits55f
        if es.any (fun e => (e.find? (· == c43)).isSome) then hits43 := n :: hits43
        if es.any (fun e => (e.find? (· == c55n)).isSome) then hits55n := n :: hits55n
    logInfo m!"  constants of the cone mentioning the c12_55f type: {hits55f}"
    logInfo m!"  constants of the cone mentioning the c12_43L0 type: {hits43}"
    logInfo m!"  constants of the cone mentioning the c12_55n type: {hits55n}"
    let mods := (pkg.map modOf).eraseDups
    logInfo m!"  modules of the cone outside the libraries ({mods.length}): {mods}"

#print axioms F12S.conj12_of_remaining9
#print axioms F12S.conj12_of_remaining8
#print axioms F12S.remaining8_of_remaining9
#print axioms F12S.remaining9_of_remaining8
#print axioms F12S.remaining8_of_remaining7
#print axioms F12S.C55.c12_55_holds'
#print axioms F12S.Smooth.smooth_big
#print axioms F12S.Smooth.c12_45_holds'
#print axioms F12S.Smooth.c12_46_holds'
#print axioms F12S.c12_55f_of_shapes
#print axioms F12S.f62_of_units
#print axioms F12S.Smooth.smooth_big_c0
#print axioms F12S.Smooth.c12_46_of_r
#print axioms F12S.Smooth.long_digit_c0
