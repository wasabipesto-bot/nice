import N4.ExteriorLimit
import Bands
import TwoProducts
import Ratio

/-!
# N4, part 5: the three estimates, from the two product statements of the package

The outside package reduces everything to two statements about the original, unprojected words,
`Niceness.Audit.Circle.ActualFar` and `Niceness.Audit.Circle.ActualMany`
(`Niceness.Audit.of_original_products`, module `TwoProducts`), and concludes `Niceness.conj1` from
them with the exterior count at the one accuracy `1/5`.

Here the same parameter choice is made (the package's `rate` and the `η` of its
`mixing_exponential`), and the three inputs of the package's
`Niceness.Audit.Joint.from_three_estimates` are produced: its `Discrepancy` and `Mixing` by the
package's own theorems, `ExteriorEstimate` by `N4.exterior_estimate`. The conclusions are the
package's own statements: `conj1` with the limit `4` of the observed ratio, and `UniformCount`.

Both theorems of this module still have the two product statements as hypotheses. They are
discharged in `N4.Final`, by the package's own theorems. Nothing of the package is changed.
-/

noncomputable section
namespace N4
open Filter Niceness Niceness.Audit
open scoped Topology

/-- One parameter with the three estimates of `from_three_estimates`. The choice of the parameter
and the proof of the discrepancy are those of the package's `of_original_products`. -/
theorem three_estimates (hf : Niceness.Audit.Circle.ActualFar)
    (hm : Niceness.Audit.Circle.ActualMany) :
    ∃ p : Niceness.Audit.Joint.Params, 0 < p.η ∧ p.η ≤ 1/20 ∧
      Niceness.Audit.Joint.Discrepancy p ∧ Niceness.Audit.Joint.Mixing p ∧
      Niceness.Audit.Joint.ExteriorEstimate p := by
  have hc : 1 ≤ Niceness.SparseWork.rate := by norm_num [Niceness.SparseWork.rate]
  obtain ⟨η,hη,h20,hM⟩ := Niceness.Audit.Joint.mixing_exponential Niceness.SparseWork.rate hc
  let p : Niceness.Audit.Joint.Params := ⟨Niceness.SparseWork.rate,η⟩
  have h0 : 0 < p.η := hη
  have h1 : p.η ≤ 1/20 := h20
  have hs := Niceness.SparseWork.sparse_comparison (p := p) rfl h0 h1
  exact ⟨p, h0, h1,
    Niceness.Audit.Circle.discrepancy_of_original hc h0.le h1
      (Niceness.SparseWork.density_pos h0) hs hf hm,
    hM p rfl h0.le le_rfl, exterior_estimate h0 h1⟩

/-- The conclusion of the package's `from_three_estimates`, from the two product statements. -/
theorem main_of_products (hf : Niceness.Audit.Circle.ActualFar)
    (hm : Niceness.Audit.Circle.ActualMany) :
    Niceness.conj1 ∧ Tendsto observedRatio (atTop ⊓ 𝓟 powTwoFamily) (𝓝 4) := by
  obtain ⟨p,h0,h1,hd,hmix,hext⟩ := three_estimates hf hm
  exact Niceness.Audit.Joint.from_three_estimates p h0.le h1 hd hmix hext

/-- The package's `UniformCount`, from the two product statements: by the package's
`uniform_of_projection`, `main_of_parts` and `pointwise_of_tokens`. The step from `Mixing` to
`TokenMixing` is the one inside the package's `from_three_estimates`. -/
theorem uniform_of_products (hf : Niceness.Audit.Circle.ActualFar)
    (hm : Niceness.Audit.Circle.ActualMany) : UniformCount := by
  obtain ⟨p,h0,h1,hd,hmix,hext⟩ := three_estimates hf hm
  have ht : Niceness.Audit.Joint.TokenMixing p := by
    intro δ hδ
    obtain ⟨B,hB⟩ := hmix δ hδ
    exact ⟨B,fun b hfam hb n hn =>
      ⟨Niceness.Audit.Joint.has_room h0.le h1 hfam hn,hB b hfam hb n hn⟩⟩
  exact Niceness.Audit.Joint.uniform_of_projection p hd
    (Niceness.Audit.Joint.main_of_parts p (Niceness.Audit.Joint.pointwise_of_tokens p ht) hext)

end N4

#print axioms N4.three_estimates
#print axioms N4.main_of_products
#print axioms N4.uniform_of_products
