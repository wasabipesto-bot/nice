import CRRecord

#eval show IO Unit from do
  let p ← Lean.findOLean `CRRecord
  let cs := p.components
  IO.println s!"CRRecord resolved from: {String.intercalate "/" (cs.drop (cs.length - 3))}"

#check Lumen.Redraw.paired
#check Lumen.ContinuousResponse.high
