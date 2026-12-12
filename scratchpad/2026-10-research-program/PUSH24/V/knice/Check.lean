import KNice5

/-! Run with `lake env lean Check.lean` after `lake build`. When the package is finished every line must
print only `propext`, `Classical.choice`, `Quot.sound`. Theorem R is a reduction of conjecture 5 to the
hypothesis `MinorArcBound`, not a proof of it. -/

-- Theorem F
#print axioms KNice5.feasible_iff
#print axioms KNice5.knice_feasible
#print axioms KNice5.len_sum_mod5
#print axioms KNice5.feasible_iff_six   -- extension to b ≥ 6 (leg F), not in the blueprint
-- Theorem V
#print axioms KNice5.theoremV
#print axioms KNice5.theoremV_all
-- Theorem R (reduction to MinorArcBound)
#print axioms KNice5.reductionR
#print axioms KNice5.conj5_of_minor

-- the main intermediate theorems
#print axioms KNice5.class_exists
#print axioms KNice5.class_big
#print axioms KNice5.residue_exists
#print axioms KNice5.fixed_base_comparison
#print axioms KNice5.chi_compareR
#print axioms KNice5.loc_F
#print axioms KNice5.hypV
#print axioms KNice5.eaddV
#print axioms KNice5.etaV       -- (VP) leg P
#print axioms KNice5.DV_facts   -- (VP)
#print axioms KNice5.w2_room    -- (VP)
#print axioms KNice5.sizeV      -- (VP)
#print axioms KNice5.YV_pow     -- (VP)
#print axioms KNice5.P0_ge
#print axioms KNice5.pdig_word
#print axioms KNice5.lmean_pow_fth
#print axioms KNice5.compare_fixed
#print axioms KNice5.kernel_compare
#print axioms KNice5.sum_QI_kapI_le
#print axioms KNice5.trig_PsiJ
#print axioms KNice5.model_lower
#print axioms KNice5.theoremV_class
#print axioms KNice5.inversionR
#print axioms KNice5.grid_decomp
#print axioms KNice5.major0_lower
#print axioms KNice5.hypR_of_large

-- lemmas proved in the skeleton (S0)
#print axioms KNice5.croot_spec
#print axioms KNice5.lt_croot
#print axioms KNice5.croot_le
#print axioms KNice5.len_eq_iff
#print axioms KNice5.classData_unique
#print axioms KNice5.not_feasible_parity
#print axioms KNice5.arcsW
#print axioms KNice5.chi_subR
#print axioms KNice5.lf_sub_phi
#print axioms KNice5.mV_add
#print axioms KNice5.norm_fth_le
#print axioms KNice5.word_lt
#print axioms KNice5.TrigRep.prod
#print axioms KNice5.TrigRep.mul
#print axioms KNice5.G_le_sqrt
#print axioms KNice5.tri_le
#print axioms KNice5.E1tri_nonneg
#print axioms KNice5.kap1_nonneg
#print axioms KNice5.Box.add
