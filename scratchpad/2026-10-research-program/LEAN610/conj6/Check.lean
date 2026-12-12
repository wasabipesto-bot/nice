import Conj6

/-! Run with `lake env lean Check.lean` after `lake build`. At the end (milestone A6) every line must
print only `propext`, `Classical.choice`, `Quot.sound`. -/

-- the final theorem, the main theorem, the bridge
#print axioms Conj6.conj6_holds
#print axioms Conj6.T6_holds
#print axioms Conj6.conj6_of_T6
-- the main intermediate theorems (interfaces between legs)
#print axioms Conj6.lead_ok
#print axioms Conj6.exists_completion
#print axioms Conj6.joint_expand
#print axioms Conj6.sum_Wt_le
#print axioms Conj6.es_chain
#print axioms Conj6.es_res
#print axioms Conj6.card_res_le
#print axioms Conj6.exists_prefix
#print axioms Conj6.joint_count
#print axioms Conj6.bonferroni_count
#print axioms Conj6.params_ok
#print axioms Conj6.good_spec
#print axioms Conj6.root_spec
#print axioms Conj6.count_ge
-- proved at S0 (should print no `sorryAx`)
#print axioms Conj6.theta_ok
#print axioms Conj6.cen_eq_image
#print axioms Conj6.abs_le_of_mem_cen
#print axioms Conj6.sum_ee_cen
#print axioms Conj6.wt_nonneg
#print axioms Conj6.int_of_dist_lt
#print axioms Conj6.weyl3_eq
#print axioms Conj6.weyl2_eq
#print axioms Conj6.inv3
#print axioms Conj6.inv2
#print axioms Conj6.es_stage1
#print axioms Conj6.es_res_J2
#print axioms Conj6.bonferroni4
#print axioms Conj6.big_ell
#print axioms Conj6.big_b
#print axioms Conj6.numerics
