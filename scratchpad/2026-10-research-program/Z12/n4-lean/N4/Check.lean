import N4.Final

/-!
# N4: check file

1. The axioms of every stated result of the `N4` modules (expected: `propext`, `Classical.choice`,
   `Quot.sound` and nothing else).
2. For each final theorem, an `example` whose type is written with the package's own constants,
   by their full names: the type of the `N4` theorem is the package's statement and not a
   look-alike defined here. The `N4` modules define only `N4.Kr`, `N4.etaR` and `N4.HighLawR`;
   none of them occurs in a final statement.
3. The package's definitions, printed, so that the log shows what the names stand for.
-/

open Filter
open scoped Topology

/-! ## 1. Axioms -/

#print axioms N4.ready_rate
#print axioms N4.bad_heads_rate
#print axioms N4.head_band_rate
#print axioms N4.high_law_rate
#print axioms N4.exterior_rate
#print axioms N4.etaR_pow_nine
#print axioms N4.exterior_estimate
#print axioms N4.three_estimates
#print axioms N4.main_of_products
#print axioms N4.uniform_of_products
#print axioms N4.exterior_rate_base
#print axioms N4.token_scale
#print axioms N4.count_rate_of_products
#print axioms N4.actual_many_of_strips
#print axioms N4.conj1_and_ratio_of_strips
#print axioms N4.uniform_count_of_strips
#print axioms N4.count_rate_of_strips
#print axioms N4.actual_many
#print axioms N4.conj1_and_ratio
#print axioms N4.uniform_count
#print axioms N4.count_rate

/-! ## 2. The types are the package's -/

/-- The exterior estimate, as the package defines it (`Assembly`). -/
example (p : Niceness.Audit.Joint.Params) (h₀ : 0 < p.η) (h₁ : p.η ≤ 1/20) :
    Niceness.Audit.Joint.ExteriorEstimate p :=
  N4.exterior_estimate h₀ h₁

/-- It is accepted by the package's `from_three_estimates` as its third hypothesis. -/
example (p : Niceness.Audit.Joint.Params) (h₀ : 0 < p.η) (h₁ : p.η ≤ 1/20)
    (hd : Niceness.Audit.Joint.Discrepancy p) (hm : Niceness.Audit.Joint.Mixing p) :
    Niceness.conj1 ∧
      Tendsto Niceness.Audit.observedRatio (atTop ⊓ 𝓟 Niceness.powTwoFamily) (𝓝 4) :=
  Niceness.Audit.Joint.from_three_estimates p h₀.le h₁ hd hm (N4.exterior_estimate h₀ h₁)

/-- The uniform count, as the package defines it (`Consequences`). -/
example : Niceness.Audit.UniformCount := N4.uniform_count

/-- Conjecture 1 with the limit of the ratio, in the package's constants. -/
example : Niceness.conj1 ∧
    Tendsto Niceness.Audit.observedRatio (atTop ⊓ 𝓟 Niceness.powTwoFamily) (𝓝 4) :=
  N4.conj1_and_ratio

/-- The same type is the conclusion of the package's own `from_three_estimates`: the two proofs
are compared, which type-checks only if their types agree. -/
example (p : Niceness.Audit.Joint.Params) (h0 : 0 ≤ p.η) (h1 : p.η ≤ 1/20)
    (hd : Niceness.Audit.Joint.Discrepancy p) (hm : Niceness.Audit.Joint.Mixing p)
    (he : Niceness.Audit.Joint.ExteriorEstimate p) :
    Niceness.Audit.Joint.from_three_estimates p h0 h1 hd hm he = N4.conj1_and_ratio :=
  rfl

/-- Conjecture 1, as the package states it (`NicenessConjectures/Statements`). -/
example : Niceness.conj1 := N4.conj1_and_ratio.1

/-- The same type as the package's own final theorem. -/
example : Niceness.conjecture_one = N4.conj1_and_ratio.1 := rfl

/-- The two product statements, as the package defines them (`Circle`). -/
example : Niceness.Audit.Circle.ActualMany := N4.actual_many
example : Niceness.Audit.Circle.ActualFar := Niceness.Audit.Core.actual_far

/-! ## 3. The package's definitions -/

#print Niceness.conj1
#print Niceness.powTwoFamily
#print Niceness.Audit.observedRatio
#print Niceness.Audit.UniformCount
#print Niceness.Audit.Joint.ExteriorEstimate
#print Niceness.Audit.Joint.Mixing
#print Niceness.Audit.Joint.Discrepancy
#check @Niceness.Audit.Joint.from_three_estimates
#check @N4.exterior_estimate
#check @N4.exterior_rate
#check @N4.exterior_rate_base
#check @N4.conj1_and_ratio
#check @N4.uniform_count
#check @N4.count_rate
