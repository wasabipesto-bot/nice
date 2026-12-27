import MiddleBand
open AuxNiceness.C3.Cost.Mid Niceness.Audit.Core
#check @Niceness.Fam.separate_nat
#check @Niceness.Fam.band_both
#check @BandAG
#check @ratio28AG
#check @separate_ofAG
#check @cube_fit_ofAG
#check @SceneOfAG
#check @SceneOfAG.cross
#check @section15_ofAG
#check @BandRatioAH
#check @ratios_bothAH
#check @band_ratio_powAH
#check @possible_block_ofAH
#check @DataOfAH
#check @rows_ofAH
#check @dense_ofAH
#check @baseAI_of
#check @pair_ratioAI
#check @direct_of
#check @selected_of
#check @estimate_of
#check @canonical_of
#check @bandSite_any
-- place 3 for an arbitrary family (no membership condition beyond the fields of `BaseFamily`)
example (Φ : Niceness.BaseFamily) : BandSite Φ := bandSite_any Φ
#print axioms Niceness.Fam.separate_nat
#print axioms separate_ofAG
#print axioms band_ratio_powAH
#print axioms dense_ofAH
#print axioms direct_of
#print axioms canonical_of
#print axioms bandSite_any
#print axioms band
#print axioms bandSite_primePowBase
