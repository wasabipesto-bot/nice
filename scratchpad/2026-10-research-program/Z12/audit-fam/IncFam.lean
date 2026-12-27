import Mathlib
import Fam.ConstFamilies

/-!
FAM audit, stage 3 (ours): the increment 924fbbb → 984c6ba. Statements, axioms, printed definitions, the claimed
types written out as `example`s, and three read-offs from the environment (proves nothing):
  * `inc-closure-types.tsv`, `inc-hashes.tsv`: the closure of the TYPES of the five plain targets (rule of
    `ClosureFam.lean`) and the hash of every project constant;
  * the assembly check: in the VALUE of each target, every application of `Lumen.LinearGuard.cutoff` or
    `…progression`, with the head constant of its `assembly` argument; and, for each target and helper, whether its
    TYPE has a binder over predicates `ℕ → Prop` (the shape of `assembly`);
  * `inc-census.tsv`: the census of `ClosureFam.lean` for the full closure of the five plain targets and
    `sites_grow`, with the prime-power theorems as stop constants, and without.
-/

open Niceness Niceness.Fam

example : ∃ K B, ∀ (b : ℕ), B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
    (∀ t ∈ b.primeFactors, K ≤ t ^ b.factorization t) → ∃ n, Nice b n := every_large_base_const
example : ∃ K B, ∀ (b : ℕ), B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
    (∀ t ∈ b.primeFactors, K ≤ t ^ b.factorization t) →
    11 * Audit.mainTerm b ≤ 25 * ((niceList b).length : ℝ) := many_nice_const
example : ∃ M, 0 < M ∧ ∀ (b : ℕ), 0 < b → M ∣ b → ∃ n, Nice b n := nice_multiples
example : ∃ B, ∀ (b : ℕ), B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
    (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 40) → ∃ n, Nice b n := every_large_base_comp40
example : ∃ B, ∀ (b : ℕ), B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
    (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 40) →
    11 * Audit.mainTerm b ≤ 25 * ((niceList b).length : ℝ) := many_nice_comp40
example (F : ℕ → Prop) (hF : ∀ b, F b → Lumen.LinearGuard.admissible b) (hg : Lumen.LinearGuard.grows F) :
    Audit.Corollaries.Sites (FGrow F hF) := sites_grow hg
-- the 10th-root plain form follows from the 40th-root one (a check of reading, ours)
example : ∃ B, ∀ (b : ℕ), B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
    (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 10) → ∃ n, Nice b n := by
  obtain ⟨B, h⟩ := every_large_base_comp40
  refine ⟨B, fun b hb h4 h5 hc => h b hb h4 h5 fun t ht => (hc t ht).trans ?_⟩
  rcases Nat.eq_zero_or_pos (t ^ b.factorization t) with h0 | h0
  · simp [h0]
  · exact Nat.pow_le_pow_right h0 (by norm_num)

#check @every_large_base_const
#check @many_nice_const
#check @nice_multiples
#check @every_large_base_comp40
#check @many_nice_comp40
#check @sites_grow
#check @Niceness.SparseWork.bridge_field_grow
#check @Niceness.Audit.Low.exteriorSite_const
#check @eventually_nice_grow
#check @eventually_many_grow
#check @Niceness.Audit.Low.high_first_const
#check @Niceness.Audit.Low.transferRateAt_const
#check @Niceness.SparseWork.cleared_of_lumen
#check @Lumen.LinearGuard.cutoff
#check @Lumen.LinearGuard.progression
#check @Lumen.LinearGuard.multiples
#print FGrow
#print F40
#print Niceness.Audit.Low.TransferRateAt
#print Niceness.Audit.Low.lossRate
#print Lumen.LinearGuard.grows
#print Lumen.LinearGuard.large
#print Lumen.LinearGuard.admissible
#print Lumen.LinearGuard.Cleared
#print Lumen.LinearGuard.loss
#print axioms every_large_base_const
#print axioms many_nice_const
#print axioms nice_multiples
#print axioms every_large_base_comp40
#print axioms many_nice_comp40
#print axioms sites_grow
#print axioms Niceness.SparseWork.bridge_field_grow
#print axioms Niceness.Audit.Low.exteriorSite_const
#print axioms eventually_nice_grow
#print axioms eventually_many_grow
#print axioms Niceness.Audit.Low.high_first_const
#print axioms Niceness.Audit.Low.transferRateAt_const
#print axioms Niceness.SparseWork.cleared_of_lumen

