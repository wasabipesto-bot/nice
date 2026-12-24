import N4.Rate
import PairedChoice
import TwoWindows

/-!
# N4, part 8: everything from the strip estimate of the package

The package's last reduction (`Niceness.Audit.of_strips`, module `OnlyStrips`) derives `conj1` from
one statement, the strip estimate, which its module `Joined` then proves
(`Niceness.Audit.StripLayout.strips`). Here the same reduction is made for the statements of
`N4.Main` and `N4.Rate`:

* the far product statement is the package's `Niceness.Audit.Core.actual_far` (module `MiddleFar`);
* the many-small product statement is the package's `Niceness.Audit.Many.actual_many_localized`
  (module `ManyLocalized`) applied to its `UpperLayout.upper_estimate`, its `PairedLayout.paired`
  and the strip estimate: the same ingredients, in the same order, as in its `of_strips`,
  `of_two_windows` and `of_many`. The package does not state `ActualMany` as a theorem of its own.

The strip estimate is the only hypothesis left; `N4.Final` supplies it. Nothing of the package is
changed.
-/

noncomputable section
namespace N4
open Filter Niceness Niceness.Audit
open scoped Topology

section
variable (strips : ∀ x, 0 < x → x < 1 → ∀ r,
  Niceness.Audit.Many.LocalizedStep (Niceness.Audit.Many.middle x)
    (Niceness.Audit.Many.middle (Niceness.Audit.stripNext x)) r)
include strips

/-- The many-small product statement of the package, from its strip estimate. -/
theorem actual_many_of_strips : Niceness.Audit.Circle.ActualMany :=
  Niceness.Audit.Many.actual_many_localized (a := Niceness.Audit.PairedLayout.radius)
    (by unfold Niceness.Audit.PairedLayout.radius; norm_num)
    (by unfold Niceness.Audit.PairedLayout.radius; norm_num)
    Niceness.Audit.UpperLayout.upper_estimate Niceness.Audit.PairedLayout.paired strips

/-- Conjecture 1 of the package, with the limit `4` of the observed ratio along the family. -/
theorem conj1_and_ratio_of_strips :
    Niceness.conj1 ∧ Tendsto observedRatio (atTop ⊓ 𝓟 powTwoFamily) (𝓝 4) :=
  main_of_products Niceness.Audit.Core.actual_far (actual_many_of_strips strips)

/-- The uniform count of the package. -/
theorem uniform_count_of_strips : UniformCount :=
  uniform_of_products Niceness.Audit.Core.actual_far (actual_many_of_strips strips)

/-- The uniform count with a rate: for every large base `b` of the family, the two relative
errors of `UniformCount` are at most `1000000000003 * ε` for an `ε` with `ε^9 ≤ 4^9 / b`, that
is, at most `(4 * 10^12 + 12) * b^(-1/9)`. -/
theorem count_rate_of_strips :
    ∃ B : ℕ, ∀ b ∈ powTwoFamily, B ≤ b → ∃ ε : ℝ, 0 < ε ∧ ε^9 * (b:ℝ) ≤ 262144 ∧
      |((niceList b).length : ℝ) - mainTerm b| ≤ 1000000000003 * ε * mainTerm b ∧
      ∀ p ∈ swaps b, |4 * (profileCount b p.1 p.2 : ℝ) - mainTerm b| ≤
        1000000000003 * ε * mainTerm b :=
  count_rate_of_products Niceness.Audit.Core.actual_far (actual_many_of_strips strips)

end

end N4

#print axioms N4.actual_many_of_strips
#print axioms N4.conj1_and_ratio_of_strips
#print axioms N4.uniform_count_of_strips
#print axioms N4.count_rate_of_strips

/-! The types are the package's (every constant by its full name; the same checks as in
`N4.Check`, here still with the strip estimate as a hypothesis). -/

section
open Filter
open scoped Topology
variable (strips : ∀ x, 0 < x → x < 1 → ∀ r,
  Niceness.Audit.Many.LocalizedStep (Niceness.Audit.Many.middle x)
    (Niceness.Audit.Many.middle (Niceness.Audit.stripNext x)) r)
include strips

example : Niceness.Audit.UniformCount := N4.uniform_count_of_strips strips

example : Niceness.conj1 ∧
    Tendsto Niceness.Audit.observedRatio (atTop ⊓ 𝓟 Niceness.powTwoFamily) (𝓝 4) :=
  N4.conj1_and_ratio_of_strips strips

example (p : Niceness.Audit.Joint.Params) (h0 : 0 ≤ p.η) (h1 : p.η ≤ 1/20)
    (hd : Niceness.Audit.Joint.Discrepancy p) (hm : Niceness.Audit.Joint.Mixing p)
    (he : Niceness.Audit.Joint.ExteriorEstimate p) :
    Niceness.Audit.Joint.from_three_estimates p h0 h1 hd hm he =
      N4.conj1_and_ratio_of_strips strips :=
  rfl

/-- The package's own reduction has the same hypothesis and gives the first component. -/
example : Niceness.Audit.of_two_windows (a := Niceness.Audit.PairedLayout.radius)
    (by unfold Niceness.Audit.PairedLayout.radius; norm_num)
    (by unfold Niceness.Audit.PairedLayout.radius; norm_num)
    Niceness.Audit.PairedLayout.paired strips = (N4.conj1_and_ratio_of_strips strips).1 :=
  rfl

end
