import Corollaries
import AuditR3Cor
/-! N13 leg A2: statements, axioms and the census of the path from `Sites Φ` to the two targets. -/
open Lean Elab Command Niceness Niceness.Audit

#print Corollaries.Sites
#check @Corollaries.every_large_base_of_sites
#check @Corollaries.many_nice_of_sites
#check @Corollaries.primePow_sites
#check @Core.BandSite
#check @Low.ExteriorSite
#print axioms Corollaries.every_large_base_of_sites
#print axioms Corollaries.many_nice_of_sites
#print axioms Corollaries.primePow_sites
#print axioms Corollaries.every_large_base_primePow
#print axioms Corollaries.many_nice_primePow

/-- The constants named in a declaration's type and value (constructors for an inductive). -/
def depsOf (ci : ConstantInfo) : Array Name :=
  let t := ci.type.getUsedConstants
  match ci with
  | .defnInfo d => t ++ d.value.getUsedConstants
  | .thmInfo d => t ++ d.value.getUsedConstants
  | .opaqueInfo d => t ++ d.value.getUsedConstants
  | .inductInfo d => t ++ d.ctors.toArray
  | .ctorInfo d => t.push d.induct
  | _ => t

/-- Every constant reachable from the roots through types and values. -/
def closureOf (env : Environment) (roots : List Name) : NameSet := Id.run do
  let mut seen : NameSet := {}
  let mut todo := roots
  for _ in [0:100000000] do
    match todo with
    | [] => break
    | n :: rest =>
      todo := rest
      if seen.contains n then continue
      seen := seen.insert n
      if let some ci := env.find? n then
        todo := (depsOf ci).toList ++ todo
  return seen

/-- The prime-power names: the interface lemma that opens the family, the family, its structure. -/
def primeNames : List String :=
  ["family_primePow", "primePowFamily", "primePowBase", "mem_primePowBase", "pp_mem_primePow",
   "ppFamily", "powTwoFamily", "bandSite_primePowBase", "exteriorSite_primePowBase", "primePow_sites"]

def hitsOf (s : NameSet) : List Name :=
  s.toList.filter fun n => match n with
    | .str _ x => primeNames.contains x
    | _ => false

#eval show CommandElabM Unit from do
  let env ← getEnv
  for root in [``Corollaries.every_large_base_of_sites, ``Corollaries.many_nice_of_sites,
      ``Corollaries.primePow_sites, ``Corollaries.every_large_base_primePow,
      ``Corollaries.many_nice_primePow] do
    let c := closureOf env [root]
    logInfo m!"{root}: closure {c.size} constants; prime-power names in it: {hitsOf c}"
