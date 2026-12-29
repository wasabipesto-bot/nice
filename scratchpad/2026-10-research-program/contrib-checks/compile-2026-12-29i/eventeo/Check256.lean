import AbsoluteDrift
-- ours: #print of every definition, #check of Lumen.Tuple.uniform_drift, then #check and #print axioms of every public theorem of pull request 256
#print Lumen.Absolute.marginal
#print Lumen.Absolute.ChargeBound
#print Lumen.Absolute.charge
#print Lumen.Absolute.coarse
#print Lumen.Absolute.constant
#check Lumen.Tuple.uniform_drift
-- AbsoluteStep
#check Lumen.Absolute.marginal_nonneg
#print axioms Lumen.Absolute.marginal_nonneg
#check Lumen.Absolute.charge_bound
#print axioms Lumen.Absolute.charge_bound
#check Lumen.Absolute.charge_loss
#print axioms Lumen.Absolute.charge_loss
#check Lumen.Absolute.center_step
#print axioms Lumen.Absolute.center_step
#check Lumen.Absolute.range_change
#print axioms Lumen.Absolute.range_change
#check Lumen.Absolute.pointwise
#print axioms Lumen.Absolute.pointwise
#check Lumen.Absolute.earlier_block
#print axioms Lumen.Absolute.earlier_block
-- AbsoluteMean
#check Lumen.Absolute.expected_charge
#print axioms Lumen.Absolute.expected_charge
#check Lumen.Absolute.abs_mask
#print axioms Lumen.Absolute.abs_mask
#check Lumen.Absolute.normalized
#print axioms Lumen.Absolute.normalized
#check Lumen.Absolute.expected_lost
#print axioms Lumen.Absolute.expected_lost
#check Lumen.Absolute.absolute_mean
#print axioms Lumen.Absolute.absolute_mean
-- AbsoluteDrift
#check Lumen.Absolute.large_drift
#print axioms Lumen.Absolute.large_drift
#check Lumen.Absolute.second_moment
#print axioms Lumen.Absolute.second_moment
#check Lumen.Absolute.four
#print axioms Lumen.Absolute.four
