import F12S.Remaining9
import SevenRow

/-! PR 136 referee A: the field check and the cone search (own file). -/
open F12S

/-- the field check: a term of the type of `Remaining9.c12_58`, from `R` through the six projections only -/
theorem pr136_field_check (R : F12S.Remaining9) : type_of% R.c12_58 :=
  Lumen.Seven.c12_58 ⟨R.c12_64, R.c12_65b, R.c12_67, R.c12_68, R.c12_69, R.c12_63i⟩

#print axioms pr136_field_check

open Lean Meta in
-- syntactic comparison of the conclusion types and of the six hypothesis types
#eval show MetaM Unit from do
  let cmp (a b : Name) : MetaM Unit := do
    let ta := (← getConstInfo a).type
    let tb := (← getConstInfo b).type
    forallBoundedTelescope ta (some 1) fun _ x => forallBoundedTelescope tb (some 1) fun _ y => do
      logInfo m!"{a} vs {b}: syntactically equal = {x == y}, fvars = {x.hasFVar || y.hasFVar}"
  cmp ``F12S.Remaining9.c12_58 ``Lumen.Seven.c12_58
  for f in [`c12_64, `c12_65b, `c12_67, `c12_68, `c12_69, `c12_63i] do
    cmp (`F12S.Remaining9 ++ f) (`Lumen.Dyadic.Given ++ f)
  logInfo m!"Given has {(getStructureFields (← getEnv) ``Lumen.Dyadic.Given).size} fields: {getStructureFields (← getEnv) ``Lumen.Dyadic.Given}"

open Lean Meta in
-- the cone of c12_58 and of the field check
#eval show MetaM Unit from do
  let env ← getEnv
  let mut seen : NameSet := {}
  let mut todo : Array Name := #[``pr136_field_check, ``Lumen.Seven.c12_58]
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
  let all := seen.toList.map toString
  logInfo m!"cone size: {all.length}"
  let bad := ["c12_58", "c12_55s", "c12_55f", "In55", "c12_70_holds", "Remaining", "Inputs"]
  for b in bad do
    let hits := all.filter (fun s => (s.splitOn b).length > 1)
    logInfo m!"pattern {b}: {hits.length} hits {hits}"
  let lum := all.filter (fun s => s.startsWith "Lumen.Dyadic" || s.startsWith "Lumen.Seven")
  logInfo m!"Lumen.Dyadic / Lumen.Seven constants in the cone ({lum.length}): {lum}"
  let mods := (seen.toList.filterMap fun n => (env.getModuleIdxFor? n).map fun i => env.header.moduleNames[i.toNat]!)
  let mset := mods.foldl (fun (s : NameSet) m => s.insert m) {}
  let nonMath := mset.toList.filter fun m => !(m.toString.startsWith "Mathlib" || m.toString.startsWith "Init" || m.toString.startsWith "Std" || m.toString.startsWith "Lean" || m.toString.startsWith "Batteries" || m.toString.startsWith "Aesop" || m.toString.startsWith "Qq" || m.toString.startsWith "Plausible" || m.toString.startsWith "ProofWidgets" || m.toString.startsWith "ImportGraph" || m.toString.startsWith "LeanSearchClient")
  logInfo m!"non-library modules the cone draws from: {nonMath}"
  let ax := seen.toList.filter fun n => match env.find? n with | some (.axiomInfo _) => true | _ => false
  logInfo m!"axioms in the cone: {ax}"
  let env2 := env.header.moduleNames.filter fun m => (m.toString.splitOn "Dyadic").length > 1 || (m.toString.splitOn "Six").length > 1 || (m.toString.splitOn "Classes").length > 1 || (m.toString.splitOn "Affine").length > 1
  logInfo m!"modules of the environment named like 134 conclusion modules: {env2}"
