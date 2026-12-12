import Ladder

/-! Run with `lake env lean Check.lean` after `lake build`. At the end every line must print only
`propext`, `Classical.choice`, `Quot.sound`. -/

-- the main theorems
#print axioms Ladder.conj10_even
#print axioms Ladder.main10_even
#print axioms Ladder.mainJ_r
#print axioms Ladder.mainJ
#print axioms Ladder.mainJ_lower
#print axioms Ladder.theoremJ_A

-- the main intermediate theorems
#print axioms Ladder.hyp10E
#print axioms Ladder.eadd10E
#print axioms Ladder.qmod_lowerE
#print axioms Ladder.chi_subL
#print axioms Ladder.compareL
#print axioms Ladder.chi_compareL
#print axioms Ladder.arcsJ
#print axioms Ladder.loc_blk
#print axioms Ladder.inversionJ
#print axioms Ladder.qmodJ_bounds
#print axioms Ladder.hypJ
#print axioms Ladder.eaddJ
#print axioms Ladder.sideJ
#print axioms Ladder.final_arithJ
#print axioms Ladder.countP_digits_gen  -- (M7)

-- every theorem proved at S0 (must print no `sorryAx`), module by module
#print axioms Ladder.two_pow_le_bE  -- Even
#print axioms Ladder.log_geE  -- Even
#print axioms Ladder.b_lt_two_pow  -- Even
#print axioms Ladder.lf_zero  -- Loc
#print axioms Ladder.lf_add_int  -- Loc
#print axioms Ladder.norm_lf_le_one  -- Loc
#print axioms Ladder.norm_lmean_le_one  -- Loc
#print axioms Ladder.norm_lmean_phi_le_one  -- Loc
#print axioms Ladder.norm_lf_sub_lmean_le  -- Loc
#print axioms Ladder.norm_lf_sub_le  -- Loc
#print axioms Ladder.expo3  -- Transfer3
#print axioms Ladder.transfer_top3  -- Transfer3
#print axioms Ladder.lf_bfun_eq  -- Blocks
#print axioms Ladder.lmean_bfun  -- Blocks
#print axioms Ladder.tau_two_thirds  -- Blocks
#print axioms Ladder.rho_scalar  -- Blocks
#print axioms Ladder.norm_phiB_le_rho  -- Blocks
#print axioms Ladder.one_sub_pow_le  -- Blocks
#print axioms Ladder.rhoJ_pow  -- Blocks
#print axioms Ladder.ee_pow_nat'  -- CountJ
#print axioms Ladder.blk_lt  -- CountJ
#print axioms Ladder.pdig_bfun_vchar  -- CountJ
#print axioms Ladder.code_succ  -- CountJ
#print axioms Ladder.code_add  -- CountJ
#print axioms Ladder.code_lt  -- CountJ
#print axioms Ladder.code_inj  -- CountJ
#print axioms Ladder.lmean_pow_vchar  -- CountJ
#print axioms Ladder.pair_ge  -- Multi
#print axioms Ladder.prod_sq_ge  -- Multi
#print axioms Ladder.central_mult_sq  -- Multi
#print axioms Ladder.Mcen_pos  -- Multi
#print axioms Ladder.Mcen_sq_lower  -- Multi
#print axioms Ladder.Mcen_lower  -- Multi
#print axioms Ladder.Mcen_ge_pow  -- Multi
#print axioms Ladder.mult_ratio  -- Multi
#print axioms Ladder.mult_shift  -- Multi
#print axioms Ladder.bpow_ps_le  -- ParamsJ
#print axioms Ladder.G_pow_arcs  -- ParamsJ
#print axioms Ladder.GJ_facts  -- ParamsJ
#print axioms Ladder.paramJ_le  -- ParamsJ (M6)
#print axioms Ladder.TJ_strictMono  -- ParamsJ (M6)
#print axioms Ladder.hsmall_termJ  -- ParamsJ (M6)
#print axioms Ladder.etaL_leJ  -- ParamsJ (M6)
#print axioms Ladder.side_aux  -- MainJ
#print axioms Ladder.lower_arith  -- MainJ

-- every statement of the modules that must be sorry-free after S0: Loc, Transfer3, Multi
