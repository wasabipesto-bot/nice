import UTRecord
import ISRecord

#check @Lumen.Redraw.redraw
#print axioms Lumen.Redraw.redraw
#check @Lumen.Redraw.paired
#print axioms Lumen.Redraw.paired
#check @Lumen.ContinuousResponse.radius_gap
#print axioms Lumen.ContinuousResponse.radius_gap
#check @Lumen.ContinuousResponse.high
#print axioms Lumen.ContinuousResponse.high
#check @Lumen.UniformTransfer.bound
#print axioms Lumen.UniformTransfer.bound
#check @Lumen.UniformTransfer.uniform
#print axioms Lumen.UniformTransfer.uniform
#check @Lumen.IntegralSix.six
#print axioms Lumen.IntegralSix.six
#check @Lumen.IntegralSix.prepared
#print axioms Lumen.IntegralSix.prepared
#check @Lumen.IntegralSix.test
#print axioms Lumen.IntegralSix.test

#eval show IO Unit from do
  for m in [`CRRecord, `LumenContinuousResponseRecord, `ISSpace, `UTRecord] do
    let p ← Lean.findOLean m
    let cs := p.components
    IO.println s!"{m} resolved from: {String.intercalate "/" (cs.drop (cs.length - 3))}"

open Lean Elab Command in
#eval show CommandElabM Unit from do
  let env ← getEnv
  let mut names : Array Name := #[]
  for (nm, _) in env.constants.toList do
    if (nm.toString.splitOn "LumenContinuousResponseRecord").length > 1 then
      names := names.push nm
  logInfo m!"declarations whose name contains LumenContinuousResponseRecord: {names.size} {names.toList}"
  logInfo m!"modules in the environment: {env.header.moduleNames.size}; index of LumenContinuousResponseRecord: {env.getModuleIdx? `LumenContinuousResponseRecord}"
