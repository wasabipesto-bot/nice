import F12S.Remaining10
import F12S.Smooth.Big
import UpperRow

/-! PR 138 referee A: the field check and the cone search (own file, not contributed). -/
open F12S

/-- the field check for `c12_46r`: a term of the type of `Remaining10.c12_46r`, from the six projections only -/
theorem pr138_field_46r (R : F12S.Remaining10) : type_of% R.c12_46r :=
  Lumen.Mixed.c12_46r ⟨R.c12_64, R.c12_65b, R.c12_67, R.c12_68, R.c12_69, R.c12_63i⟩

/-- the field check for `c12_45r` -/
theorem pr138_field_45r (R : F12S.Remaining10) : type_of% R.c12_45r :=
  Lumen.Mixed.c12_45r ⟨R.c12_64, R.c12_65b, R.c12_67, R.c12_68, R.c12_69, R.c12_63i⟩

/-- the stronger contributed `c12_46` (all 591 bases) from the same six projections -/
theorem pr138_full_46 (R : F12S.Remaining10) : ∀ i j, 3 ≤ i → 3 ≤ j → 16000000 < 2 ^ i * 3 ^ j →
    2 ^ i * 3 ^ j < 10 ^ 16 → NoTwoRun (2 ^ i * 3 ^ j + 1) :=
  Lumen.Mixed.c12_46 ⟨R.c12_64, R.c12_65b, R.c12_67, R.c12_68, R.c12_69, R.c12_63i⟩

/-- reducible-transparency identity of the two conclusion types -/
example (R : F12S.Remaining10) (I : Lumen.Dyadic.Given) :
    type_of% R.c12_46r = type_of% (Lumen.Mixed.c12_46r I) := by with_reducible rfl
example (R : F12S.Remaining10) (I : Lumen.Dyadic.Given) :
    type_of% R.c12_45r = type_of% (Lumen.Mixed.c12_45r I) := by with_reducible rfl

#print axioms pr138_field_46r
#print axioms pr138_field_45r
#print axioms pr138_full_46
#print axioms Lumen.Mixed.c12_46r
#print axioms Lumen.Mixed.c12_45r
#print axioms Lumen.Mixed.c12_46
#print axioms Lumen.Mixed.finite

open Lean Meta in
-- syntactic comparison of the conclusion types and of the six hypothesis types
#eval show MetaM Unit from do
  let cmp (a b : Name) : MetaM Unit := do
    let ta := (← getConstInfo a).type
    let tb := (← getConstInfo b).type
    forallBoundedTelescope ta (some 1) fun _ x => forallBoundedTelescope tb (some 1) fun _ y => do
      logInfo m!"{a} vs {b}: syntactically equal = {x == y}, fvars = {x.hasFVar || y.hasFVar}"
  cmp ``F12S.Remaining10.c12_46r ``Lumen.Mixed.c12_46r
  cmp ``F12S.Remaining10.c12_45r ``Lumen.Mixed.c12_45r
  for f in [`c12_64, `c12_65b, `c12_67, `c12_68, `c12_69, `c12_63i] do
    cmp (`F12S.Remaining10 ++ f) (`Lumen.Dyadic.Given ++ f)
  logInfo m!"Given has {(getStructureFields (← getEnv) ``Lumen.Dyadic.Given).size} fields: {getStructureFields (← getEnv) ``Lumen.Dyadic.Given}"

/-- does `e` contain a ∀ or λ binder whose domain is `ty`? -/
partial def binderHas (ty : Lean.Expr) : Lean.Expr → Bool
  | .forallE _ d b _ => d == ty || binderHas ty d || binderHas ty b
  | .lam _ d b _ => d == ty || binderHas ty d || binderHas ty b
  | .app f a => binderHas ty f || binderHas ty a
  | .mdata _ e => binderHas ty e
  | .letE _ t v b _ => binderHas ty t || binderHas ty v || binderHas ty b
  | .proj _ _ e => binderHas ty e
  | _ => false

