import Corollaries
open Niceness Niceness.Audit Niceness.Audit.Corollaries
#check @Fam.keep_iff
#check @Fam.keep_of_prime
#check @Fam.keep_of_prime_int
#check @Fam.no_small_int
#check @Fam.pooled_sel
#check @UpperSlope.Window.retained_of
#check @UpperSlope.Blocks.dyadic_average_of
#check @UpperSlope.cell_energy_of
#check @UpperSlope.cell_mean_of
#check @Upper.cell_actual_of
#check @UpperLayout.Pick.cell_of
#check @UpperLayout.Pick.plenty_of
#check @UpperLayout.plenty_of
#check @UpperSlope.Selection.pool_of
#check @UpperLayout.upper_estimate_of
#check @UpperLayout.upperSite_any
-- place 4, the site corollary: the field `Sites.upper` for every family
example (Φ : BaseFamily) : Many.Top Φ (Many.upper UpperLayout.radius) := UpperLayout.upperSite_any Φ
-- the prime-power field through the general form agrees with `primePow_sites`
example : Many.Top primePowBase (Many.upper UpperLayout.radius) := primePow_sites.upper
-- all four fields for a family under two explicit membership conditions (for E1/G3):
-- every whole component of every base satisfies b ≤ (t^v_t(b))^10, and every large base has an odd prime factor
example {Φ : BaseFamily}
    (hc : ∀ b ∈ Φ, ∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 10)
    (ho : ∃ B₁, ∀ b ∈ Φ, B₁ ≤ b → ∃ q ∈ b.primeFactors, q ≠ 2) : Sites Φ :=
  ⟨SparseWork.bridge_field_comp (by norm_num) hc, Low.exteriorSite_of_start hc ho,
    Core.bandSite_any Φ, UpperLayout.upperSite_any Φ⟩
#print axioms Fam.no_small_int
#print axioms Fam.pooled_sel
#print axioms UpperSlope.Selection.pool_of
#print axioms UpperLayout.plenty_of
#print axioms UpperLayout.upper_estimate_of
#print axioms UpperLayout.upperSite_any
#print axioms UpperLayout.upper_estimate
#print axioms Corollaries.primePow_sites
#print axioms Corollaries.every_large_base_of_sites
#print axioms Corollaries.many_nice_of_sites
