import Fam.TwoEll
/-! E2L audit (own check file, written before the builder's check file or outputs were opened).
    Statements, axioms, printed definitions, membership in F2 (no native_decide), the regression,
    and the use of the two hypotheses in the proof terms. -/
open Lean Meta Elab Command

set_option pp.proofs false
set_option pp.universes false
set_option linter.unusedVariables false

namespace E2LAudit
open Niceness Niceness.Audit

-- B.1 the two targets and the helpers: statements
#check @Niceness.Audit.Corollaries.every_large_base_F2
#check @Niceness.Audit.Corollaries.many_nice_F2
#check @Niceness.Audit.Corollaries.every_large_base_of_sitesC
#check @Niceness.Audit.Corollaries.many_nice_of_sitesC
#check @Niceness.Audit.Corollaries.sitesC_of_sites
#check @Niceness.Audit.Corollaries.sitesC_F2
#check @Niceness.Audit.Corollaries.eventual_bounds_of_sitesC
#check @Niceness.Audit.Low.exteriorSite_h1
#check @Niceness.Audit.Low.independent_bound_h1
#check @Niceness.Audit.Low.exterior_h1
#check @Niceness.Audit.Low.exterior_bound_h1
#check @Niceness.Audit.Low.inventory_start_upto
#check @Niceness.Audit.Low.lowTransferBound_of_rate
#check @Niceness.Audit.Circle.common_of_character_budget
#check @Niceness.Audit.Circle.discrepancy_of_original_budget
#check @Niceness.Audit.Circle.commonAt_of_sparse
#check @Niceness.Audit.Contour.near_bound_budget
#check @Niceness.Audit.Contour.sparseWeight_le
#check @Niceness.Audit.Contour.common_of_split_budget

-- B.2 axioms
#print axioms Niceness.Audit.Corollaries.every_large_base_F2
#print axioms Niceness.Audit.Corollaries.many_nice_F2
#print axioms Niceness.Audit.Corollaries.every_large_base_of_sitesC
#print axioms Niceness.Audit.Corollaries.many_nice_of_sitesC
#print axioms Niceness.Audit.Corollaries.sitesC_of_sites
#print axioms Niceness.Audit.Corollaries.sitesC_F2
#print axioms Niceness.Audit.Corollaries.eventual_bounds_of_sitesC
#print axioms Niceness.Audit.Low.exteriorSite_h1
#print axioms Niceness.Audit.Low.independent_bound_h1
#print axioms Niceness.Audit.Low.exterior_h1
#print axioms Niceness.Audit.Low.exterior_bound_h1
#print axioms Niceness.Audit.Low.inventory_start_upto
#print axioms Niceness.Audit.Low.lowTransferBound_of_rate
#print axioms Niceness.Audit.Circle.common_of_character_budget
#print axioms Niceness.Audit.Circle.discrepancy_of_original_budget
#print axioms Niceness.Audit.Circle.commonAt_of_sparse
#print axioms Niceness.Audit.Contour.near_bound_budget
#print axioms Niceness.Audit.Contour.sparseWeight_le
#print axioms Niceness.Audit.Contour.common_of_split_budget

#check @Niceness.Audit.Circle.CommonEstimateAt
#check @Niceness.Audit.Contour.CommonComparison
#check @Niceness.Audit.Contour.sparseWeight
#print axioms Niceness.Audit.Circle.CommonEstimateAt
#print axioms Niceness.Audit.Contour.CommonComparison
#print axioms Niceness.Audit.Contour.sparseWeight
#print axioms Niceness.Audit.Corollaries.CommonField
#print axioms Niceness.Audit.Low.LowTransferBound
#print axioms Niceness.Audit.Corollaries.F2

-- B.3 the hypotheses, the family, the restated structure, and what they unfold to
#print Niceness.Audit.Corollaries.CommonField
#print Niceness.Audit.Circle.CommonEstimateAt
#print Niceness.Audit.Contour.CommonComparison
#print Niceness.Audit.Contour.Bounded
#print Niceness.Audit.Contour.wordProduct
#print Niceness.Audit.Contour.Discrepancy
#print Niceness.Audit.Circle.Phased
#print Niceness.Audit.Circle.functional
#print Niceness.Audit.Circle.Test
#print Niceness.Audit.Joint.Params
#print Niceness.SparseWork.rate
#print Niceness.Audit.Low.LowTransferBound
#print Niceness.Audit.Low.HighLaw
#print Niceness.Audit.Low.high
#print Niceness.Audit.Low.mixed
#print Niceness.Audit.Low.normalized
#print Niceness.Audit.Joint.inventory
#print Niceness.Audit.Joint.Target
#print Niceness.Audit.Corollaries.F2
#print Niceness.BaseFamily
#print Niceness.Audit.Corollaries.SitesC
#print Niceness.Audit.Corollaries.Sites
#print Niceness.Audit.Low.ExteriorSite
#print Niceness.Audit.Core.BandSite
#print Niceness.Audit.Many.Top
#print Niceness.Audit.Contour.sparseWeight
#print Niceness.Audit.Contour.CommonMask
#print Niceness.Audit.Contour.ManySmall
#print Niceness.Audit.Circle.CommonEstimate
#print Niceness.Audit.Circle.SparseEstimate
#print Niceness.Nice
#print Niceness.Pandigital
#print Niceness.word
#print Niceness.niceList
#print Niceness.Audit.mainTerm

-- B.4 the family: F2 is exactly {2l : l an odd prime, l % 5 ≠ 3, 8 ≤ 2l} (my own phrasing: Odd l)
theorem F2_iff (b : ℕ) :
    b ∈ Corollaries.F2 ↔ ∃ l, Nat.Prime l ∧ Odd l ∧ l % 5 ≠ 3 ∧ b = 2 * l ∧ 8 ≤ b := by
  constructor
  · rintro ⟨l, hl, h2, h5, hb, h8⟩
    exact ⟨l, hl, hl.odd_of_ne_two h2, h5, hb, h8⟩
  · rintro ⟨l, hl, ho, h5, hb, h8⟩
    refine ⟨l, hl, ?_, h5, hb, h8⟩
    rintro rfl
    exact (Nat.not_even_iff_odd.mpr ho) even_two

-- members
example : 10 ∈ Corollaries.F2 := ⟨5, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
example : 14 ∈ Corollaries.F2 := ⟨7, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
example : 22 ∈ Corollaries.F2 := ⟨11, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
example : 38 ∈ Corollaries.F2 := ⟨19, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
example : 202 ∈ Corollaries.F2 := ⟨101, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
example : 2018 ∈ Corollaries.F2 := ⟨1009, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
-- non-members: l ≡ 3 mod 5
example : 46 ∉ Corollaries.F2 := by
  rintro ⟨l, hl, h2, h5, hb, h8⟩; omega
example : 26 ∉ Corollaries.F2 := by
  rintro ⟨l, hl, h2, h5, hb, h8⟩; omega
example : 6 ∉ Corollaries.F2 := by
  rintro ⟨l, hl, h2, h5, hb, h8⟩; omega
-- l = 2 (b = 4; also below 8)
example : 4 ∉ Corollaries.F2 := by
  rintro ⟨l, hl, h2, h5, hb, h8⟩; omega
-- b odd
example : 15 ∉ Corollaries.F2 := by
  rintro ⟨l, hl, h2, h5, hb, h8⟩; omega
example : 2023 ∉ Corollaries.F2 := by
  rintro ⟨l, hl, h2, h5, hb, h8⟩; omega
-- b = 2 · composite
example : 18 ∉ Corollaries.F2 := by
  rintro ⟨l, hl, h2, h5, hb, h8⟩
  obtain rfl : l = 9 := by omega
  norm_num at hl
example : 50 ∉ Corollaries.F2 := by
  rintro ⟨l, hl, h2, h5, hb, h8⟩
  obtain rfl : l = 25 := by omega
  norm_num at hl
example : 98 ∉ Corollaries.F2 := by
  rintro ⟨l, hl, h2, h5, hb, h8⟩
  obtain rfl : l = 49 := by omega
  norm_num at hl
-- b = 4 * prime (even, not 2 · odd prime)
example : 44 ∉ Corollaries.F2 := by
  rintro ⟨l, hl, h2, h5, hb, h8⟩
  obtain rfl : l = 22 := by omega
  norm_num at hl

-- B.5 the targets typed out by hand (the statements I expect), checked by the elaborator
example (hC : Corollaries.CommonField Corollaries.F2) (hL : Low.LowTransferBound Corollaries.F2) :
    ∃ B : ℕ, ∀ b : ℕ, (∃ l, Nat.Prime l ∧ Odd l ∧ l % 5 ≠ 3 ∧ b = 2 * l ∧ 8 ≤ b) → B ≤ b →
      ∃ n, (Nat.digits b (n ^ 2) ++ Nat.digits b (n ^ 3)).Perm (List.range b) := by
  obtain ⟨B, hB⟩ := Corollaries.every_large_base_F2 hC hL
  exact ⟨B, fun b hb h => hB b ((F2_iff b).mpr hb) h⟩
example (hC : Corollaries.CommonField Corollaries.F2) (hL : Low.LowTransferBound Corollaries.F2) :
    ∃ B : ℕ, ∀ b ∈ Corollaries.F2, B ≤ b → 11 * mainTerm b ≤ 25 * ((niceList b).length : ℝ) :=
  Corollaries.many_nice_F2 hC hL

-- F.1 the regression: old sites give the restated ones, and the prime-power target through the new chain
example : ∃ B, ∀ b ∈ primePowBase, B ≤ b → ∃ n, Nice b n :=
  Corollaries.every_large_base_of_sitesC (Corollaries.sitesC_of_sites Corollaries.primePow_sites)
example : ∃ B, ∀ b ∈ primePowBase, B ≤ b → 11 * mainTerm b ≤ 25 * ((niceList b).length : ℝ) :=
  Corollaries.many_nice_of_sitesC (Corollaries.sitesC_of_sites Corollaries.primePow_sites)
#check @Niceness.Audit.Corollaries.primePow_sites
#print Niceness.primePowBase
-- F.2 the second hypothesis from the compiled transfer rate: what it needs
#check @Niceness.Audit.Low.lowTransferBound_of_rate
#print Niceness.Audit.Low.TransferRate

-- F.3 the hypotheses are USED: loose bound variables of the proof terms after the outer binders
def valOf : ConstantInfo → Option Expr
  | .thmInfo t => some t.value
  | .defnInfo d => some d.value
  | _ => none

def usesArgs (n : Name) (k : Nat) : CommandElabM Unit := do
  let env ← getEnv
  let some ci := env.find? n | logInfo m!"{n}: not found"
  let some v := valOf ci | logInfo m!"{n}: no value"
  let rec strip : Expr → Nat → Expr
    | .lam _ _ b _, (j+1) => strip b j
    | e, _ => e
  let body := strip v k
  let used := (List.range k).map fun i => body.hasLooseBVar (k - 1 - i)
  logInfo m!"{n}: outer binders {k}, used (in order) {used}; body head {body.getAppFn}"

run_cmd usesArgs ``Niceness.Audit.Corollaries.every_large_base_F2 2
run_cmd usesArgs ``Niceness.Audit.Corollaries.many_nice_F2 2
run_cmd usesArgs ``Niceness.Audit.Corollaries.sitesC_F2 2

-- which projections of SitesC the restated chain reads, and which constants the new proofs mention
def mentions (n : Name) (targets : List Name) : CommandElabM Unit := do
  let env ← getEnv
  let some ci := env.find? n | logInfo m!"{n}: not found"
  let some v := valOf ci | logInfo m!"{n}: no value"
  let cs := v.getUsedConstants
  let hits := targets.map fun t => (t, cs.contains t)
  let mut projHits : List String := []
  -- structure projections may appear as Expr.proj nodes
  let rec walk : Expr → List String → List String
    | .proj s i e, acc => walk e ((s.toString ++ "." ++ toString i) :: acc)
    | .app f a, acc => walk a (walk f acc)
    | .lam _ t b _, acc => walk b (walk t acc)
    | .forallE _ t b _, acc => walk b (walk t acc)
    | .letE _ t x b _, acc => walk b (walk x (walk t acc))
    | .mdata _ e, acc => walk e acc
    | _, acc => acc
  projHits := (walk v []).eraseDups
  logInfo m!"{n}: constants {hits}; proj nodes {projHits}"

run_cmd mentions ``Niceness.Audit.Corollaries.eventual_bounds_of_sitesC [``Niceness.Audit.Corollaries.SitesC.common, ``Niceness.Audit.Corollaries.SitesC.exterior,
   ``Niceness.Audit.Corollaries.SitesC.band, ``Niceness.Audit.Corollaries.SitesC.upper,
   ``Niceness.Audit.Circle.discrepancy_of_original_budget, ``Niceness.Audit.Circle.discrepancy_of_original]
run_cmd mentions ``Niceness.Audit.Corollaries.sitesC_F2 [``Niceness.Audit.Low.exteriorSite_h1, ``Niceness.Audit.Low.inventory_start_upto,
   ``Niceness.Audit.Core.bandSite_any, ``Niceness.Audit.UpperLayout.upperSite_any]
run_cmd usesArgs ``Niceness.Audit.Low.exteriorSite_h1 3
run_cmd mentions ``Niceness.Audit.Low.exterior_bound_h1 [``Niceness.Audit.Low.exterior_h1, ``Niceness.Audit.Low.high_law, ``Niceness.Audit.Low.high_first_of]
run_cmd mentions ``Niceness.Audit.Low.independent_bound_h1 [``Niceness.Audit.Low.high_first_of, ``Niceness.Audit.Low.TransferRate, ``Niceness.Audit.Low.low_first]

-- B.6 closure of the TYPES of the targets over project constants (libraries not entered):
-- constants of the statement, transitively through the types of constants met, the values of DEFINITIONS met
-- (theorem proofs not entered), the constructors of inductives met.
def libRoots : List Name := [`Mathlib, `Init, `Std, `Lean, `Batteries, `Aesop, `Qq, `ProofWidgets, `Plausible,
  `ImportGraph, `LeanSearchClient, `Cli, `Lake]

def modOf (env : Environment) (n : Name) : Name :=
  match env.getModuleIdxFor? n with
  | some i => env.header.moduleNames[i.toNat]!
  | none => `here

def isProj (env : Environment) (n : Name) : Bool :=
  let m := modOf env n
  !(libRoots.contains m.getRoot)

partial def typeClosure (env : Environment) (seeds : List Name) : NameSet := Id.run do
  let mut seen : NameSet := {}
  let mut todo := seeds
  while !todo.isEmpty do
    match todo with
    | [] => break
    | n :: rest =>
      todo := rest
      if seen.contains n then continue
      if !(isProj env n) then continue
      seen := seen.insert n
      let some ci := env.find? n | continue
      let mut es : List Expr := [ci.type]
      match ci with
      | .defnInfo d => es := d.value :: es
      | .inductInfo i =>
        for c in i.ctors do
          if let some cc := env.find? c then es := cc.type :: es
      | .ctorInfo c => todo := c.induct :: todo
      | _ => pure ()
      for e in es do
        todo := e.getUsedConstants.toList ++ todo
  return seen

def showClosure (tag : String) (seeds : List Name) (subtract : List Name) : CommandElabM Unit := do
  let env ← getEnv
  let c := typeClosure env seeds
  let base := typeClosure env subtract
  let all := c.toList.map (fun n => s!"{n} [{modOf env n}]")
  let extra := c.toList.filter (fun n => !base.contains n)
  logInfo m!"{tag}: {c.size} project constants in the type closure:\n{String.intercalate "\n" (all.toArray.qsort (· < ·)).toList}\nOUTSIDE the closure of {subtract}: {extra.length} {extra}"

run_cmd showClosure "every_large_base_F2" [``Niceness.Audit.Corollaries.every_large_base_F2] [``Niceness.Nice, ``Niceness.Audit.Corollaries.F2, ``Niceness.Audit.Corollaries.CommonField,
   ``Niceness.Audit.Low.LowTransferBound, ``Niceness.BaseFamily]
run_cmd showClosure "many_nice_F2" [``Niceness.Audit.Corollaries.many_nice_F2] [``Niceness.niceList, ``Niceness.Audit.mainTerm, ``Niceness.Audit.Corollaries.F2,
   ``Niceness.Audit.Corollaries.CommonField, ``Niceness.Audit.Low.LowTransferBound, ``Niceness.BaseFamily]
run_cmd showClosure "CommonField" [``Niceness.Audit.Corollaries.CommonField] []
run_cmd showClosure "LowTransferBound" [``Niceness.Audit.Low.LowTransferBound] []
run_cmd showClosure "F2" [``Niceness.Audit.Corollaries.F2] []
run_cmd showClosure "Nice niceList mainTerm" [``Niceness.Nice, ``Niceness.niceList, ``Niceness.Audit.mainTerm] []

end E2LAudit
