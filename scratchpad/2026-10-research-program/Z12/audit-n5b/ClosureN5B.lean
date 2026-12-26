import Mathlib
import Corollaries
import FiniteBound
import Joined

/-!
N5 audit 2 (ours, copied from audit-n5/ClosureN5.lean, roots extended): the closure of the TYPES of the given roots, read off the environment; proves nothing.
Closure rule: start from the constants of a root's type; for every constant reached add the constants of its type,
and for a definition (or opaque) also those of its value; for an inductive its constructors, for a constructor or
recursor its inductive. Theorem values (proofs) are not entered. Output (argument-free, fixed path, ours):
  closure-types.tsv : root, constant, module, kind   (project constants only, i.e. module not Mathlib/core)
  hashes.tsv        : constant, module, kind, hash   for EVERY constant of a project module (type hash, plus value
                      hash for definitions/opaques; level-parameter names included)
The same file is compiled against the audited build and the fresh build, and the hashes compared by a script.
-/

open Lean

namespace N5Closure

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

def roots : List Name :=
  [`Niceness.Audit.Corollaries.every_large_base_primePow, `Niceness.Audit.Corollaries.many_nice_primePow,
   `Niceness.Audit.Corollaries.every_large_base_pp, `Niceness.Audit.Corollaries.many_nice_pp,
   `Niceness.Audit.Corollaries.every_large_base, `Niceness.Audit.Corollaries.many_nice,
   `Niceness.Audit.Corollaries.eventual_bounds, `Niceness.Audit.Joint.finite_bounds, `Niceness.conjecture_one]

#eval show CoreM Unit from do
  let env ← getEnv
  let mut out := ""
  for r in roots do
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
      IO.println s!"root {r}: closure of type {seen.size} constants, {cnt} in project modules"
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

end N5Closure
