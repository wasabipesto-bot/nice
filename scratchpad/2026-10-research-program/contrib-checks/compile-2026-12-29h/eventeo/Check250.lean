import TupleRate
-- ours: #print of every definition, then #check and #print axioms of every public theorem of pull request 250
#print Lumen.Tuple.av
#print Lumen.Tuple.live
#print Lumen.Tuple.allDigits
#print Lumen.Tuple.touched
#print Lumen.Tuple.firstLoss
#print Lumen.Tuple.slot
#print Lumen.Tuple.two
#print Lumen.Tuple.pair
#print Lumen.Tuple.overlap
#print Lumen.Tuple.meets
#print Lumen.Tuple.singleErr
#print Lumen.Tuple.pairErr
#print Lumen.Tuple.leading
#print Lumen.Tuple.tolerance
#print Lumen.Tuple.distinct
#print Lumen.Tuple.aligned
#print Lumen.Tuple.rateK
-- TupleMean
#check Lumen.Tuple.expand
#print axioms Lumen.Tuple.expand
#check Lumen.Tuple.mono
#print axioms Lumen.Tuple.mono
#check Lumen.Tuple.add
#print axioms Lumen.Tuple.add
#check Lumen.Tuple.sub
#print axioms Lumen.Tuple.sub
#check Lumen.Tuple.scale
#print axioms Lumen.Tuple.scale
#check Lumen.Tuple.sum_av
#print axioms Lumen.Tuple.sum_av
#check Lumen.Tuple.const_av
#print axioms Lumen.Tuple.const_av
-- TupleEvents
#check Lumen.Tuple.live_iff
#print axioms Lumen.Tuple.live_iff
#check Lumen.Tuple.size_all
#print axioms Lumen.Tuple.size_all
#check Lumen.Tuple.size_live
#print axioms Lumen.Tuple.size_live
#check Lumen.Tuple.earlier
#print axioms Lumen.Tuple.earlier
#check Lumen.Tuple.fresh_live
#print axioms Lumen.Tuple.fresh_live
#check Lumen.Tuple.frozen
#print axioms Lumen.Tuple.frozen
#check Lumen.Tuple.survives
#print axioms Lumen.Tuple.survives
#check Lumen.Tuple.one_letter
#print axioms Lumen.Tuple.one_letter
#check Lumen.Tuple.bounds
#print axioms Lumen.Tuple.bounds
-- TupleOverlap
#check Lumen.Tuple.slot_eq
#print axioms Lumen.Tuple.slot_eq
#check Lumen.Tuple.pair_pos
#print axioms Lumen.Tuple.pair_pos
#check Lumen.Tuple.caught
#print axioms Lumen.Tuple.caught
#check Lumen.Tuple.once
#print axioms Lumen.Tuple.once
-- TupleHits
#check Lumen.Tuple.positive
#print axioms Lumen.Tuple.positive
#check Lumen.Tuple.pair_nonneg
#print axioms Lumen.Tuple.pair_nonneg
#check Lumen.Tuple.squeeze
#print axioms Lumen.Tuple.squeeze
#check Lumen.Tuple.single_hit
#print axioms Lumen.Tuple.single_hit
#check Lumen.Tuple.slot_hit
#print axioms Lumen.Tuple.slot_hit
#check Lumen.Tuple.double_hit
#print axioms Lumen.Tuple.double_hit
#check Lumen.Tuple.double_sum
#print axioms Lumen.Tuple.double_sum
-- TupleLoss
#check Lumen.Tuple.tol_pos
#print axioms Lumen.Tuple.tol_pos
#check Lumen.Tuple.living
#print axioms Lumen.Tuple.living
#check Lumen.Tuple.atom
#print axioms Lumen.Tuple.atom
#check Lumen.Tuple.expected_loss
#print axioms Lumen.Tuple.expected_loss
-- TupleDrift
#check Lumen.Tuple.active_eq
#print axioms Lumen.Tuple.active_eq
#check Lumen.Tuple.linear_eq
#print axioms Lumen.Tuple.linear_eq
#check Lumen.Tuple.restore
#print axioms Lumen.Tuple.restore
#check Lumen.Tuple.drift
#print axioms Lumen.Tuple.drift
-- TupleRate
#check Lumen.Tuple.coefficient
#print axioms Lumen.Tuple.coefficient
#check Lumen.Tuple.rate_bound
#print axioms Lumen.Tuple.rate_bound
#check Lumen.Tuple.uniform_drift
#print axioms Lumen.Tuple.uniform_drift
