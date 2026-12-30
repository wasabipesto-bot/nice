/- Second FAM audit (own check file): closures read from the environment of our fresh build of 984c6ba.
   1. TYPE closure of each plain target: the project constants its statement mentions, transitively through the
      types of the constants met and the values of the definitions met (proofs of theorems not entered).
   2. FULL dependency closure (types and values, theorems included) of the two general targets, of `sites_grow`
      and of each plain target; the census: project constants whose TYPE mentions a prime-power family
      (`primePowFamily`, `primePowBase`, `ppFamily`, `powTwoFamily`) or contains `Nat.Prime` together with an
      equation one side of which is a power (a candidate for "b = p ^ a", read by hand).
   3. Where the prime-power theorems enter a plain target (stop constants; who calls them).
   4. The assembly: every application of `Lumen.LinearGuard.cutoff` / `progression` in the closures, with the
      head of the term passed as `assembly`; and which target/helper TYPES bind a predicate `ℕ → Prop`.
   Prints names, counts and module names only. -/
import Mathlib
import Corollaries
import FiniteBound
import Joined
import Fam.ConstFamilies

open Lean Meta Elab Command

namespace A2C

def extRoots : List Name :=
  [`Mathlib, `Init, `Lean, `Std, `Batteries, `Aesop, `Qq, `ProofWidgets, `Plausible, `ImportGraph,
   `LeanSearchClient, `Cli, `Lake]

def modOf (env : Environment) (n : Name) : Name :=
  match env.getModuleIdxFor? n with
  | some i => env.header.moduleNames[i.toNat]!
  | none => `here

def isProject (env : Environment) (n : Name) : Bool :=
  !(extRoots.contains (modOf env n).getRoot) && modOf env n != `here

def refs (ci : ConstantInfo) (withProofs : Bool) : Array Name :=
  let vals : Array Name := match ci with
    | .defnInfo d => d.value.getUsedConstants
    | .thmInfo t => if withProofs then t.value.getUsedConstants else #[]
    | .opaqueInfo o => o.value.getUsedConstants
    | .inductInfo i => i.ctors.toArray
    | .ctorInfo c => #[c.induct]
    | .recInfo r => r.all.toArray
    | _ => #[]
  ci.type.getUsedConstants ++ vals

/-- the reference graph, built once from the roots (types and values, theorems included) -/
def graph (env : Environment) (roots : List Name) : Std.HashMap Name (Array Name) × Std.HashMap Name (Array Name) := Id.run do
  let mut full : Std.HashMap Name (Array Name) := {}
  let mut tyonly : Std.HashMap Name (Array Name) := {}
  let mut todo : Array Name := roots.toArray
  while h : todo.size > 0 do
    let n := todo.back
    todo := todo.pop
    if full.contains n then continue
    match env.find? n with
    | some ci =>
      let r := refs ci true
      full := full.insert n r
      tyonly := tyonly.insert n (refs ci false)
      for c in r do
        unless full.contains c do todo := todo.push c
    | none => full := full.insert n #[]
  return (full, tyonly)

/-- closure from `roots` over a graph; `projOnly`: expand only project constants; `stops`: recorded, not expanded -/
def closureG (env : Environment) (g : Std.HashMap Name (Array Name)) (roots : List Name) (projOnly : Bool)
    (stops : List Name) : NameSet := Id.run do
  let mut seen : NameSet := {}
  let mut todo : Array Name := roots.toArray
  while h : todo.size > 0 do
    let n := todo.back
    todo := todo.pop
    if seen.contains n then continue
    seen := seen.insert n
    if stops.contains n then continue
    if projOnly && !isProject env n then continue
    for c in g.getD n #[] do
      unless seen.contains c do todo := todo.push c
  return seen

def ppNames : List Name :=
  [`Niceness.primePowFamily, `Niceness.primePowBase, `Niceness.ppFamily, `Niceness.powTwoFamily]

def flag (env : Environment) (n : Name) : Option String := do
  let ci ← env.find? n
  let ty := ci.type
  let used := ty.getUsedConstants
  if used.any (ppNames.contains ·) then
    return "mentions a prime-power family"
  if used.contains ``Nat.Prime &&
      (ty.find? (fun e => e.isAppOfArity ``Eq 3 &&
        ((e.getArg! 1).isAppOf ``HPow.hPow || (e.getArg! 2).isAppOf ``HPow.hPow))).isSome then
    return "Nat.Prime with an equation to a power (read by hand)"
  none

def sorted (s : List Name) : Array Name := s.toArray.qsort (fun a b => a.toString < b.toString)

def plain : List Name :=
  [``Niceness.Fam.every_large_base_comp, ``Niceness.Fam.many_nice_comp,
   ``Niceness.Fam.every_large_base_two_primes, ``Niceness.Fam.many_nice_two_primes,
   ``Niceness.Fam.every_large_base_const, ``Niceness.Fam.many_nice_const, ``Niceness.Fam.nice_multiples,
   ``Niceness.Fam.every_large_base_comp40, ``Niceness.Fam.many_nice_comp40]

def familyTargets : List Name :=
  [``Niceness.Fam.sites_FWide, ``Niceness.Fam.every_large_base_FWide, ``Niceness.Fam.many_nice_FWide,
   ``Niceness.Fam.sites_F3, ``Niceness.Fam.every_large_base_F3, ``Niceness.Fam.many_nice_F3,
   ``Niceness.Fam.sites_F16, ``Niceness.Fam.every_large_base_F16, ``Niceness.Fam.many_nice_F16,
   ``Niceness.Fam.sites_of_comp, ``Niceness.Fam.sites_grow]

def general : List Name :=
  [``Niceness.Audit.Corollaries.every_large_base_of_sites, ``Niceness.Audit.Corollaries.many_nice_of_sites]

def ppStops : List Name :=
  [``Niceness.Audit.Corollaries.every_large_base_primePow, ``Niceness.Audit.Corollaries.many_nice_primePow,
   ``Niceness.Fam.mem_primePow_of_two]

def helpers : List Name :=
  [``Niceness.SparseWork.bridge_field_grow, ``Niceness.Audit.Low.exteriorSite_const,
   ``Niceness.Fam.eventually_nice_grow, ``Niceness.Fam.eventually_many_grow,
   ``Niceness.Audit.Low.high_first_const, ``Niceness.Audit.Low.transferRateAt_const,
   ``Niceness.SparseWork.cleared_of_lumen, ``Lumen.LinearGuard.cutoff, ``Lumen.LinearGuard.progression]

/-- does the type bind (anywhere) a variable of type `ℕ → Prop`? -/
def predBinders (ty : Expr) : Nat :=
  let isPred (d : Expr) : Bool := match d with
    | .forallE _ (.const ``Nat []) (.sort .zero) _ => true
    | _ => false
  (ty.foldlM (m := Id) (init := 0) fun acc e => match e with
    | .forallE _ d _ _ => if isPred d then acc + 1 else acc
    | .lam _ d _ _ => if isPred d then acc + 1 else acc
    | _ => acc)

partial def appsOf (f : Name) (arity : Nat) (e : Expr) (acc : Array Expr) : Array Expr :=
  let acc := if e.isAppOfArity f arity then acc.push e else acc
  match e with
  | .app a b => appsOf f arity b (appsOf f arity a acc)
  | .lam _ t b _ | .forallE _ t b _ => appsOf f arity b (appsOf f arity t acc)
  | .letE _ t v b _ => appsOf f arity b (appsOf f arity v (appsOf f arity t acc))
  | .mdata _ b | .proj _ _ b => appsOf f arity b acc
  | _ => acc

def headDesc (e : Expr) : String :=
  match e.getAppFn.constName? with
  | some c => s!"constant {c} applied to {e.getAppNumArgs} args"
  | none =>
    let cs := (e.getUsedConstants.filter fun c => !(c.toString.startsWith "_")).toList.take 40
    s!"a term ({e.ctorName}) using {cs}"

def valueOf (ci : ConstantInfo) : Option Expr :=
  match ci with
  | .defnInfo d => some d.value
  | .thmInfo t => some t.value
  | .opaqueInfo o => some o.value
  | _ => none

end A2C

open A2C in
#eval show CommandElabM Unit from do
  let env ← getEnv
  let allRoots := plain ++ familyTargets ++ general ++ [``Niceness.Audit.Corollaries.primePow_sites]
  let (gFull, gTy) := graph env allRoots
  logInfo m!"GRAPH {gFull.size} constants reached from all roots"
  -- 1. type closures of the plain targets
  for t in plain do
    let s := closureG env gTy [t] true []
    let proj := sorted (s.toArray.filter (fun n => isProject env n)).toList
    logInfo m!"TYPECLOSURE {t}: {proj.size} project constants: {proj.toList}"
  -- 2. full closures and the census
  for (label, roots, stops) in
      [("general every_large_base_of_sites", [``Niceness.Audit.Corollaries.every_large_base_of_sites], []),
       ("general many_nice_of_sites", [``Niceness.Audit.Corollaries.many_nice_of_sites], []),
       ("sites_grow", [``Niceness.Fam.sites_grow], [])] ++
      (familyTargets.map fun t => (s!"family {t}", [t], ppStops)) ++
      (plain.map fun t => (s!"plain {t} (prime-power theorems as stops)", [t], ppStops)) ++
      (plain.map fun t => (s!"plain {t} (no stops)", [t], [])) do
    let s := closureG env gFull roots false stops
    let all := s.toArray
    let proj := (all.filter (fun n => isProject env n)).qsort (fun a b => a.toString < b.toString)
    let fl := proj.filterMap (fun n => (flag env n).map fun r => s!"{n} [{modOf env n}] {r}")
    logInfo m!"CENSUS {label}: closure {all.size} constants, {proj.size} project, {fl.size} flagged: {fl.toList}"
    -- who calls a stop constant directly
    unless stops.isEmpty do
      let callers := proj.filter fun n => match env.find? n with
        | some ci => (refs ci true).any (stops.contains ·) && !stops.contains n
        | none => false
      let reached := stops.filter (s.contains ·)
      logInfo m!"ENTRY {label}: stops reached {reached}; direct callers {callers.toList}"
  -- 4. the assembly
  let assemblyRoots := [``Niceness.Fam.every_large_base_const, ``Niceness.Fam.many_nice_const,
    ``Niceness.Fam.nice_multiples, ``Niceness.Fam.every_large_base_comp40, ``Niceness.Fam.many_nice_comp40,
    ``Niceness.Fam.sites_grow]
  for t in assemblyRoots do
    let s := closureG env gFull [t] false []
    let proj := s.toArray.filter (fun n => isProject env n)
    for n in proj do
      if let some ci := env.find? n then
        if let some v := valueOf ci then
          for (f, ar) in [(``Lumen.LinearGuard.cutoff, 2), (``Lumen.LinearGuard.progression, 2)] do
            for a in appsOf f ar v #[] do
              logInfo m!"ASSEMBLY root {t}: in {n}: {f} with P = {headDesc (a.getArg! 0)}; assembly = {headDesc (a.getArg! 1)}"
    logInfo m!"ASSEMBLY root {t}: cutoff in closure {s.contains ``Lumen.LinearGuard.cutoff}, progression in closure {s.contains ``Lumen.LinearGuard.progression}"
  for t in plain ++ familyTargets ++ general ++ [``Niceness.Audit.Corollaries.primePow_sites] ++ helpers do
    if let some ci := env.find? t then
      logInfo m!"PREDBINDERS {t}: {predBinders ci.type}"
