import GRRecord

#eval show IO Unit from do
  for m in [`Product, `Pick, `LiftsGrid, `Selected, `Join, `Mass, `Pinned, `UTRecord, `CRRecord] do
    let p ← Lean.findOLean m
    let cs := p.components
    IO.println s!"{m} resolved from: {String.intercalate "/" (cs.drop (cs.length - 3))}"

#print Lumen.GridRows.stride
#print Lumen.GridRows.density
#print Lumen.GridRows.wide
#print Lumen.GridRows.good
#print Lumen.GridRows.lowerCount
#print Lumen.GridRows.liftRow
#print Lumen.GridRows.headBlock

#check @Lumen.GridRows.stride_pos
#print axioms Lumen.GridRows.stride_pos
#check @Lumen.GridRows.opposite
#print axioms Lumen.GridRows.opposite
#check @Lumen.GridRows.origin
#print axioms Lumen.GridRows.origin
#check @Lumen.GridRows.mem_wide
#print axioms Lumen.GridRows.mem_wide
#check @Lumen.GridRows.nonneg
#print axioms Lumen.GridRows.nonneg
#check @Lumen.GridRows.lift_inj
#print axioms Lumen.GridRows.lift_inj
#check @Lumen.GridRows.lift_eq
#print axioms Lumen.GridRows.lift_eq
#check @Lumen.GridRows.bounds
#print axioms Lumen.GridRows.bounds
#check @Lumen.GridRows.length_power
#print axioms Lumen.GridRows.length_power
#check @Lumen.GridRows.head_size
#print axioms Lumen.GridRows.head_size
#check @Lumen.GridRows.scale_power
#print axioms Lumen.GridRows.scale_power
#check @Lumen.GridRows.leading
#print axioms Lumen.GridRows.leading
#check @Lumen.GridRows.word_size
#print axioms Lumen.GridRows.word_size
#check @Lumen.GridRows.word_mem
#print axioms Lumen.GridRows.word_mem
#check @Lumen.GridRows.clean_word
#print axioms Lumen.GridRows.clean_word
#check @Lumen.GridRows.rows
#print axioms Lumen.GridRows.rows
#check @Lumen.GridRows.alphabet
#print axioms Lumen.GridRows.alphabet
#check @Lumen.GridRows.input_two
#print axioms Lumen.GridRows.input_two
#check @Lumen.GridRows.rectangle
#print axioms Lumen.GridRows.rectangle

-- cited
#print Lumen.Cube.prefixCount
#print Lumen.Cube.row
#print Lumen.Full.low
#print Lumen.Cube.win
#print Lumen.Cube.word
#print Lumen.Cube.admissible
#print Lumen.Full.leftWord
#print Lumen.Selected.key
#print Lumen.UniformTransfer.event
#print Lumen.UniformTransfer.written
#print Lumen.NearVertex.sample
#print Lumen.Endpoint.letter
#check @Lumen.Cube.from_counts
#check @Niceness.JoinInput
#check @Niceness.JoinPasses
#check @Niceness.joinWindow
