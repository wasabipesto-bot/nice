import ISRecord
import TTRecord

#eval show IO Unit from do
  let p ← Lean.findOLean `CRRecord
  let cs := p.components
  IO.println s!"CRRecord resolved from: {String.intercalate "/" (cs.drop (cs.length - 3))}"

#print Lumen.IntegralSix.space
#print Lumen.IntegralSix.energy
#print Lumen.IntegralSix.upper

#check @Lumen.IntegralSix.inner_integrable
#print axioms Lumen.IntegralSix.inner_integrable
#check @Lumen.IntegralSix.inner_mean
#print axioms Lumen.IntegralSix.inner_mean
#check @Lumen.IntegralSix.outer_integrable
#print axioms Lumen.IntegralSix.outer_integrable
#check @Lumen.IntegralSix.energy_eq
#print axioms Lumen.IntegralSix.energy_eq
#check @Lumen.IntegralSix.six
#print axioms Lumen.IntegralSix.six
#check @Lumen.IntegralSix.unit_response
#print axioms Lumen.IntegralSix.unit_response
#check @Lumen.IntegralSix.weighted_energy
#print axioms Lumen.IntegralSix.weighted_energy
#check @Lumen.IntegralSix.measured
#print axioms Lumen.IntegralSix.measured
#check @Lumen.IntegralSix.prepared
#print axioms Lumen.IntegralSix.prepared
#check @Lumen.IntegralSix.test
#print axioms Lumen.IntegralSix.test

-- cited
#print Lumen.DigitCenter.differenceTest
#print Lumen.ProductTest.smooth
#print Lumen.Spectrum.coeff
#print Lumen.Smoothing.meshSize
#print Lumen.ProductTest.Small
#print Lumen.ContinuousResponse.continuousPower
#print Lumen.ContinuousTime.timeSpectrum
#print Lumen.ContinuousTime.uniform
#print Lumen.IntegralMean.square
#print Lumen.IntegralMean.mean
#check @Lumen.Translated.split_sum
#check @Lumen.Translated.step_size
#check @Lumen.Translated.weighted
#check @Lumen.Translated.translated_test
#check @Lumen.DigitCenter.prepared_test
#check @Lumen.Translate.power_poly
#check @Lumen.Translate.power_dc
