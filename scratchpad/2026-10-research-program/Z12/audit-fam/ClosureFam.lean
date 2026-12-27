import Mathlib
import Fam.Families
import FiniteBound
import Joined

/-!
FAM audit (ours; the closure rule is that of `audit-n5b/ClosureN5B.lean`, roots changed; a census added). Proves
nothing. Writes, in the current directory:
  closure-types.tsv : root, constant, module, kind  (project constants in the closure of the root's TYPE: types, values
                      of definitions, constructors and recursors; not proofs)
  hashes.tsv        : every project constant with the hash of its level parameters, type and (definitions) value
  census.tsv        : root, constant, module, kind, flags, for every project constant in the FULL dependency closure
                      (proofs included) of the root whose TYPE mentions primePowBase, primePowFamily, ppFamily or
                      powTwoFamily ("fam"), or contains an equation one side of which is a power, together with
                      Nat.Prime ("pow-eq", a candidate for "b = p ^ a" that is read by hand). A census root may name
                      stop constants that are not expanded (the prime-power theorems of the plain forms).
-/

open Lean

namespace FamClosure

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

def typeRoots : List Name :=
  [`Niceness.Fam.every_large_base_comp, `Niceness.Fam.many_nice_comp,
   `Niceness.Fam.every_large_base_two_primes, `Niceness.Fam.many_nice_two_primes,
   `Niceness.Fam.sites_FWide, `Niceness.Fam.every_large_base_FWide, `Niceness.Fam.many_nice_FWide,
   `Niceness.Fam.sites_F3, `Niceness.Fam.every_large_base_F3, `Niceness.Fam.many_nice_F3,
   `Niceness.Fam.sites_F16, `Niceness.Fam.every_large_base_F16, `Niceness.Fam.many_nice_F16,
   `Niceness.Fam.sites_of_comp,
   `Niceness.Audit.Corollaries.every_large_base_of_sites, `Niceness.Audit.Corollaries.many_nice_of_sites,
   `Niceness.Audit.Corollaries.primePow_sites,
   `Niceness.Audit.Corollaries.every_large_base_primePow, `Niceness.Audit.Corollaries.many_nice_primePow,
   `Niceness.Audit.Corollaries.every_large_base_pp, `Niceness.Audit.Corollaries.many_nice_pp,
   `Niceness.Audit.Corollaries.every_large_base, `Niceness.Audit.Corollaries.many_nice,
   `Niceness.Audit.Corollaries.eventual_bounds, `Niceness.Audit.Joint.finite_bounds, `Niceness.conjecture_one]

def stopPP : List Name :=
  [`Niceness.Audit.Corollaries.every_large_base_primePow, `Niceness.Audit.Corollaries.many_nice_primePow,
   `Niceness.Fam.mem_primePow_of_two]

def censusRoots : List (Name × List Name) :=
  [(`Niceness.Audit.Corollaries.every_large_base_of_sites, []),
   (`Niceness.Audit.Corollaries.many_nice_of_sites, []),
   (`Niceness.Fam.every_large_base_comp, stopPP), (`Niceness.Fam.many_nice_comp, stopPP),
   (`Niceness.Fam.every_large_base_two_primes, stopPP), (`Niceness.Fam.many_nice_two_primes, stopPP),
   (`Niceness.Fam.every_large_base_comp, []), (`Niceness.Fam.every_large_base_FWide, []),
   (`Niceness.Fam.every_large_base_F3, []), (`Niceness.Fam.every_large_base_F16, [])]

#eval show CoreM Unit from do
  let env ← getEnv
  let mut out := ""
  for r in typeRoots do
    match env.find? r with
    | none => out := out ++ s!"{r}\t<absent>\t-\t-\n"
    | some ci =>
      let mut seen : NameSet := {}
      let mut todo : Array Name := ci.type.getUsedConstants
      while h : todo.size > 0 do
        let n := todo.back
        todo := todo.pop
        if seen.contains n then continue
        seen := seen.insert n
        if let some c := env.find? n then
          todo := todo ++ next c
      let mut cnt := 0
      for n in seen.toList do
        let m := modOf env n
        if isProject m then
          cnt := cnt + 1
          let k := match env.find? n with | some c => kindOf c | none => "?"
          out := out ++ s!"{r}\t{n}\t{m}\t{k}\n"
      IO.println s!"type root {r}: closure {seen.size} constants, {cnt} in project modules"
  IO.FS.writeFile "closure-types.tsv" out
  let mut hs := ""
  let mut np := 0
  for (n, ci) in env.constants.toList do
    let m := modOf env n
    if isProject m then
      np := np + 1
      hs := hs ++ s!"{n}\t{m}\t{kindOf ci}\t{hashOf ci}\n"
  IO.FS.writeFile "hashes.tsv" hs
  IO.println s!"project constants hashed: {np}"
  let mut cs := ""
  for (r, stops) in censusRoots do
    let mut seen : NameSet := {}
    let mut todo : Array Name := #[r]
    while h : todo.size > 0 do
      let n := todo.back
      todo := todo.pop
      if seen.contains n then continue
      seen := seen.insert n
      if stops.contains n then continue
      if let some c := env.find? n then
        todo := todo ++ nextAll c
    let mut nproj := 0
    let mut nflag := 0
    for n in seen.toList do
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
    IO.println s!"census root {r} (stops {stops.length}): full closure {seen.size} constants, {nproj} project, {nflag} flagged"
  IO.FS.writeFile "census.tsv" cs

end FamClosure