open Lean Meta in
-- cone search: names, hypothesis types, structures, axioms, modules
#eval show MetaM Unit from do
  let env ← getEnv
  let cone (roots : Array Name) : NameSet := Id.run do
    let mut seen : NameSet := {}
    let mut todo := roots
    while h : todo.size > 0 do
      let n := todo.back
      todo := todo.pop
      if seen.contains n then continue
      seen := seen.insert n
      match env.find? n with
      | none => pure ()
      | some ci =>
        for c in ci.type.getUsedConstants do
          if !seen.contains c then todo := todo.push c
        if let some v := ci.value? (allowOpaque := true) then
          for c in v.getUsedConstants do
            if !seen.contains c then todo := todo.push c
        if let .inductInfo ii := ci then
          for c in ii.ctors do
            if !seen.contains c then todo := todo.push c
    return seen
  -- the watched types (closed terms: the field types under the structure binder)
  let fieldType (s f : Name) : MetaM Expr := do
    let t := (← getConstInfo (s ++ f)).type
    forallBoundedTelescope t (some 1) fun _ b => pure b
  let w46r ← fieldType ``F12S.Remaining10 `c12_46r
  let w45r ← fieldType ``F12S.Remaining10 `c12_45r
  let w46 ← fieldType ``F12S.Remaining8 `c12_46
  let w45 ← fieldType ``F12S.Remaining8 `c12_45
  let watched := [("c12_46r", w46r), ("c12_45r", w45r), ("c12_46", w46), ("c12_45", w45)]
  let report (root : Name) (extra : Array Name) : MetaM Unit := do
    let s := cone (#[root] ++ extra)
    let all := s.toList
    let outside := all.filter fun n => match env.getModuleIdxFor? n with
      | some i => let m := (env.header.moduleNames[i.toNat]!).toString
                  !(m.startsWith "Mathlib" || m.startsWith "Init" || m.startsWith "Std" || m.startsWith "Lean" ||
                    m.startsWith "Batteries" || m.startsWith "Aesop" || m.startsWith "Qq" || m.startsWith "Plausible")
      | none => true
    logInfo m!"cone of {root}: {all.length} constants, {outside.length} outside the libraries"
    for b in ["c12_45", "c12_46", "smooth_big", "c12_70_holds", "Remaining", "In59", "In63", "Inputs", "Rows",
              "c12_45_holds", "c12_46_holds", "sorryAx", "ofReduceBool", "trustCompiler", "DyadicRow", "SevenRow",
              "Lumen.Dyadic.c12_37", "Lumen.Seven.c12_58", "no_long"] do
      let hits := all.filter (fun n => (n.toString.splitOn b).length > 1)
      logInfo m!"  name pattern {b}: {hits}"
    for (lbl, ty) in watched do
      let mut hyp : Array Name := #[]
      let mut men : Array Name := #[]
      for n in all do
        if let some ci := env.find? n then
          if (ci.type.find? (· == ty)).isSome then men := men.push n
          -- a binder whose domain is the watched type
          if binderHas ty ci.type || (match ci.value? (allowOpaque := true) with | some v => binderHas ty v | none => false) then
            hyp := hyp.push n
      logInfo m!"  type {lbl}: taken as a hypothesis by {hyp}; mentioned in the type of {men}"
    let structs := all.filter fun n => isStructure env n
    let bad := structs.filter fun n => (getStructureFields env n).any fun f =>
      match env.find? (n ++ f) with
      | some ci => watched.any fun (_, ty) => (ci.type.find? (· == ty)).isSome
      | none => false
    logInfo m!"  structures in the cone: {structs.length}; with a field of a watched type: {bad}"
    let ax := all.filter fun n => match env.find? n with | some (.axiomInfo _) => true | _ => false
    logInfo m!"  axioms in the cone: {ax}"
    let mods := (all.filterMap fun n => (env.getModuleIdxFor? n).map fun i => env.header.moduleNames[i.toNat]!)
    let mset := mods.foldl (fun (s : NameSet) m => s.insert m) {}
    let nonLib := mset.toList.filter fun m => let t := m.toString
      !(t.startsWith "Mathlib" || t.startsWith "Init" || t.startsWith "Std" || t.startsWith "Lean" ||
        t.startsWith "Batteries" || t.startsWith "Aesop" || t.startsWith "Qq" || t.startsWith "Plausible")
    logInfo m!"  non-library modules: {nonLib}"
  report ``Lumen.Mixed.c12_46r #[]
  report ``Lumen.Mixed.c12_45r #[]
  report ``pr138_field_46r #[]
  report ``pr138_field_45r #[]
  -- positive control: the detector must find the consumers of the old chain
  report ``F12S.conj12_of_remaining10 #[]
