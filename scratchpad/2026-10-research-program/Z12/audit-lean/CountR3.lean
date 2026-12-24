import Mathlib
import Audit
import Corollaries

/-!
R3 audit (ours): per-module constant counts of OUR compiled files, to compare with the counts printed by the
package's replay log (`replay.log`: "replayed <module> (<n>)", n = constants that are neither unsafe nor partial).
For every project module: constants stored in its compiled file, of them neither unsafe nor partial, of them
attributed by the loaded environment to another module (stored in more than one compiled file).
Reads the environment only; proves nothing; not part of the audited tree.
-/

open Lean

namespace R3Count

def libRoots : List String :=
  ["Init", "Std", "Lean", "Lake", "Mathlib", "Batteries", "Aesop", "Qq", "Plausible", "ProofWidgets", "ImportGraph",
   "LeanSearchClient", "Cli"]

def rootStr : Name → String
  | .str .anonymous s => s
  | .str p _ => rootStr p
  | .num p _ => rootStr p
  | .anonymous => ""

end R3Count

open R3Count in
#eval show CoreM Unit from do
  let env ← getEnv
  let mods := env.header.moduleNames
  let mut out : Array String := #[]
  let mut tot : Nat := 0
  let mut safe : Nat := 0
  let mut dup : Nat := 0
  for i in [0:mods.size] do
    let m := mods[i]!
    if libRoots.contains (rootStr m) then continue
    let cs := (env.header.moduleData[i]!).constants
    let s := (cs.filter (fun c => !c.isUnsafe && !c.isPartial)).size
    let d := (cs.filter (fun c =>
      match env.getModuleIdxFor? c.name with
      | some j => j.toNat != i
      | none => true)).size
    out := out.push (toString m ++ "\t" ++ toString cs.size ++ "\t" ++ toString s ++ "\t" ++ toString d)
    tot := tot + cs.size
    safe := safe + s
    dup := dup + d
  IO.FS.writeFile "/home/claude/research/nice1-audit-cmp/module-counts.tsv"
    ("# module\tconstants stored\tneither unsafe nor partial\tattributed to another module\n" ++
      "\n".intercalate out.toList ++ "\n")
  logInfo m!"project modules: {out.size}; constants stored: {tot}; neither unsafe nor partial: {safe}; attributed to another module: {dup}"
