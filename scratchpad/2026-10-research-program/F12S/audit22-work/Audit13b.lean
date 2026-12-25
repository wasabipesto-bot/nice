import CheckAll

/-! Integration auditor's second check file for round INT13: (1) which run theorems the four glue modules use,
(2) round 14's 296 run theorems against the round-14 audit's compiled modules, (3) constant names declared in two
compiled modules of the closures of `F12S.Remaining20` and `CheckAll`. Not part of the package. Every line to read
starts with "AUDIT". -/

open Lean

def auditIsRunName (n : Name) : Bool :=
  match n with
  | .str _ s => (s.startsWith "r6_23_" || s.startsWith "r6_24_") && (s.toList.drop 6).all Char.isDigit && !(s.toList.drop 6).isEmpty
  | _ => false

def auditLib : List String := ["Mathlib", "Init", "Std", "Lean", "Batteries", "Aesop", "Qq", "ProofWidgets",
  "Plausible", "ImportGraph", "LeanSearchClient", "Lake", "Cli"]

#eval show CoreM Unit from do
  let env ← getEnv
  let names := env.header.moduleNames
  let idxOf (m : Name) : Option Nat := names.findIdx? (· == m)
  -- (1) the glue modules
  for g in [`R14Glue_23, `R14Glue_24, `R13Glue_23, `R13Glue_24] do
    let some gi := idxOf g | IO.println s!"AUDIT glue {g}: module NOT in environment"
    let mut used : NameSet := {}
    let mut ndecl := 0
    for (n, ci) in env.constants.map₁.toList do
      if (env.getModuleIdxFor? n).map (·.toNat) == some gi then
        ndecl := ndecl + 1
        let mut cs := ci.type.getUsedConstants
        if let some v := ci.value? (allowOpaque := true) then cs := cs ++ v.getUsedConstants
        for c in cs do
          if auditIsRunName c then used := used.insert c
    let l := used.toList
    let pre := (l.map (·.getPrefix)).eraseDups
    IO.println s!"AUDIT glue {g}: {ndecl} declarations; distinct run theorems used {l.length}; their namespaces {pre}"
    -- the module that declares each used run theorem
    let mods := (l.filterMap fun c => (env.getModuleIdxFor? c).map fun i => names[i.toNat]!).eraseDups
    IO.println s!"AUDIT glue {g}: declaring modules of the used run theorems ({mods.length}): {mods}"
  -- (2) round 14's run theorems against the round-14 audit's compiled modules
  let mut same := 0
  let mut diff := 0
  let mut missing := 0
  let mut nold := 0
  for i in [23, 24] do
    for k in List.range 8 do
      let path : System.FilePath := s!"{(← IO.getEnv "HOME").getD ""}/research/f12s-r14-audit/runs/R14Run6_{i}_{k}.olean"
      let (md, _) ← readModuleData path
      for (n, ci) in md.constNames.toList.zip md.constants.toList do
        if auditIsRunName n then
          nold := nold + 1
          match env.find? (`R14Runs6 ++ n) with
          | none =>
            missing := missing + 1
            IO.println s!"AUDIT run: R14Runs6.{n} MISSING"
          | some c =>
            if c.type == ci.type && c.levelParams == ci.levelParams && c.isThm then
              same := same + 1
            else
              diff := diff + 1
              IO.println s!"AUDIT run: R14Runs6.{n} type DIFFERS"
  IO.println s!"AUDIT round-14 run theorems in the round-14 audit's 16 compiled run modules: {nold}; R14Runs6.* with Expr-identical type: {same}; differing {diff}; missing {missing}"
  let n14 := (env.constants.map₁.toList.filter fun (n, _) => n.getPrefix == `R14Runs6).length
  let nroot := (env.constants.map₁.toList.filter fun (n, _) => n.getPrefix == .anonymous && auditIsRunName n).length
  IO.println s!"AUDIT constants in namespace R14Runs6: {n14}; root-level r6_23_*/r6_24_* constants (round 13's): {nroot}"
  -- (3) duplicate declarations over the package's modules (all modules outside the libraries)
  let isLib (m : Name) : Bool := auditLib.contains m.getRoot.toString
  let mut owner : Std.HashMap Name (List Name) := {}
  let mut nmods := 0
  let mut nconst := 0
  for m in names do
    if isLib m then continue
    nmods := nmods + 1
    let (md, _) ← readModuleData (← findOLean m)
    for n in md.constNames do
      nconst := nconst + 1
      owner := owner.insert n (m :: (owner.getD n []))
  let dups := owner.toList.filter fun (_, ms) => ms.length > 1
  IO.println s!"AUDIT duplicate check: {nmods} non-library modules in CheckAll's closure (incl. itself), {nconst} constant entries, {owner.size} distinct names; names declared in two or more modules: {dups.length}"
  for (n, ms) in dups do
    IO.println s!"AUDIT   duplicate {n}: modules {ms}"
  -- names of package modules that the environment attributes to another module (a clash with a library module)
  let mut foreign := 0
  for (n, ms) in owner.toList do
    if let some i := env.getModuleIdxFor? n then
      let em := names[i.toNat]!
      if !ms.contains em then
        foreign := foreign + 1
        IO.println s!"AUDIT   {n}: declared in {ms} but attributed to {em}"
  IO.println s!"AUDIT package names attributed to a module outside their declaring modules: {foreign}"
  -- the Remaining20 closure
  let some ri := idxOf `F12S.Remaining20 | IO.println "AUDIT no F12S.Remaining20"
  let mut todo : List Nat := [ri]
  let mut seen : Std.HashSet Nat := {}
  while !todo.isEmpty do
    let i := todo.head!; todo := todo.tail!
    if seen.contains i then continue
    seen := seen.insert i
    for imp in env.header.moduleData[i]!.imports do
      if let some j := idxOf imp.module then todo := j :: todo
  let inR20 (m : Name) : Bool := match idxOf m with | some j => seen.contains j | none => false
  IO.println s!"AUDIT closure of F12S.Remaining20: {seen.size} modules ({(seen.toList.filter fun j => !isLib names[j]!).length} outside the libraries)"
  for (n, ms) in dups do
    IO.println s!"AUDIT   duplicate {n}: modules in Remaining20's closure: {ms.filter inR20}"
  -- lenN_eq in detail
  let ln := `F12S.R6.C69.lenN_eq
  match env.find? ln with
  | some ci => IO.println s!"AUDIT lenN_eq in the environment: theorem {ci.isThm}; attributed to module {(env.getModuleIdxFor? ln).map fun i => names[i.toNat]!}; type: {ci.type}"
  | none => IO.println "AUDIT lenN_eq: not in the environment"
  let mut tys : List Expr := []
  for m in [`R6Check69SoundC, `R6Check69SoundN4a] do
    let (md, _) ← readModuleData (← findOLean m)
    for (n, ci) in md.constNames.toList.zip md.constants.toList do
      if n == ln then
        tys := ci.type :: tys
        IO.println s!"AUDIT lenN_eq in the compiled module {m}: theorem {ci.isThm}, levelParams {ci.levelParams}"
  IO.println s!"AUDIT lenN_eq: the two compiled copies have Expr-identical types: {tys.length == 2 && tys[0]! == tys[1]!}"
  -- users of lenN_eq
  let mut users : List Name := []
  for (n, ci) in env.constants.map₁.toList do
    if let some v := ci.value? (allowOpaque := true) then
      if v.getUsedConstants.contains ln || ci.type.getUsedConstants.contains ln then users := n :: users
  IO.println s!"AUDIT constants that use lenN_eq ({users.length}): {users.take 30}"
