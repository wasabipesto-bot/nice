/- Second FAM audit (own check file): writes the names of every constant declared in a project module of our
   fresh build (module root not Mathlib/Init/Lean/Std/Batteries/Aesop/Qq/ProofWidgets/Plausible/ImportGraph/
   LeanSearchClient/Cli/Lake), one "module<TAB>name" per line, to projnames.tsv beside this file. Reads only
   the module headers' constant lists; proves nothing. -/
import Mathlib
import Corollaries
import FiniteBound
import Joined
import Fam.ConstFamilies

open Lean Elab Command

#eval show CommandElabM Unit from do
  let env ← getEnv
  let ext : List Name := [`Mathlib, `Init, `Lean, `Std, `Batteries, `Aesop, `Qq, `ProofWidgets, `Plausible,
    `ImportGraph, `LeanSearchClient, `Cli, `Lake]
  let mut out : Array String := #[]
  let mut mods : Nat := 0
  for i in [0:env.header.moduleNames.size] do
    let m := env.header.moduleNames[i]!
    if ext.contains m.getRoot then continue
    mods := mods + 1
    for n in env.header.moduleData[i]!.constNames do
      out := out.push s!"{m}\t{n}"
  IO.FS.writeFile "projnames.tsv" ("\n".intercalate out.toList ++ "\n")
  logInfo m!"PROJECT modules {mods}, constants {out.size}"
