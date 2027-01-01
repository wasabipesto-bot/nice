import CRRecord

#eval show IO Unit from do
  let p ← Lean.findOLean `CRRecord
  let cs := p.components
  IO.println s!"CRRecord resolved from: {String.intercalate "/" (cs.drop (cs.length - 3))}"

#print Lumen.ContinuousResponse.shiftedMean
#print Lumen.ContinuousResponse.edge
#print Lumen.ContinuousResponse.continuousPower

#check @Lumen.ContinuousResponse.indices
#print axioms Lumen.ContinuousResponse.indices
#check @Lumen.ContinuousResponse.exactly
#print axioms Lumen.ContinuousResponse.exactly
#check @Lumen.ContinuousResponse.continuous_shift
#print axioms Lumen.ContinuousResponse.continuous_shift
#check @Lumen.ContinuousResponse.strip
#print axioms Lumen.ContinuousResponse.strip
#check @Lumen.ContinuousResponse.average
#print axioms Lumen.ContinuousResponse.average
#check @Lumen.ContinuousResponse.transfer
#print axioms Lumen.ContinuousResponse.transfer
#check @Lumen.ContinuousResponse.auxiliary
#print axioms Lumen.ContinuousResponse.auxiliary
#check @Lumen.ContinuousResponse.pulse_transfer
#print axioms Lumen.ContinuousResponse.pulse_transfer
#check @Lumen.ContinuousResponse.bound
#print axioms Lumen.ContinuousResponse.bound
#check @Lumen.ContinuousResponse.decay
#print axioms Lumen.ContinuousResponse.decay
#check @Lumen.ContinuousResponse.length_term
#print axioms Lumen.ContinuousResponse.length_term
#check @Lumen.ContinuousResponse.oscillation_term
#print axioms Lumen.ContinuousResponse.oscillation_term
#check @Lumen.ContinuousResponse.rate
#print axioms Lumen.ContinuousResponse.rate
#check @Lumen.ContinuousResponse.radius_gap
#print axioms Lumen.ContinuousResponse.radius_gap
#check @Lumen.ContinuousResponse.high
#print axioms Lumen.ContinuousResponse.high

-- cited
#print Lumen.Translated.steps
#print Lumen.Translate.pulse
#print Lumen.HighLag.W
#print Lumen.HighLag.response
#print Lumen.Sampled.realAvg
#print Lumen.ShellEnergy.height
#print Lumen.Parent.radius
#check @Lumen.HighLag.estimate
#check @Lumen.HighLag.saving
#check @Lumen.Translated.match_response
#check @Lumen.Translated.steps_lower
#check @Lumen.Translated.record_params
#check @Lumen.Parent.mem_radius
