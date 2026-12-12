import Ladder.MainJ
open Lean Elab Command

def directSorry (env : Environment) (roots : List Name) : Array Name := Id.run do
  let mut seen : NameSet := {}
  let mut todo := roots
  let mut out : Array Name := #[]
  for _ in [0:1000000] do
    match todo with
    | [] => break
    | n :: rest =>
      todo := rest
      if seen.contains n then continue
      seen := seen.insert n
      match env.find? n with
      | none => pure ()
      | some ci =>
        let cs := ci.getUsedConstantsAsSet
        if cs.contains ``sorryAx then out := out.push n
        for c in cs.toList do
          if !seen.contains c then todo := c :: todo
  return out

elab "#sorries " id:ident : command => do
  let env ← getEnv
  let r := directSorry env [id.getId]
  logInfo m!"{id.getId}: {r.toList}"

#sorries Ladder.mainJ_r
#sorries Ladder.mainJ
#sorries Ladder.mainJ_lower
#sorries Ladder.theoremJ_A
#sorries Ladder.qmodJ_bounds
