import Corollaries
open Niceness Niceness.SparseWork Niceness.Audit Niceness.Audit.Corollaries
#check @SparseWork.Cleared
#check @SparseWork.ClearedCuts
#check @SparseWork.cleared_pp
#check @SparseWork.small_near_of
#check @SparseWork.restore_coeff_of
#check @SparseWork.pack_of
#check @SparseWork.make_rows_of
#check @SparseWork.apply_rows_of
#check @SparseWork.bridge_at_of
#check @SparseWork.cut_height
#check @SparseWork.clearedCuts_pp
#check @SparseWork.comp_mono
#check @SparseWork.cleared_comp
#check @SparseWork.clearedCuts_comp
#check @SparseWork.clearedCuts_comp_eventually
#check @SparseWork.bridge_input_of
#check @SparseWork.bridge_input_comp
#check @SparseWork.bridge_field_of
#check @SparseWork.bridge_field_comp
#check @SparseWork.clear_comp
-- the field `bridge` of `Sites Φ` for an abstract family with the component condition at 10
example {Φ : BaseFamily}
    (h : ∀ b ∈ Φ, ∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 10)
    (e : Low.ExteriorSite Φ) (c : Core.BandSite Φ)
    (u : Many.Top Φ (Many.upper UpperLayout.radius)) : Sites Φ :=
  ⟨bridge_field_comp (by norm_num) h, e, c, u⟩
-- the prime-power instance through the general form agrees with the field as `primePow_sites` has it
example : ∀ p : Audit.Joint.Params, p.C₀ = rate → 0 < p.η → p.η ≤ 1/20 → BridgeInput primePowBase p (density p) :=
  primePow_sites.bridge
#print axioms SparseWork.bridge_field_comp
#print axioms SparseWork.bridge_field_of
#print axioms SparseWork.bridge_input_of
#print axioms SparseWork.bridge_input
#print axioms SparseWork.sparse_comparison
#print axioms Corollaries.primePow_sites
#print axioms Corollaries.every_large_base_of_sites
#print axioms Corollaries.many_nice_of_sites
