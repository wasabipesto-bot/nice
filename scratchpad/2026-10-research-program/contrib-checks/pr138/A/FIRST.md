# PR 138, referee A: first notes (written after reading the statements, before the proofs)

## Statements in my words

Given the six field types (`c12_64`, `c12_65b`, `c12_67`, `c12_68`, `c12_69`, `c12_63i`, packed as
`Lumen.Dyadic.Given`):

- `c12_46r`: for all naturals i, j with i ≥ 3, j ≥ 3, 16,000,000 < m := 2^i·3^j < 10^16, and (i ≤ 10 or m < 10^9),
  the base m + 1 has no nice number whose digits form two runs (`NoTwoRun (m+1)`). The contributed theorem
  actually drops the disjunct: it is `c12_46` (all 591 such (i, j)) with an unused hypothesis.
- `c12_45r`: for all i, j with 3 ≤ i ≤ 10, j ≥ 3 and m ≥ 10^16, `NoTwoRun (m+1)`. Infinite in j for each of
  eight i: needs an argument uniform in j.

## What would refute it

- A pair (i, j) in range and a nice two-run number in base m + 1 (impossible to test directly at this size).
- In the Lean route: a long digit x not of the form (m/6)·r + d with d ∈ offsets i (the reduction misses a class
  of ElevenT ++ ResidT); a digit (m, x) in the finite range for which the ledger has no valid certificate (then
  the file would not compile); a j at i ≤ 10 for which the six-pair argument's numeric margins fail (small j
  near the 10^16 threshold, i = 3 with gap 2D).

## Small exact cases

- Recompute the candidate digit set per base (24 or 36) and the count of in-range digits (claimed 14,400 over 591
  bases; 4,872 over the 194 required bases).
- Label collisions by my own exact code (labels from `Lumen.Wall.digit`, i.e. ⌊(m+1)·X·(m²k(k−1)+2mk+2)/(2m³)⌋
  mod (m+1)), for both ends, at all 591 bases, and for (i, j) with 3 ≤ i ≤ 10 just above 10^16.
- The reduction: which triples of ElevenT ++ ResidT survive at m = 2^i·3^j (g ∉ {3, 7}; g = 8 only at i = 3).

## Where I expect weakness

- The finite ledger is generated, not committed: whatever compiles depends on a generator that I may not run.
- The uniform-in-j argument: the inequalities .199m ≤ |v|hk ≤ .201m and 10(k+g+5) ≤ m at the smallest m ≥ 10^16
  and the largest gap g = 2D (H = 9·2^(i−1)); the claim .76 + .21 < 1.
- Field strength: `c12_69` is used only below 10^9 and `c12_63i` only from 10^9; `from_table` must route each.