open Lean

namespace IncFam

def libRoots : List String :=
  ["Init", "Std", "Lean", "Lake", "Mathlib", "Batteries", "Aesop", "Qq", "Plausible", "ProofWidgets", "ImportGraph",
   "LeanSearchClient", "Cli"]
def rootStr : Name → String
  | .str .anonymous s => s
  | .str p _ => rootStr p
  | .num p _ => rootStr p
  | .anonymous => ""
def kindOf : ConstantInfo → String
  | .defnInfo _ => "def" | .thmInfo _ => "thm" | .opaqueInfo _ => "opaque" | .axiomInfo _ => "axiom"
  | .quotInfo _ => "quot" | .inductInfo _ => "induct" | .ctorInfo _ => "ctor" | .recInfo _ => "rec"
def next (ci : ConstantInfo) : Array Name :=
  let t := ci.type.getUsedConstants
  match ci with
  | .defnInfo v => t ++ v.value.getUsedConstants
  | .opaqueInfo v => t ++ v.value.getUsedConstants
  | .inductInfo v => t ++ v.ctors.toArray ++ v.all.toArray
  | .ctorInfo v => t.push v.induct
  | .recInfo v => t ++ v.all.toArray
  | _ => t
def nextAll (ci : ConstantInfo) : Array Name :=
  match ci with
  | .thmInfo v => ci.type.getUsedConstants ++ v.value.getUsedConstants
  | _ => next ci
def modOf (env : Environment) (n : Name) : Name :=
  match env.getModuleIdxFor? n with
  | some i => env.header.moduleNames[i.toNat]!
  | none => `_current
def isProject (m : Name) : Bool := !(libRoots.contains (rootStr m)) && m != `_current
def hashOf (ci : ConstantInfo) : UInt64 :=
  let h := mixHash (hash ci.levelParams) ci.type.hash
  match ci with
  | .defnInfo v => mixHash h v.value.hash
  | .opaqueInfo v => mixHash h v.value.hash
  | .inductInfo v => mixHash h (hash v.ctors)
  | _ => h
def famConsts : List Name :=
  [`Niceness.primePowBase, `Niceness.primePowFamily, `Niceness.ppFamily, `Niceness.powTwoFamily]
def powEq (e : Expr) : Bool :=
  (e.find? fun x => x.isAppOfArity ``Eq 3 &&
    ((x.getArg! 1).isAppOf ``HPow.hPow || (x.getArg! 2).isAppOf ``HPow.hPow)).isSome &&
  (e.find? fun x => x.isConstOf ``Nat.Prime).isSome
