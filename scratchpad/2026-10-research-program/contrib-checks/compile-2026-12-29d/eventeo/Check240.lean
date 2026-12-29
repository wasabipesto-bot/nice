import FinalHits
-- ours: #print of definitions, then #check and #print axioms of every public theorem of pull request 240
#print Lumen.Hits.likelihood
#print Lumen.Hits.start
#print Lumen.Hits.block
#print Lumen.Hits.readBlock
#print Lumen.Hits.hit
#print Lumen.Continue.run
#print Lumen.Adjacent.roll
#print Lumen.Law.legal
#print Lumen.Continue.under
-- Likelihood
#check Lumen.Hits.positive_or_zero
#print axioms Lumen.Hits.positive_or_zero
#check Lumen.Hits.extend_legal
#print axioms Lumen.Hits.extend_legal
#check Lumen.Hits.coarse
#print axioms Lumen.Hits.coarse
#check Lumen.Hits.agree_likelihood
#print axioms Lumen.Hits.agree_likelihood
#check Lumen.Hits.pair_step
#print axioms Lumen.Hits.pair_step
#check Lumen.Hits.weighted_roll
#print axioms Lumen.Hits.weighted_roll
#check Lumen.Hits.endpoint
#print axioms Lumen.Hits.endpoint
-- Proposal
#check Lumen.Hits.unroll
#print axioms Lumen.Hits.unroll
#check Lumen.Hits.actual
#print axioms Lumen.Hits.actual
#check Lumen.Hits.inject
#print axioms Lumen.Hits.inject
#check Lumen.Hits.image_words
#print axioms Lumen.Hits.image_words
#check Lumen.Hits.uniform_blocks
#print axioms Lumen.Hits.uniform_blocks
#check Lumen.Hits.last_digit
#print axioms Lumen.Hits.last_digit
-- ExactHit
#check Lumen.Hits.exact_hit
#print axioms Lumen.Hits.exact_hit
#check Lumen.Hits.hit_nonneg
#print axioms Lumen.Hits.hit_nonneg
#check Lumen.Hits.hit_mean
#print axioms Lumen.Hits.hit_mean
#check Lumen.Hits.hit_bound
#print axioms Lumen.Hits.hit_bound
-- Comparison
#check Lumen.Hits.total
#print axioms Lumen.Hits.total
#check Lumen.Hits.dominate
#print axioms Lumen.Hits.dominate
#check Lumen.Hits.compare_blocks
#print axioms Lumen.Hits.compare_blocks
#check Lumen.Hits.product_bound
#print axioms Lumen.Hits.product_bound
-- FinalHits
#check Lumen.Hits.read_hit
#print axioms Lumen.Hits.read_hit
#check Lumen.Hits.unit_mean
#print axioms Lumen.Hits.unit_mean
#check Lumen.Hits.final_hits
#print axioms Lumen.Hits.final_hits
