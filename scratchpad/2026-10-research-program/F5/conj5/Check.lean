import Conj5

/-! Run with `lake env lean Check.lean` after `lake build`. At the end every line must print only
`propext`, `Classical.choice`, `Quot.sound`. -/

-- final theorems (Main)
#print axioms Conj5.conj5_holds
#print axioms Conj5.theoremA
#print axioms Conj5.theoremC
-- main intermediate theorems, module by module
#print axioms Conj5.count_formula
#print axioms Conj5.count_move
#print axioms Conj5.count_move_zero
#print axioms Conj5.count_recoef
#print axioms Conj5.collision
#print axioms Conj5.lam_decomp
#print axioms Conj5.pow_PP_mod
#print axioms Conj5.lift_average
#print axioms Conj5.uk_close
#print axioms Conj5.support_npoly_pow
#print axioms Conj5.coeff_npoly_pow_int
#print axioms Conj5.coeff_npoly_pow_macro
#print axioms Conj5.evalB_npoly
#print axioms Conj5.ic_of_large
#print axioms Conj5.jac_lower
#print axioms Conj5.chamber_sep
#print axioms Conj5.Fid_t0
#print axioms Conj5.cst_macroOf
#print axioms Conj5.upF_sq
#print axioms Conj5.upF_cu
#print axioms Conj5.coeff_sq_sign
#print axioms Conj5.upF_lift
#print axioms Conj5.strings_exist
#print axioms Conj5.code_decode
#print axioms Conj5.pattern_sep
#print axioms Conj5.pattern_near_code
#print axioms Conj5.siteList_ok
#print axioms Conj5.len_nR
#print axioms Conj5.nR_mod
#print axioms Conj5.negLe_clusterTop
#print axioms Conj5.count_affine
#print axioms Conj5.Fcnt_ns
#print axioms Conj5.Fcnt_affine
#print axioms Conj5.Fcnt_sum
#print axioms Conj5.switch_one
#print axioms Conj5.switch_many
#print axioms Conj5.F_close
#print axioms Conj5.sum_sq_indep
#print axioms Conj5.lifts_exist
#print axioms Conj5.solve_round
-- proved at S0 (must print no `sorryAx`)
#print axioms Conj5.dd_pos
#print axioms Conj5.p_dvd_dd
#print axioms Conj5.omg_nonneg
-- COSETS (proved)
#print axioms Conj5.Kset_card
#print axioms Conj5.zero_mem_Kset
#print axioms Conj5.Kset_disjoint
#print axioms Conj5.mul_b_mem_Kset
#print axioms Conj5.lift_average
#print axioms Conj5.orbit_identity
#print axioms Conj5.sum_omg
#print axioms Conj5.uk_close
#print axioms Conj5.uk_symm
#print axioms Conj5.uu_close
#print axioms Conj5.uu_symm
#print axioms Conj5.sum_uu
#print axioms Conj5.evalB_monomial
#print axioms Conj5.mpos_add
#print axioms Conj5.zdeg_add
#print axioms Conj5.ldeg_add
#print axioms Conj5.exists_small_of_sum_sq
#print axioms Conj5.liftOf_lt

-- STRINGS (proved; lifts_exist, lifts_prime, liftsOf_spec carry no sorryAx since FIX1: upF_lift repaired, erratum E1)
#print axioms Conj5.strings_exist
#print axioms Conj5.strOf_spec
#print axioms Conj5.Amarg_prob
#print axioms Conj5.sum_sq_indep
#print axioms Conj5.liftOf_diff
#print axioms Conj5.lifts_exist
#print axioms Conj5.lifts_prime
#print axioms Conj5.liftsOf_spec

-- SWITCH (SW2: moved_site_ok, switch_one proved; the two facts of SwitchAux)
#print axioms Conj5.moved_site_ok
#print axioms Conj5.switch_one
#print axioms Conj5.switch_many
#print axioms Conj5.coeff_npoly_pow_split
#print axioms Conj5.coeff_Hplus_pow_pos
#print axioms Conj5.coeff_npoly_cube_triU
#print axioms Conj5.mem_support_cube_triU
