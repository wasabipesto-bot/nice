import Conj6
open Lean Elab Command in
#eval show CommandElabM Unit from do
  let env ← getEnv
  let mut hits : Array Name := #[]
  for (n, _) in env.constants.toList do
    let comps := n.components
    if comps.length > 1 && comps.tail.any (· == `Niceness) then hits := hits.push n
  logInfo m!"constants with a non-root `Niceness` component: {hits.size} {hits.toList.take 20}"
