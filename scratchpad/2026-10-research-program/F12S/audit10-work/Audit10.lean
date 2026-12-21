import F12S.Remaining11

/-! Auditor's check file for round INT10 (`C38C45C46`, `Remaining11`, the contributed `UpperRow`, `MixedRow`,
`FourThree`, `Shifts`, the generated `MixedLedger`, `OddCert`). Not part of the package. -/

open Lean Meta Elab Command

#check @F12S.conj12_of_remaining11
#check @F12S.remaining10_of_remaining11
#check @F12S.remaining11_of_remaining10
#check @F12S.c12_65b_of_ordinary
#check @F12S.c12_38_of_six
#check @F12S.c12_46r_of_six
#check @F12S.c12_45r_of_six
#check @Lumen.Mixed.c12_46r
#check @Lumen.Mixed.c12_45r
#check @Lumen.Mixed.c12_46
#check @Lumen.Mixed.finite
#check @Lumen.Mixed.Good
#check @Lumen.FourThree.c12_38
#check @Lumen.FourThree.r1n
#check @Lumen.UnitPairs.c12_65b
#check @Lumen.UnitPairs.wide
#check @Niceness.conj12
#print Lumen.UnitPairs.Ordinary
#print Lumen.Mixed.Good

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

/-- the first four-way `Or` along the ∀-spine (domains and bodies) -/
partial def findOr (e : Expr) : Option (Expr × Expr × Expr × Expr) :=
  match e with
  | .app (.app (.const ``Or _) a) (.app (.app (.const ``Or _) b) (.app (.app (.const ``Or _) c) d)) => some (a, b, c, d)
  | .forallE _ d b _ => (findOr d).orElse fun _ => findOr b
  | _ => none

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
  logInfo m!"type of conj12_of_remaining11 == (Remaining11 → Niceness.conj12): {(← getConstInfo `F12S.conj12_of_remaining11).type == (← mkArrow (mkConst `F12S.Remaining11) (mkConst `Niceness.conj12))}"
  -- (3) Remaining11 against Remaining10
  let f10 := getStructureFields env `F12S.Remaining10
  let f11 := getStructureFields env `F12S.Remaining11
  logInfo m!"fields: Remaining10 {f10.size}, Remaining11 {f11.size}"
  let exp := (f10.filter (fun f => f != `c12_38 && f != `c12_46r && f != `c12_45r)).map
    (fun f => if f == `c12_65b then `c12_65o else f)
  logInfo m!"Remaining11 fields = Remaining10 fields minus c12_38, c12_46r, c12_45r, c12_65b → c12_65o in place: {f11 == exp}"
  let mut same : Nat := 0
  for f in f11 do
    if f == `c12_65o then continue
    if (← projBody `F12S.Remaining10 f) == (← projBody `F12S.Remaining11 f) then same := same + 1
    else logInfo m!"R10/R11 DIFFERENT type: {f}"
  logInfo m!"R11 field types (other than c12_65o) Expr-identical to R10's: {same} of {f11.size - 1}"
  let t65o ← projBody `F12S.Remaining11 `c12_65o
  logInfo m!"type of field c12_65o == const Lumen.UnitPairs.Ordinary: {t65o == mkConst `Lumen.UnitPairs.Ordinary}"
  let c38 ← projBody `F12S.Remaining10 `c12_38
  let c46r ← projBody `F12S.Remaining10 `c12_46r
  let c45r ← projBody `F12S.Remaining10 `c12_45r
  let c65b ← projBody `F12S.Remaining10 `c12_65b
  let c45 ← projBody `F12S.Remaining8 `c12_45
  let c46 ← projBody `F12S.Remaining8 `c12_46
  -- Ordinary unfolded against c12_65b with two disjuncts removed
  let ordV := ((← getConstInfo `Lumen.UnitPairs.Ordinary).value? (allowOpaque := true)).get!
  let red := c65b.replace fun s =>
    match s with
    | .app (.app (.const ``Or _) a) (.app (.app (.const ``Or _) _b) (.app (.app (.const ``Or _) c) _d)) =>
      some (mkApp2 (mkConst ``Or) a c)
    | _ => none
  logInfo m!"Ordinary (value) == c12_65b with disjuncts 2 and 4 of its 4-way Or removed: {ordV == red}"
  logInfo m!"c12_65b != Ordinary: {c65b != ordV}"
  match findOr c65b with
  | some (a, b, c, d) => logInfo m!"c12_65b's disjuncts:\n kept 1: {a}\n removed 2: {b}\n kept 3: {c}\n removed 4: {d}"
  | none => logInfo m!"c12_65b: four-way Or NOT FOUND"
  -- (4) the four theorems: binder domains and the conclusion, Expr level
  let six : List Name := [`c12_64, `c12_65b, `c12_67, `c12_68, `c12_69, `c12_63i]
  for (thm, fld) in [(`F12S.c12_38_of_six, c38), (`F12S.c12_46r_of_six, c46r), (`F12S.c12_45r_of_six, c45r)] do
    let mut t := (← getConstInfo thm).type
    let mut ok := true
    for f in six do
      let d := t.bindingDomain!
      if d.hasLooseBVars then ok := false
      if d != (← projBody `F12S.Remaining10 f) then
        ok := false
        logInfo m!"{thm}: binder for {f} DIFFERS"
      t := t.bindingBody!
    logInfo m!"{thm}: six binder domains closed and Expr-identical to Remaining10 fields {six}: {ok}"
    logInfo m!"{thm}: conclusion closed: {!t.hasLooseBVars}; == the Remaining10 field type: {t == fld}"
  let tO := (← getConstInfo `F12S.c12_65b_of_ordinary).type
  logInfo m!"F12S.c12_65b_of_ordinary: binder == Ordinary: {tO.bindingDomain! == mkConst `Lumen.UnitPairs.Ordinary}; conclusion closed {!tO.bindingBody!.hasLooseBVars}, == Remaining10.c12_65b type: {tO.bindingBody! == c65b}"
  let tU := (← getConstInfo `Lumen.UnitPairs.c12_65b).type
  logInfo m!"Lumen.UnitPairs.c12_65b : Ordinary → (c12_65b type): {tU.bindingDomain! == mkConst `Lumen.UnitPairs.Ordinary && tU.bindingBody! == c65b}"
  -- Given against Remaining10, and the contributed theorems' types
  let fg := getStructureFields env `Lumen.Dyadic.Given
  logInfo m!"Lumen.Dyadic.Given fields: {fg}"
  let mut sameG : Nat := 0
  for f in fg do
    if (← projBody `Lumen.Dyadic.Given f) == (← projBody `F12S.Remaining10 f) then sameG := sameG + 1
  logInfo m!"Given field types Expr-identical to Remaining10's: {sameG} of {fg.size}"
  for (n, ty) in [(`Lumen.FourThree.c12_38, c38), (`Lumen.Mixed.c12_46r, c46r), (`Lumen.Mixed.c12_45r, c45r),
      (`Lumen.Mixed.c12_46, c46)] do
    let t := (← getConstInfo n).type
    logInfo m!"{n} : Given → (field type): {t.bindingDomain! == mkConst `Lumen.Dyadic.Given && t.bindingBody! == ty}"
  -- the values of the maps
  for n in [`F12S.c12_65b_of_ordinary, `F12S.c12_38_of_six, `F12S.c12_46r_of_six, `F12S.c12_45r_of_six,
      `F12S.remaining10_of_remaining11, `F12S.remaining11_of_remaining10, `F12S.conj12_of_remaining11,
      `Lumen.Mixed.c12_46r] do
    logInfo m!"value of {n}:\n{((← getConstInfo n).value? (allowOpaque := true)).get!}"
  -- arguments of remaining10_of_remaining11
  let v := ((← getConstInfo `F12S.remaining10_of_remaining11).value? (allowOpaque := true)).get!
  let body := v.bindingBody!
  let args := body.getAppArgs
  logInfo m!"remaining10_of_remaining11 body head: {body.getAppFn}, {args.size} args"
  let isProj (e : Expr) : Option Name :=
    match e with
    | .app (.const n _) (.bvar 0) => if n.getPrefix == `F12S.Remaining11 then some n.getString!.toName else none
    | .proj `F12S.Remaining11 i (.bvar 0) => some (f11[i]!)
    | _ => none
  let isRebuilt (e : Expr) : Bool :=
    match e with
    | .app (.const `F12S.c12_65b_of_ordinary _) a => isProj a == some `c12_65o
    | _ => false
  let mut report : Array String := #[]
  let mut bad : Nat := 0
  for (a, f) in args.toList.zip f10.toList do
    match isProj a with
    | some p => report := report.push s!"{f} := R.{p}"; if p != f then bad := bad + 1
    | none =>
      if f == `c12_65b then
        report := report.push s!"{f} := rebuilt? {isRebuilt a}"
        if !isRebuilt a then bad := bad + 1
      else
        let h := a.getAppFn
        let as := a.getAppArgs.toList
        let desc := as.map fun x => if isRebuilt x then "c12_65b_of_ordinary R.c12_65o" else toString (isProj x)
        report := report.push s!"{f} := {h} {desc}"
        let expectHead := if f == `c12_38 then `F12S.c12_38_of_six else if f == `c12_46r then `F12S.c12_46r_of_six
          else if f == `c12_45r then `F12S.c12_45r_of_six else `none
        if h != mkConst expectHead then bad := bad + 1
        if as.length != 6 then bad := bad + 1
        else
          for (x, s) in as.zip six do
            let good := if s == `c12_65b then isRebuilt x else isProj x == some s
            if !good then bad := bad + 1
  logInfo m!"{report}\nnon-conforming arguments: {bad}"
  -- (5a) cones
  let watch : List Name := [`F12S.Remaining10, `F12S.Remaining10.c12_38, `F12S.Remaining10.c12_46r,
    `F12S.Remaining10.c12_45r, `F12S.Remaining10.c12_65b, `F12S.Remaining9, `F12S.Remaining8, `F12S.Remaining8.c12_45,
    `F12S.Remaining8.c12_46, `F12S.Remaining7, `F12S.Remaining3, `F12S.Inputs, `F12S.Next.Rows, `F12S.Next.In59,
    `F12S.Next.In63, `F12S.conj12_of_remaining10, `F12S.Smooth.smooth_big, `F12S.Smooth.smooth_big_c0,
    `Lumen.Mixed.finite, `Lumen.Mixed.c12_46, `Lumen.Mixed.no_long, `Lumen.Mixed.upper, `Lumen.Dyadic.Given,
    `Lumen.UnitPairs.wide, `Lumen.FourThree.r1n, `F12S.Next.c12_0_holds, `F12S.endpoints,
    `sorryAx, `Lean.ofReduceBool, `Lean.trustCompiler]
  let tys : List (String × Expr) := [("c12_38", c38), ("c12_46r", c46r), ("c12_45r", c45r), ("c12_45", c45),
    ("c12_46", c46), ("c12_65b", c65b)]
  let mut results : Array (Name × List (String × List Name × List Name)) := #[]
  for root in [`Lumen.UnitPairs.wide, `Lumen.UnitPairs.c12_65b, `Lumen.FourThree.c12_38, `Lumen.Mixed.c12_46r,
      `Lumen.Mixed.c12_45r, `F12S.c12_65b_of_ordinary, `F12S.c12_38_of_six, `F12S.c12_46r_of_six,
      `F12S.c12_45r_of_six, `F12S.Smooth.smooth_big, `F12S.Smooth.smooth_big_c0,
      `F12S.remaining10_of_remaining11, `F12S.conj12_of_remaining11, `F12S.conj12_of_remaining10] do
    let s := cone env [root]
    let pkg := s.toList.filter fun n => !(modOf n).startsWith "Mathlib" && !(modOf n).startsWith "Init" &&
      !(modOf n).startsWith "Std" && !(modOf n).startsWith "Lean" && !(modOf n).startsWith "Batteries" &&
      !(modOf n).startsWith "Aesop" && !(modOf n).startsWith "Qq"
    logInfo m!"cone of {root}: {s.size} constants, {pkg.length} outside the libraries"
    logInfo m!"  watched constants present: {watch.filter s.contains}"
    let mut per : List (String × List Name × List Name) := []
    for (nm, ty) in tys do
      let mut hyp : List Name := []
      let mut men : List Name := []
      for n in pkg do
        if let some ci := env.find? n then
          let es := [ci.type] ++ (match ci.value? (allowOpaque := true) with | some v => [v] | none => [])
          if es.any (hasHypOf · ty) then hyp := n :: hyp
          if es.any (fun e => (e.find? (· == ty)).isSome) then men := n :: men
      logInfo m!"  {nm} type: taken as a hypothesis by {hyp.reverse}; mentioned by {men.reverse}"
      per := (nm, hyp, men) :: per
    let mut structs : List Name := []
    for n in pkg do
      if isStructure env n then
        for f in getStructureFields env n do
          if let some fi := env.find? (n ++ f) then
            let b := fi.type.bindingBody!
            if tys.any (fun (_, ty) => b == ty) then structs := n :: structs
    logInfo m!"  structures in the cone with a field of one of these types: {structs.eraseDups}"
    results := results.push (root, per)
    let mods := (pkg.map modOf).eraseDups
    logInfo m!"  modules of the cone outside the libraries ({mods.length}): {mods}"
  -- compare the main cone with the control, per type
  let r11 := (results.find? (·.1 == `F12S.conj12_of_remaining11)).get!.2
  let r10 := (results.find? (·.1 == `F12S.conj12_of_remaining10)).get!.2
  for ((nm, h11, m11), (_, h10, m10)) in r11.zip r10 do
    logInfo m!"{nm}: hypothesis-takers only in R11 cone: {h11.filter (!h10.contains ·)}; only in R10 cone: {h10.filter (!h11.contains ·)}; mentioners only in R11: {m11.filter (!m10.contains ·)}; only in R10: {m10.filter (!m11.contains ·)}"

#print axioms F12S.conj12_of_remaining11
#print axioms F12S.remaining10_of_remaining11
#print axioms F12S.remaining11_of_remaining10
#print axioms F12S.c12_65b_of_ordinary
#print axioms F12S.c12_38_of_six
#print axioms F12S.c12_46r_of_six
#print axioms F12S.c12_45r_of_six
#print axioms Lumen.Mixed.c12_46r
#print axioms Lumen.Mixed.c12_45r
#print axioms Lumen.Mixed.finite
#print axioms Lumen.FourThree.c12_38
#print axioms Lumen.FourThree.r1n
#print axioms Lumen.UnitPairs.c12_65b
#print axioms Lumen.UnitPairs.wide
#print axioms F12S.conj12_of_remaining10
