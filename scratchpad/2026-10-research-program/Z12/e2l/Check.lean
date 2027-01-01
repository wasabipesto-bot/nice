import Fam.TwoEll
/-! E2L-LEAN check file (ours): axioms, statements, the regression, the closure census. -/
open Lean Elab Command Niceness Niceness.Audit

#print axioms Corollaries.every_large_base_F2
#print axioms Corollaries.many_nice_F2
#print axioms Corollaries.every_large_base_of_sitesC
#print axioms Corollaries.sitesC_of_sites
#print axioms Low.exteriorSite_h1
#print axioms Circle.common_of_character_budget
#print axioms Low.lowTransferBound_of_rate
#print axioms Circle.discrepancy_of_original_budget
#print axioms Corollaries.many_nice_of_sitesC

#print Corollaries.CommonField
#print Low.LowTransferBound
#print Contour.CommonComparison
#print Circle.CommonEstimateAt
#print Corollaries.F2
#print Corollaries.SitesC

#check @Corollaries.every_large_base_F2
#check @Corollaries.many_nice_F2
#check @Low.lowTransferBound_of_rate
#check @Corollaries.sitesC_of_sites
#check @Circle.common_of_character_budget
#check @Contour.near_bound_budget
#check @Contour.sparseWeight_le
#check @Low.exteriorSite_h1

/-- Check 1: the prime-power target re-derived through `SitesC`. -/
example : ∃ B, ∀ b ∈ primePowBase, B ≤ b → ∃ n, Nice b n :=
  Corollaries.every_large_base_of_sitesC (Corollaries.sitesC_of_sites Corollaries.primePow_sites)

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

/-- Names that must not occur: the prime-power family and its interface, the bridge field and
`Sites` itself, the transfer-rate predicate and its prime-power supplies. -/
def flagged : List Name :=
  [`Niceness.Audit.Joint.family_primePow, `Niceness.primePowBase, `Niceness.primePowFamily,
   `Niceness.ppFamily, `Niceness.Audit.Corollaries.Sites, `Niceness.Audit.Corollaries.Sites.bridge,
   `Niceness.Audit.Corollaries.primePow_sites, `Niceness.Audit.Low.TransferRate,
   `Niceness.Audit.Low.transferRate_pp, `Niceness.Audit.Low.transferRate_comp,
   `Niceness.SparseWork.BridgeInput, `Niceness.Audit.Corollaries.sitesC_of_sites]

def primeNames : List String :=
  ["family_primePow", "primePowFamily", "primePowBase", "mem_primePowBase", "pp_mem_primePow",
   "ppFamily", "powTwoFamily", "bandSite_primePowBase", "exteriorSite_primePowBase", "primePow_sites",
   "TransferRate", "bridge", "BridgeInput"]

def hitsOf (s : NameSet) : List Name :=
  s.toList.filter fun n => match n with
    | .str _ x => primeNames.contains x
    | _ => false

#eval show CommandElabM Unit from do
  let env ← getEnv
  for n in flagged do
    logInfo m!"{n} exists in the environment: {env.contains n}"
  for root in [``Corollaries.every_large_base_F2, ``Corollaries.many_nice_F2,
      ``Corollaries.every_large_base_primePow] do
    let c := closureOf env [root]
    logInfo m!"{root}: closure {c.size} constants; flagged in it: {flagged.filter c.contains}; by last component: {hitsOf c}"
