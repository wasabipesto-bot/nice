import AuxSlopes
open AuxNiceness.C3.Cost.Mid
#check @Niceness.Fam.comp_no_small
#check @Niceness.Fam.comp_no_small_field
#check @SlopeBoxAC
#check @rational_ofAC
#check @BoxAC.slope
#check @slope_test_ofAC
#check @actual_slope_ofAC
#check @poly_test_ofAC
#check @ScaleAC.box_pp
#check @ScaleAC.box_comp
#check @slope_series_ofAC
#check @polynomial_fee_ofAC
-- the slope series at a base that is no prime power: R = 6^u, W = 6^e, L arbitrary
example {R W L J c P K u e : ℕ} (s : ScaleAC R W L J c) (ru : R = 6^u) (we : W = 6^e) (pp : 0<P)
    (hk : K ≤ W) (x : ℕ) {ι : Type} (I : Finset ι) (coeff : ι → ℂ) (a : ι → ℤ) (b t : ι → ℝ) :=
  slope_series_ofAC s (s.box_comp ru we) pp hk x I coeff a b t
#print axioms Niceness.Fam.comp_no_small
#print axioms ScaleAC.box_comp
#print axioms slope_series_ofAC
#print axioms polynomial_fee_ofAC
#print axioms slope_seriesAC
#print axioms polynomial_feeAC
