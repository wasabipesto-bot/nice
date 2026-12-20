# PR 136 (seven-row), referee A: statement before the proof

Statement (`Lumen.Seven.c12_58`): for every structure `I : Lumen.Dyadic.Given` (the six types c12_64, c12_65b,
c12_67, c12_68, c12_69, c12_63i, as in `F12S.Remaining9`), for every natural i with 22 ≤ i ≤ 43, and every n,
n is not a two-run nice number in base b = 7·2^i + 1 (`F12S.NoTwoRun (7*2^i+1)`). The intermediate
`no_long`: for every x with x ≤ m = 7·2^i, neither end of x (J or K, as defined in F12S.Defs) reaches ⌈m/10⌉.

Must be checked: the type, after supplying the six projections of `R : F12S.Remaining9`, is syntactically
(up to defeq) `∀ i, 22 ≤ i → i ≤ 43 → NoTwoRun (7 * 2 ^ i + 1)`, the field `c12_58`.

What would refute it: one x in (0, m), m = 7·2^i, with J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉ (via the F12S definitions),
not excluded by the six fields — in Lean terms, only an unsound or missing case could make it pass; the Lean
kernel is the judge, so the risks are (a) the Lean files do not compile against our package unmodified, (b) the
theorem's hypotheses are not exactly the six fields (a strengthened `Given`), (c) an axiom or `native_decide`,
(d) the cone uses `c12_58` itself, `c12_55s`, `c12_55f`, `In55`, `c12_70_holds`, or the conclusion of PR 134.

Small exact cases: the exponents 22 and 43 (both boundaries); for each i the digits from the g = 4 lifts
x = j·2^(i−1) + 2s, 0 ≤ j ≤ 14, and the g = 7 root w; recount 308 = 22 × 14 = 22 × 2 signs × 7 digits?

Expected weakness: the coverage lemma (a digit class left unlisted, e.g. g = 4 with (1,24) or g = 7 sign cases,
or j at the edges 0/14 where x is outside (0, m)); the cost of `decide +kernel` on the generated ledger.