/-- a binder over `ℕ → Prop` anywhere in the type (the shape of `assembly`). -/
def predBinder (e : Expr) : Bool :=
  (e.find? fun x => match x with
    | .forallE _ d _ _ => d == (Expr.forallE `x (.const ``Nat []) (.sort .zero) .default) ||
        (match d with | .forallE _ (.const ``Nat []) (.sort .zero) _ => true | _ => false)
    | _ => false).isSome

def plain : List Name :=
  [`Niceness.Fam.every_large_base_const, `Niceness.Fam.many_nice_const, `Niceness.Fam.nice_multiples,
   `Niceness.Fam.every_large_base_comp40, `Niceness.Fam.many_nice_comp40]
def helpers : List Name :=
  [`Niceness.Fam.sites_grow, `Niceness.SparseWork.bridge_field_grow, `Niceness.Audit.Low.exteriorSite_const,
   `Niceness.Fam.eventually_nice_grow, `Niceness.Fam.eventually_many_grow, `Niceness.Audit.Low.high_first_const,
   `Niceness.Audit.Low.transferRateAt_const, `Niceness.SparseWork.cleared_of_lumen,
   `Lumen.LinearGuard.cutoff, `Lumen.LinearGuard.progression]
def stopPP : List Name :=
  [`Niceness.Audit.Corollaries.every_large_base_primePow, `Niceness.Audit.Corollaries.many_nice_primePow,
   `Niceness.Fam.mem_primePow_of_two]

#eval show CoreM Unit from do
  let env ← getEnv
  -- 1. type closures
  let mut out := ""
  for r in plain ++ [`Niceness.Fam.sites_grow] do
    let some ci := env.find? r | continue
    let mut seen : NameSet := {}
    let mut todo : Array Name := ci.type.getUsedConstants
    while h : todo.size > 0 do
      let n := todo.back
      todo := todo.pop
      if seen.contains n then continue
      seen := seen.insert n
      if let some c := env.find? n then todo := todo ++ next c
    let mut cnt := 0
    for n in seen.toList do
      let m := modOf env n
      if isProject m then
        cnt := cnt + 1
        let k := match env.find? n with | some c => kindOf c | none => "?"
        out := out ++ s!"{r}\t{n}\t{m}\t{k}\n"
    IO.println s!"type root {r}: closure {seen.size} constants, {cnt} in project modules"
  IO.FS.writeFile "inc-closure-types.tsv" out
  let mut hs := ""
  for (n, ci) in env.constants.toList do
    let m := modOf env n
    if isProject m then hs := hs ++ s!"{n}\t{m}\t{kindOf ci}\t{hashOf ci}\n"
  IO.FS.writeFile "inc-hashes.tsv" hs
  -- 2. assembly
  for r in plain do
    let some ci := env.find? r | continue
    let some v := ci.value? | continue
    -- unfold one level of auxiliary proofs named r._proof_* is not needed: search the value and the values of
    -- the constants it uses that live in the same declaration (`r.*`)
    let mut exprs : Array Expr := #[v]
    for c in v.getUsedConstants do
      if r.isPrefixOf c then
        if let some cc := env.find? c then
          if let some vv := cc.value? then exprs := exprs.push vv
    for e in exprs do
      e.forEach' fun x => do
        if x.isAppOf ``Lumen.LinearGuard.cutoff || x.isAppOf ``Lumen.LinearGuard.progression then
          let args := x.getAppArgs
          let a := if args.size ≥ 2 then args[1]!.getAppFn else .bvar 0
          IO.println s!"{r}: applies {x.getAppFn} with assembly := {a} (args {args.size})"
        pure true
  for r in plain ++ helpers do
    let some ci := env.find? r | continue
    IO.println s!"{r}: type has a binder over ℕ → Prop: {predBinder ci.type}"
  -- 3. census
  let mut cs := ""
  for r in plain ++ [`Niceness.Fam.sites_grow] do
    for stops in [stopPP, []] do
      let mut seen : NameSet := {}
      let mut todo : Array Name := #[r]
      while h : todo.size > 0 do
        let n := todo.back
        todo := todo.pop
        if seen.contains n then continue
        seen := seen.insert n
        if stops.contains n then continue
        if let some c := env.find? n then todo := todo ++ nextAll c
      let mut nproj := 0
      let mut nflag := 0
      let mut hasCut := false
      for n in seen.toList do
        if n == ``Lumen.LinearGuard.cutoff || n == ``Lumen.LinearGuard.progression then hasCut := true
        let m := modOf env n
        if isProject m then
          nproj := nproj + 1
          if let some c := env.find? n then
            let used := c.type.getUsedConstants
            let fam := famConsts.filter (fun f => used.contains f)
            let pe := powEq c.type
            if !fam.isEmpty || pe then
              nflag := nflag + 1
              cs := cs ++ s!"{r}{if stops.isEmpty then "" else "[stop pp]"}\t{n}\t{m}\t{kindOf c}\t{fam}{if pe then " pow-eq" else ""}\n"
      IO.println s!"census {r} (stops {stops.length}): closure {seen.size}, project {nproj}, flagged {nflag}, cutoff/progression in closure {hasCut}"
  IO.FS.writeFile "inc-census.tsv" cs

end IncFam
