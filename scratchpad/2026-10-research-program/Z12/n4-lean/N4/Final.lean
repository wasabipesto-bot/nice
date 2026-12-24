import N4.OfStrips
import Joined

/-!
# N4, part 9: the final statements, without hypotheses

`N4.OfStrips` derives everything from the strip estimate of the package. The package proves the
strip estimate in its module `Joined` (`Niceness.Audit.StripLayout.strips`) and applies its own
reduction to it (`Niceness.conjecture_one = Audit.of_strips Audit.StripLayout.strips`). The same
application is made here.

The statements of `conj1_and_ratio` and `uniform_count` are the package's: the conclusion of
`Niceness.Audit.Joint.from_three_estimates` (module `Bands`) and the definition
`Niceness.Audit.UniformCount` (module `Consequences`). Nothing of the package is changed.
-/

noncomputable section
namespace N4
open Filter Niceness Niceness.Audit
open scoped Topology

/-- The many-small product statement of the package. -/
theorem actual_many : Niceness.Audit.Circle.ActualMany :=
  actual_many_of_strips Niceness.Audit.StripLayout.strips

/-- Conjecture 1 of the package, with the limit `4` of the observed ratio along the family. -/
theorem conj1_and_ratio :
    Niceness.conj1 ∧ Tendsto observedRatio (atTop ⊓ 𝓟 powTwoFamily) (𝓝 4) :=
  conj1_and_ratio_of_strips Niceness.Audit.StripLayout.strips

/-- The uniform count of the package: the number of nice numbers and four times every swap
profile count are within any fixed relative error of the main term, for large bases of the
family. -/
theorem uniform_count : UniformCount :=
  uniform_count_of_strips Niceness.Audit.StripLayout.strips

/-- The uniform count with a rate: for every large base `b` of the family, the two relative
errors of `UniformCount` are at most `1000000000003 * ε` for an `ε` with `ε^9 ≤ 4^9 / b`, that
is, at most `(4 * 10^12 + 12) * b^(-1/9)`. -/
theorem count_rate :
    ∃ B : ℕ, ∀ b ∈ powTwoFamily, B ≤ b → ∃ ε : ℝ, 0 < ε ∧ ε^9 * (b:ℝ) ≤ 262144 ∧
      |((niceList b).length : ℝ) - mainTerm b| ≤ 1000000000003 * ε * mainTerm b ∧
      ∀ p ∈ swaps b, |4 * (profileCount b p.1 p.2 : ℝ) - mainTerm b| ≤
        1000000000003 * ε * mainTerm b :=
  count_rate_of_strips Niceness.Audit.StripLayout.strips

end N4
