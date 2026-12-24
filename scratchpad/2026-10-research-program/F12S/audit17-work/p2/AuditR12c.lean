import R12K5aSetup

open Lean Elab Command Meta in
run_cmd liftTermElabM do
  let env ← getEnv
  let ci := (env.find? `F12S.R12.k5a_core).get!
  let kind := match ci with
    | .thmInfo _ => "theorem" | .defnInfo _ => "def" | .axiomInfo _ => "AXIOM" | .opaqueInfo _ => "opaque"
    | _ => "other"
  logInfo m!"K5ACORE kind {kind}"
  match ci with
  | .thmInfo t =>
    lambdaTelescope t.value fun xs body => do
      logInfo m!"K5ACORE binders {xs.size}"
      for x in xs do
        let n ← x.fvarId!.getUserName
        if [`sa, `sb, `sc, `sd, `se].contains n then
          logInfo m!"K5ACORE {n}: occurs in the proof term {body.containsFVar x.fvarId!}"
  | _ => pure ()
