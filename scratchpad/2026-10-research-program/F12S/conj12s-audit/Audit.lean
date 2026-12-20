import F12S.Main
open Lean Meta Elab Command

set_option pp.all false

-- 1. the statements
#check @F12S.conj12_of_inputs
#check @F12S.conj12_of_inputs_E
#check @F12S.endpoints
#print Niceness.conj12
#print Niceness.Nice
#print Niceness.Pandigital
#print Niceness.word
#print F12S.Inputs
#print F12S.Endpoints

-- 2. axioms
#print axioms F12S.conj12_of_inputs
#print axioms F12S.conj12_of_inputs_E
#print axioms F12S.endpoints

-- 3. where the upstream names live, and that the theorem type is literally `Inputs → Niceness.conj12`
#eval show CommandElabM Unit from do
  let env ← getEnv
  for n in [``Niceness.conj12, ``Niceness.Nice, ``Niceness.Pandigital, ``Niceness.word, ``Niceness.dig,
            ``F12S.Inputs, ``F12S.conj12_of_inputs] do
    let mod := (env.getModuleIdxFor? n).map (fun i => env.header.moduleNames[i.toNat]!)
    logInfo m!"{n} declared in module {mod}"
  let some ci := env.find? ``F12S.conj12_of_inputs | throwError "missing"
  let expected : Expr := .forallE `I (.const ``F12S.Inputs []) (.const ``Niceness.conj12 []) .default
  logInfo m!"type == (Inputs → Niceness.conj12) syntactically (up to binder names): {ci.type.eqv expected || (ci.type.isArrow && ci.type.bindingDomain! == .const ``F12S.Inputs [] && ci.type.bindingBody! == .const ``Niceness.conj12 [])}"

-- 4. which fields of Inputs the proof term of conj12_of_inputs reaches (transitively, through F12S constants)
partial def reach (env : Environment) (todo : List Name) (seen : NameSet) : NameSet :=
  match todo with
  | [] => seen
  | n :: rest =>
    if seen.contains n then reach env rest seen else
    let seen := seen.insert n
    let consts := match env.find? n with
      | some ci => (match ci.value? (allowOpaque := true) with | some v => (Expr.getUsedConstants v).toList | none => []) ++ (Expr.getUsedConstants ci.type).toList
      | none => []
    let next := consts.filter fun c => (`F12S).isPrefixOf c
    reach env (next ++ rest) seen

#eval show CommandElabM Unit from do
  let env ← getEnv
  let s := reach env [``F12S.conj12_of_inputs] {}
  let fields := (getStructureFields env ``F12S.Inputs).toList
  logInfo m!"fields ({fields.length}): {fields}"
  for f in fields do
    logInfo m!"{f}: used = {s.contains (``F12S.Inputs ++ f)}"
  logInfo m!"F12S constants reached: {s.toList.length}; Probe constants reached: {s.toList.filter fun c => [`F12S.jEnd, `F12S.kEnd, `F12S.climb, `F12S.endsSmall].contains c}"
