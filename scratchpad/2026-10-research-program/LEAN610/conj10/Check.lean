import Conj10

/-! Run with `lake env lean Check.lean` after `lake build`. At the end (milestone A) every line must
print only `propext`, `Classical.choice`, `Quot.sound`. -/

#print axioms Conj10.conj10_holds
#print axioms Conj10.main10
#print axioms Conj10.I_structure
#print axioms Conj10.invTwo
#print axioms Conj10.chi_sub10
#print axioms Conj10.transfer10
#print axioms Conj10.compare10
#print axioms Conj10.chi_compare
#print axioms Conj10.inversion10
#print axioms Conj10.choose_near_central
#print axioms Conj10.hyp10
#print axioms Conj10.eadd10
#print axioms Conj10.card_cong_lower
#print axioms Conj10.qmod_lower
#print axioms Conj10.final_arith
-- proved at S0 (should print no `sorryAx`)
#print axioms Conj10.lowc_succ
#print axioms Conj10.countP_digits
#print axioms Conj10.structure_arith
#print axioms Conj10.lens_arith
#print axioms Conj10.abel_bound
#print axioms Conj10.periodic_fourier
#print axioms Conj10.philow_eq
#print axioms Conj10.phase_poly
#print axioms Conj10.central_sq
#print axioms Conj10.g10_nonneg
#print axioms Conj10.g10_le_one
