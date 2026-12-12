import Edge

/-! Run with `lake env lean Check.lean` after `lake build`. At the end (milestone A) every line must print
only `propext`, `Classical.choice`, `Quot.sound`. After M0, E1 and the fibre law already do. -/

-- E1 (BLUEPRINT-E §1.3) and its two pillars
#print axioms Edge.E1
#print axioms Edge.card_excE_le
#print axioms Edge.E1_block
#print axioms Edge.es_resK
#print axioms Edge.joint_countK
#print axioms Edge.card_resK_le
#print axioms Edge.dvd_of_mul_primepow_free
-- the moment lemma and the fibre law (§1.4)
#print axioms Edge.prod_one_sub_bonf
#print axioms Edge.count_in_set
#print axioms Edge.count_avoid
#print axioms Edge.binom_moment
#print axioms Edge.avoid_small
#print axioms Edge.fibre_var
#print axioms Edge.fibre_lln
-- the roots of I b (§5.8)
#print axioms Edge.mu_near
#print axioms Edge.distinct_vs_missing
#print axioms Edge.card_block_fibres
-- the law of large numbers over I b (§1.5)
#print axioms Edge.paramsL
#print axioms Edge.LLN_cov
#print axioms Edge.LLN
#print axioms Edge.almost_all_lower
-- θ (§1.6)
#print axioms Edge.numericsT
#print axioms Edge.paramsT
#print axioms Edge.exists_prefixE
#print axioms Edge.theta_holds
#print axioms Edge.T6_of_theta
#print axioms Edge.theta_I
#print axioms Edge.conj6_theta
-- E3 (§1.7)
#print axioms Edge.E3
