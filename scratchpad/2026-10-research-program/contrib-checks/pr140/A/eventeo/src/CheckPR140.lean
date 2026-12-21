import FourThree
import F12S.Remaining10

/- Referee A of PR 140: THE FIELD CHECK and the cone search (my own file). -/
open Lean Meta Elab Command

/-- the field `c12_38` of `Remaining10`, filled from six projections of the same `R` -/
theorem pr140_field_check (R : F12S.Remaining10) : type_of% R.c12_38 :=
  Lumen.FourThree.c12_38 ⟨R.c12_64, R.c12_65b, R.c12_67, R.c12_68, R.c12_69, R.c12_63i⟩

#print axioms pr140_field_check
#print axioms Lumen.FourThree.c12_38
#print axioms Lumen.FourThree.no_long

/-- syntactic comparison of the conclusion and of the six input types (one binder opened on each side) -/
def cmpAfterOne (a b : Name) : MetaM Unit := do
  let env ← getEnv
  let ta := (env.find? a).get!.type
  let tb := (env.find? b).get!.type
  forallBoundedTelescope ta (some 1) fun _ ba =>
  forallBoundedTelescope tb (some 1) fun _ bb =>
    logInfo m!"{a} vs {b}: equal {ba == bb}, fvars left {ba.hasFVar} {bb.hasFVar}"

#eval cmpAfterOne ``F12S.Remaining10.c12_38 ``Lumen.FourThree.c12_38
#eval cmpAfterOne ``F12S.Remaining10.c12_64 ``Lumen.Dyadic.Given.c12_64
#eval cmpAfterOne ``F12S.Remaining10.c12_65b ``Lumen.Dyadic.Given.c12_65b
#eval cmpAfterOne ``F12S.Remaining10.c12_67 ``Lumen.Dyadic.Given.c12_67
#eval cmpAfterOne ``F12S.Remaining10.c12_68 ``Lumen.Dyadic.Given.c12_68
#eval cmpAfterOne ``F12S.Remaining10.c12_69 ``Lumen.Dyadic.Given.c12_69
#eval cmpAfterOne ``F12S.Remaining10.c12_63i ``Lumen.Dyadic.Given.c12_63i

-- `Given` has exactly six fields
#eval show MetaM Unit from do
  let env ← getEnv
  logInfo m!"Given fields: {getStructureFields env ``Lumen.Dyadic.Given}"

partial def coneAux (env : Environment) : List Name → NameSet → NameSet
  | [], s => s
  | n :: rest, s =>
    if s.contains n then coneAux env rest s else
    let s := s.insert n
    match env.find? n with
    | none => coneAux env rest s
    | some ci =>
      let extra : List Name := match ci with
        | .inductInfo v => v.ctors
        | .ctorInfo v => [v.induct]
        | _ => []
      let ts := extra ++ ci.type.getUsedConstants.toList
      let vs := match ci.value? (allowOpaque := true) with
        | some v => v.getUsedConstants.toList
        | none => []
      coneAux env (ts ++ vs ++ rest) s

def libPrefixes : List String := ["Mathlib", "Init", "Lean", "Std", "Batteries", "Aesop", "Qq", "Plausible",
  "ProofWidgets", "ImportGraph", "LeanSearchClient"]

#eval show CommandElabM Unit from do
  let env ← getEnv
  let s := coneAux env [``pr140_field_check, ``Lumen.FourThree.c12_38] {}
  logInfo m!"cone size {s.size}"
  for pat in ["c12_38", "c12_45", "c12_46", "c12_70_holds", "smooth_big", "Smooth", "Remaining", "sorryAx",
      "Inputs", "MixedRow", "OddGap", "UpperRow", "Sweep", "Lumen.Mixed", "Lumen.FourThree"] do
    let hits := s.toList.filter (fun n => (n.toString.splitOn pat).length > 1)
    logInfo m!"{pat}: {hits.length} {hits}"
  let ax := s.toList.filter (fun n => match env.find? n with | some (.axiomInfo _) => true | _ => false)
  logInfo m!"axioms in cone: {ax}"
  let mods := s.toList.filterMap (fun n => (env.getModuleIdxFor? n).map (fun i => env.header.moduleNames[i.toNat]!))
  let mods := mods.foldl (fun (acc : List Name) m => if acc.contains m then acc else m :: acc) []
  let own := mods.filter (fun m => !(libPrefixes.any (fun p => m.toString.startsWith p)))
  logInfo m!"non-library modules in cone ({own.length}): {own}"
  let present := env.header.moduleNames.toList.filter (fun m =>
    ["MixedRow", "OddGap", "UpperRow", "Sweep"].contains m.toString)
  logInfo m!"PR 138 conclusion modules present in the environment: {present}"

/-- the closed type of a field: open the structure binder (the body does not depend on it) -/
def fieldType (n : Name) : MetaM Expr := do
  let ty := ((← getEnv).find? n).get!.type
  match ty with
  | .forallE _ _ b _ => if b.hasLooseBVars then throwError "dependent {n}" else pure b
  | _ => throwError "not a field {n}"

/-- a ∀ or λ binder in `e` whose domain is `t` -/
def hasHypOf (e t : Expr) : Bool :=
  (e.find? (fun s => match s with
    | .forallE _ d _ _ => d == t
    | .lam _ d _ _ => d == t
    | _ => false)).isSome

def mentions (e t : Expr) : Bool := (e.find? (fun s => s == t)).isSome

#eval show MetaM Unit from do
  let env ← getEnv
  let s := coneAux env [``Lumen.FourThree.c12_38] {}
  logInfo m!"cone of Lumen.FourThree.c12_38 alone: {s.size} constants"
  let watched := [``F12S.Remaining10.c12_38, ``F12S.Remaining10.c12_46r, ``F12S.Remaining10.c12_45r]
  for w in watched do
    let t ← fieldType w
    let hyp := s.toList.filter (fun n => match env.find? n with
      | some ci => hasHypOf ci.type t || (match ci.value? (allowOpaque := true) with
          | some v => hasHypOf v t | none => false)
      | none => false)
    let men := s.toList.filter (fun n => match env.find? n with
      | some ci => mentions ci.type t || (match ci.value? (allowOpaque := true) with
          | some v => mentions v t | none => false)
      | none => false)
    logInfo m!"{w}: constants in the cone taking its type as a hypothesis: {hyp}; mentioning its type: {men}"
  for w in [`Lean.ofReduceBool, `Lean.trustCompiler, ``sorryAx, ``F12S.Remaining9, ``F12S.Remaining10,
      ``F12S.Remaining8, ``F12S.Inputs] do
    logInfo m!"{w} in cone: {s.contains w}"

-- positive control of `hasHypOf`: the cone of my field-check term contains `Remaining10.mk`, which takes the
-- c12_38 type as a hypothesis
#eval show MetaM Unit from do
  let env ← getEnv
  let s := coneAux env [``pr140_field_check] {}
  let t ← fieldType ``F12S.Remaining10.c12_38
  let hyp := s.toList.filter (fun n => match env.find? n with
    | some ci => hasHypOf ci.type t
    | none => false)
  logInfo m!"positive control: constants of the field-check cone with a c12_38-typed binder in their type: {hyp}"
