import Fam.TwoEll
/-! E2L audit (own): every constant of the environment whose module is a project module (module root not a library
    root), one line "name<TAB>module", for the census read from the export. -/
open Lean Elab Command

def libRootsP : List Name := [`Mathlib, `Init, `Std, `Lean, `Batteries, `Aesop, `Qq, `ProofWidgets, `Plausible,
  `ImportGraph, `LeanSearchClient, `Cli, `Lake]

run_cmd do
  let env ← getEnv
  let mods := env.header.moduleNames
  let mut out : Array String := #[]
  let mut nm := 0
  for (n, _) in env.constants.map₁.toList do
    match env.getModuleIdxFor? n with
    | some i =>
      let m := mods[i.toNat]!
      if !(libRootsP.contains m.getRoot) then
        out := out.push s!"{n}\t{m}"
    | none => pure ()
  let projMods := mods.filter (fun m => !(libRootsP.contains m.getRoot))
  IO.FS.writeFile "projnames.tsv" (String.intercalate "\n" out.toList ++ "\n")
  logInfo m!"project constants {out.size}; project modules {projMods.size}"
