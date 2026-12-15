import C6K2.Core2
/-! conj6k2 (k = 26 leg): the final check `fin` (Core2.lean) split into three kernel equations (core only).
At k = 26 one declaration evaluating all of `fin` would need about 10–12 GiB (NOTES.md), so the kernel checks
`finA` (the length and root-bound conjuncts, which do not involve the network output), `sorted2` and the count
separately, and `fin_of_parts` puts them back together. `finA` is the first six conjuncts of `fin` verbatim, so
`fin k l2 l3 n y` is by definition `(finA k l2 l3 n && sorted2 k (k+1) y) && decide (3 * 2^k ≤ 4 * changes2 …)`;
the lemma is proved for all inputs and evaluates nothing. -/

namespace C6K2

/-- The first six conjuncts of `fin`, verbatim. -/
def finA (k l2 l3 n : Nat) : Bool :=
  l2 + l3 == 2^k &&
  n < 1 <<< (k * ((2^k - 2) / 5 + 1)) &&
  1 <<< (k * (l2 - 1)) ≤ n * n && n * n < 1 <<< (k * l2) &&
  1 <<< (k * (l3 - 1)) ≤ n * n * n && n * n * n < 1 <<< (k * l3)

/-- Glue: the three separately checked parts give `fin`. -/
theorem fin_of_parts {k l2 l3 n y : Nat} (ha : finA k l2 l3 n = true) (hs : sorted2 k (k+1) y = true)
    (hc : 3 * 2^k ≤ 4 * changes2 k (k+1) y) : fin k l2 l3 n y = true := by
  have hc' : decide (3 * 2^k ≤ 4 * changes2 k (k+1) y) = true := decide_eq_true hc
  show ((finA k l2 l3 n && sorted2 k (k+1) y) && decide (3 * 2^k ≤ 4 * changes2 k (k+1) y)) = true
  rw [ha, hs, hc']
  rfl

end C6K2
