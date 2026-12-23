import R9Defs
import Shifts

/-!
# Round 9, follow-on (builder N): `c12_65o` narrowed to `m < 10⁹` by `c12_62`

The package's field `c12_65o : Lumen.UnitPairs.Ordinary` says: for `16·10⁶ ≤ m`, a unit `x` (`1 ≤ x < m`,
`gcd(x, m) = 1`) with `Z ∈ {±1, ±2}`, `H_Z ≤ 100` (`|Z| = 1`) or `≤ 64` (`|Z| = 2`) is not long. For `m ≥ 10⁹`
this is an instance of `c12_62` (`Field62`: every unit with `m ≥ 10⁹` is not long), whatever `Z` and `H_Z` are.
So `Ordinary` follows from `Field62` and the same statement restricted to `16·10⁶ ≤ m < 10⁹`
(`Field65oSmall`). The split is total at the boundary: `m = 10⁹` belongs to `Field62`.
This NARROWS the hypothesis `c12_65o`; it does not discharge it.
-/

namespace F12S.R9

open F12S

/-- `c12_65o` (`Lumen.UnitPairs.Ordinary`) restricted to `m < 10⁹` -/
def Field65oSmall : Prop :=
  ∀ m x (Z : ℤ), 16000000 ≤ m → m < 10 ^ 9 → 1 ≤ x → x < m → Nat.Coprime x m →
    Z ∈ ([1, -1, 2, -2] : List ℤ) →
    ((Z.natAbs = 1 ∧ HZ m x Z ≤ 100) ∨ (Z.natAbs = 2 ∧ HZ m x Z ≤ 64)) →
    ¬ Long (m + 1) x

/-- the package's `c12_65o` from `c12_62` and its part below `10⁹` -/
theorem c12_65o_of_small (h62 : Field62) (hs : Field65oSmall) : Lumen.UnitPairs.Ordinary := by
  intro m x Z hm hx hx' hc hz ha
  by_cases hb : m < 10 ^ 9
  · exact hs m x Z hm hb hx hx' hc hz ha
  · exact h62 m x (Nat.le_of_not_lt hb) hx hx' hc

/-- nothing is strengthened: `Ordinary` gives `Field65oSmall` -/
theorem small_of_c12_65o (h : Lumen.UnitPairs.Ordinary) : Field65oSmall :=
  fun m x Z hm _ hx hx' hc hz ha => h m x Z hm hx hx' hc hz ha

end F12S.R9
