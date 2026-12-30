# Check B of pull request 258 (`contrib/lumen/indexed-tests/`, claim 257, target B step (1))

Referee B: rebuilt the family from the recorded text, evaluated both sides exactly on small cases, ran mutants.
Lean not compiled by me; the Lean sources were read as statements. Before reading the contribution beyond its
statement I wrote `B/FIRST.md`; everything it predicted is borne out (below), including the one difference.

## Verdicts first

- **No error, no gap, no counterexample, no hypothesis that nothing satisfies.** The family's values (bins at every
  deadline, both word ranges, an extra, vacant padding) equal the direct counts on every case reached: 117,352 bin
  and 173,000 word identities in the twelve small cases alone, more at (5, 2, 4) and (59, 2, 3), 0 failures (section (i)).
- **`balance`: holds on every case reached** (24,844 bin lines of `Fine.Balanced` read off at D = D_j, 0 failures).
- **`word_tests`: holds on every case reached** (519,000 queries of `Avoid.WordTests`, residues up to three times
  the modulus, empty classes included, 0 failures).
- **`inputs`: holds on every case reached** (`ChargeBound` with 1 for bins and ordinary classes, 4 for narrow classes
  under `Windows`; `distinct`; `aligned`; arity).
- **`indexed_four`: holds on every case reached.** It is `Absolute.four` of C4.62 with every per-test and fine-branch
  hypothesis discharged; I checked the discharge (every hypothesis of the fine package on a witness in the fine
  branch, and the integer implications on a grid), not the three estimates themselves, which are C4.62's and were
  measured there.
- **One difference from the record's written text** (not a defect of any Lean statement): the word tests carry the
  ORDINARY centre λ_j^n, as C4.36 §5 and `Avoid.WordTests` (C4.57) have it, not the centre w·λ_j^n with w the mass
  after the repeats are discarded that C4.44 §2 writes for every test ("for total test mass w"). The repeat loss
  1 − w is therefore part of δ_j and of D_j, a standing deviation of order n²/(2p) at small depth (section (c),
  (g)); with C4.44's centre `word_tests` would be false. Two small slips of wording in the notes (section (j)).
- Mutants: four of five fail (renormalised denominator; ordinary centre for an early-deadline bin; zero left out of
  the zero bin, two variants; regime chosen without the extras). The narrow mass coefficient one in place of four
  cannot fail on any case reached (largest narrow ratio 0.984 under `Windows`; section (i)).

## (a) Statement audit: the record's family and the Lean objects

The record's family (C4.44 §3 with C4.36 §4, in C4.48's `Family.Slot`), as I wrote it in `FIRST.md`:

| Record | Tests | Deadlines | Centre | Count | Lean |
|---|---|---|---|---|---|
| bins (C4.44 §3, C4.36 §4.1) | c mod R, one coordinate, p letters at 1/p, zero included | t ∈ [0, s] | w·λ_min(j,t), w = 1 | R(s+1) | `bin` = `uniform (binSet c) ⊤ id t true` |
| ordinary classes (§4.2) | C mod R^n, words < b^n, n digits from the units, repeats at 0, 1/#W | all s | λ_j^n | R^n | `word p R n 1 C s` |
| narrow classes (§4.3) | C mod R^(n+1), the same | all s | λ_j^n | R^(n+1) | `word p R n R C s` |
| extras (C4.44 §3) | length ≤ 3, ≤ C/p per letter, distinct tuples | any in [0, s] | weighted | ≤ b^40 | `extra a`, hypothesis `Ready`; `vacant` for padding |
| signs | ± on every test | | | × 2 | the Bool of `Family.Slot`, once |

Slot count: 2(R(s + 1) + R^n + R^(n+1) + b^40), exactly C4.48's `count`; the record's count is at most this (C4.36:
R + R^n + R^(n+1); C4.44 adds deadlines and at most b^40 extras); unused extra slots are padded with `vacant`
(value, centre and δ zero: D_j unchanged; two unit exponentials each in a signed exponential sum, as the notes say).
The sign sits only in the `Bool` of `Slot` and in `discrepancy` = max over slots of sign·δ; `bound_iff` makes this the
largest |δ| (my programs assert the equality on every row); `attained` gives a maximising slot; the family itself has
no sign (rule of issue 257 met).

Module by module (29 theorems, the notes' count): `item`, `weight` (1/#S on kept atoms, 0 otherwise), `expand`,
`fraction`, `mass`, `subprob`, `uniform` (one deadline for all coordinates; the denominator is the population size),
`read_value` (value at depth j = #{kept x, every letter fresh at 2·min(j, deadline)}/#S), `distinct`, `compare`,
`counted` (a fibre count bound c·#S/p gives `ChargeBound c`); `bin`, `bin_value` (= #spare(d, 2·min(j,t), c)/p),
`bin_center` (= λ_min(j,t)), `bin_mass` (M = 1), `bin_distinct`; `letters` (digit q from the units), `word`,
`word_value` (j ≤ s: = #good/#W with `Completions.good` over `Avoid.alphabet d (2j)`), `word_center` (λ_j^n, by
`rfl`), `word_distinct`, `word_mass` (`Narrow.Tests` c gives `ChargeBound` c), `reduce`; `Index`, `Extras`,
`family`, `discrepancy`, `bound_iff`, `attained`, `balance`, `coverage`, `word_tests`; `Ready` (charge, arity ≤ n,
`Tuple.distinct`, `Tuple.aligned` at i), `word_ready`, `inputs`, `vacant`, `vacant_dev`, `vacant_ready`; `radix`,
`depth`, `indexed_four`. Each matches the notes' sentence; the scan of the brief's rule 5 over the six files found
nothing (no `sorry`, `axiom`, `native_decide`, `#eval`, `IO`, `macro`, …).

## (b) The bins

Value at depth j = (p − [c = 0] − k_c(min(j,t)))/p, exactly `#spare/p` (identity on 117,352 bin rows). Centre
w·λ_min(j,t) with w = 1 because the zero letter keeps its weight 1/p; this is the record's test: C4.36 §4 "each bin,
sampled uniformly among its p letters", §5 "the initial deletion of zero gives only an O(1/p) error"; C4.44 "with its
uniform one-letter law", "S_0 omits zero". The zero bin therefore sits 1/p below its centre at j = 0 (and stays at
−1/p for ever at deadline 0), so D_j ≥ 1/p always when a deadline-0 bin is in the family: harmless (D_j enters as
D_j + 1/p). Deadline zero: value (p − [c = 0])/p against centre 1 for every j (measured: −1/3 and 0 at p = 3, R = 2
on all 120 ordered histories). A bin frozen at t < j with an ORDINARY centre λ_j would show a spurious deviation
(λ_t − λ_j)·(value): 1/3 at p = 3, R = 2, j = 1 (reproduced), and would violate `aligned` (mutant 2 below).

## (c) The word tests

Classes: residues modulo R^n (E = 1) and R^(n+1) (E = R) on 0 ≤ x < b^n, digits from the units, zero kept as a
digit. Repeated words have weight zero and the denominator stays #W: this is C4.44's "repeats discarded without
renormalizing", and it is what `Avoid.WordTests` asks (the compile report of 29g prints it: #filter good W / #W against
u^n, real division, an empty W giving 0); renormalising is mutant 1 and fails. **The centre.** λ_j^n without the
mass w. So δ_j of a word test = Pr(distinct and in S_j) − λ_j^n contains the repeat loss. At j = 0 the class whose n
digits all lie in bin 0 has value (p − 1)_n/p^n against 1: D_0 ≥ 1 − (p − 1)_n/p^n ≈ n(n + 1)/(2p). This is inside D
(it is a deviation of a family test, not an extra term), and it is the convention C4.57 and C4.61 use; under C4.44's
written centre w·λ^n it would not be in D and `word_tests` would fail. The fine branch at j = 0 therefore needs
1 − (p − 1)_n/p^n < 1/10: p ≥ 59 at n = 3 (the contributed example sits exactly there), p ≥ 3,041,255 at n = 800,
p ≥ 6,054,685 at n = 1129 (`B/sizes_out.txt`, floating point); at depth j the term is scaled by about λ_j^n.
`reduce`/`coverage`: queries C up to three times the modulus agree with their representative (519,000 queries).
R = 1: both ranges are one class (the whole of 0 ≤ x < p^n), present twice; checked at (3, 1, 1), (5, 1, 2).
Empty narrow classes (p = 2, R = 3, n = 1: residues 6, 7, 8 mod 9): value 0 = 0/0 in both, 120 rows; `Windows`
excludes them (`Narrow.nonempty_narrow` in `word_ready`), and fails there.

## (d) The extras

`Ready` field by field against `Absolute.four` (C4.62, compile report 29i) and `Tuple.uniform_drift` (29h):
`charge` = `ChargeBound z M`; `size` = arity ≤ n; `separate` = `Tuple.distinct`; `deadlines` = `Tuple.aligned z i` with
i = r + k + n. These are exactly the per-test hypotheses of `four` and of its fine package; nothing is missing
(`Test.sub`, weights of sum ≤ 1, is in the structure). `Tuple.aligned`: an ordinary-centred test has every deadline
> i; weighted centres are unrestricted. The record's extras (length ≤ 3, ordered distinct tuples, mass ≤ C/p on a
letter per coordinate, weighted centre since C4.44 gives every test the centre w·∏λ_min) satisfy `Ready` with
M = max(4, C) and n ≥ 3; `aligned` is vacuous for them. The pair law of the notes (30 atoms (y, y + 1), deadlines
(2, 11)) is `Ready` with M = 4 at p = 59: marginal 1/30 ≤ 4/59, injective, arity 2 (checked). `extra` arbitrary:
D_j is the maximum over the extras too, so one admissible extra can move D_j across 1/10: reproduced exactly, D_j =
318703183/7030123170 ≈ 0.0453 with vacant extras and 29743/104430 ≈ 0.2848 with the pair law (value 17/30 against
2964/3481). The theorem stays true (coarse branch); the fine branch is reached only when every extra is itself
within D_j.

## (e) The discharge (each derived by me)

- `balance`: from |δ_j| ≤ D_j ≤ D on the bin (c, s) with j ≤ s: |#spare(2j, c)/p − λ_j| ≤ D, the `bins` field.
  `lo` from `depth` (3/4 ≤ 1 − 2j/b ⇔ 8j ≤ b); `hi` automatic; `error` (D ≤ 1/10), `budget` (20·2(n + 1) ≤ 3p, i.e.
  40(n + 1) ≤ 3p) and `start` (legality) are hypotheses. Legality here is Lean's `legal`: distinct and nonzero; the cap
  is the separate `under`.
- `word_tests`: for E ∈ {1, R} and any C, `coverage` finds the slot of C mod R^n·E; `word_value`, `word_center`.
  No use of legality or of D ≤ 1/10 (correct: the identity is unconditional for j ≤ s).
- `counted`/`word_mass`: coefficient 1 for ordinary classes (`ordinary_tests`, each digit takes each letter of its
  bin exactly p^(n−1) times in a class of p^n), 4 for narrow ones (`narrow_tests` under `Windows`, C4.50); hence
  M ≥ 4. Measured maxima of p·#{kept words with a given letter at a position}/#W: ordinary 71/125 and 58/59; narrow
  5/8 and 101008/102689 at (5, 2, 4) and (59, 2, 3); see mutant 4 for the narrow ratio above 1.
- `radix`: 2·R^(n+1) ≤ (pR)^n (first window inequality) gives 2R ≤ p^n after cancelling R^n, so R ≤ p^n.
- 3(⌊p/2⌋ + 2(n + 1)) ≤ 2p from 40(n + 1) ≤ 3p: 6(n + 1) ≤ 0.45p and 3⌊p/2⌋ ≤ 1.5p.
- 2(i + 1) = 2j + 2(n + 1) ≤ b/4 + 3p/20 ≤ 0.4b from 8j ≤ b and the budget.
- Grid check of the last three, `depth` and `radix`: no failure (section (i)).

## (f) `indexed_four`

Hypotheses against `Absolute.four` (29i): `hk`, `hc`, `hd` (legal), `hs` (under) passed through; `hp` (the cap
inequality), `hw` (R ≤ p^n) and `hi` (2(i + 1) ≤ b) derived as in (e); `ChargeBound` from `inputs`; D := D_j. The
case split is `four`'s own: for D_j ≥ 1/10 nothing more; for D_j < 1/10 the fine package is supplied with
`⟨l, t, hw⟩`, `balance` (D = D_j, hD.le), `word_tests`, `h.size`, `h.separate`, `h.deadlines` and `bound_iff` on
the selected slot a.2, i.e. |δ_j| ≤ D_j for that very test. The sign a.1 is never used: Z is the unsigned change
of the underlying test and the conclusion bounds |Z|, so the sign changes nothing. Not assumed: `Balanced`,
`WordTests`, any bound on a deviation, D_j < 1/10, R ≤ p^n. Added against `four`: `Windows` (needed for the narrow
mass 4/p and for the fine branch anyway), n ≥ 1 (bins have arity 1), 40(n + 1) ≤ 3p, 8j ≤ b, i < s (word deadlines
s beyond the step), M ≥ 4, `Ready` for each extra. **Witness in the fine branch**: p = 59, R = 2, n = 3, s = 11,
r = 7, k = 0, m = 4, frozen letters 1, …, 14 (`Lower p R r` is `Fin (2r) → Letter p R`, so any letters form the path),
vacant extras, M = 4, (ℓ, t) = (1, 2): legal, at most 7 uses of a bin (cap 29), `Windows`, 160 ≤ 177, 56 ≤ 118,
10 < 11, D_j ≈ 0.0453 < 1/10, and every bin line and word query of the fine package holds at D_j (measured). The
second history 2, 4, …, 28 (D_j = 8/59) and the pair law are witnesses of the coarse branch.

## (g) Sizes

At n = 800 the budget gives p ≥ 10,680; the fine branch at small depth needs p ≥ 3,041,255 from the word tests alone
(section (c)). `fixed_windows` at (800, 8, 80) holds for R ≤ p^8 and `growing_windows` under R ≤ p^A at C4.37's
block lengths: cited from C4.50 (not recomputed). The constants of C4.62 are unchanged (G = C_800 ≈ 10^770.8,
C4.61/C4.62, not recomputed): the third estimate says more than E|Z| ≤ C/b only for D_j + 1/p below about 1/800 at
n = a = 800, and E|Z| ≤ C/b has content only for b > 10^767. No size a computation reaches gives content.

## (h) The rules of issue 257 (read with `gh issue view`, read only)

1. Existing signed slot indexing, no duplication of the sign: met (the sign is only in `Slot`).
2. Full denominator for word classes with repeats discarded: met (`uniform`; mutant 1 fails).
3. Zero deletion, empty surviving sets, residues outside the representative range, bins at early deadlines by exact
   small enumeration: met by the contributed `check.py` in part (see (j)) and here in full: zero in the zero bin,
   5,660 class rows without survivors, 120 empty classes, unreduced queries, all deadlines 0 ≤ t ≤ s.
4. Ordinary centres live through the step: met (`aligned` in `Ready`; words have deadline s > i).
5. Explicit hypotheses on arbitrary extras: met (`Ready`).
6. Stop or narrow on a failed identity, uncovered class, missing size assumption, incompatible deadline: none occurred.
7. No Taylor or transfer claim: met.

## (i) My programs (all exact fractions; `B/family_check.py`, outputs `B/out_main.txt`, `B/out_mut.txt`, `B/out_arith.txt`)

Written from the record: the family by atoms (bins: the p letters with zero; words: every x < b^n of the class, digits
from the units); the direct side from the definitions of `Fine.Balanced` (spare counts from the history) and
`Avoid.WordTests` (injective n-strings over S_j counted by residue, class sizes by formula). Cases (p, R, n): (3,1,1),
(3,2,1), (3,2,2), (5,1,2), (5,2,2), (2,3,1), (2,3,2), (7,2,2), (5,3,2), (7,3,2), (4,3,2), (5,2,3), all ORDERED
histories of 2 or 4 distinct nonzero letters, every depth j ≤ s; (5,2,4) on the 256 sorted even subsets; (59,2,3)
on the two frozen histories. 11,748 + 256 + 2 rows; no failure of any identity or read-off.

Mutants (each must fail; 10,244 rows over seven cases with i < s, against a control with no failure):

1. Denominator renormalised after the deletion of repeats: the read-off of `WordTests` at the mutant's own maximum
   fails on 8,908 rows; first at p = 3, R = 2, n = 2, empty history, j = 0 (mutant maximum 2/3, true 3/4). FAILS.
2. Ordinary centre λ_j for a bin with deadline t < j: the maximum changes on 2,292 rows (spurious deviations, 1/3 at
   p = 3, R = 2) and `Tuple.aligned` fails on 6,706 rows, so `inputs` fails for the mutant family. FAILS. (The read-off
   of `Balanced` cannot fail: the mutant only raises the maximum.)
3. Zero left out of the zero bin's coordinate: weight 1/p on p − 1 letters, weighted centre ((p − 1)/p)·λ: the
   `Balanced` read-off fails on 588 rows (first p = 3, R = 2, n = 2, letters 1, 2, 3, 4, j = 2: maximum 2/9 against
   the true 1/3). With weight 1/(p − 1) instead: 480 rows (first p = 5, R = 2, n = 2). FAILS.
4. Narrow mass coefficient one in place of four: CANNOT FAIL on any case reached. On all 15 cases where `Windows`
   holds (R = 2; p = 5 to 29 with n = 3, 4, and p = 59, n = 3) the largest p·#fibre/#W over kept narrow words is
   0.968 (p = 29) and 0.984 (p = 59), below one; ordinary at most 28/29 and 58/59. As I read the counts, the deleted
   repeats remove about 1/p of every fibre whenever n > R (two positions share an offset), more than the narrow excess
   at these sizes; `Windows` excludes every case with n ≤ R that I can reach. The Lean coefficient 4 is C4.50's.
5. Regime chosen without the extras: at p = 59, R = 2, n = 3, letters 1, …, 14, the maximum without extras is ≈ 0.0453
   < 1/10 while the pair extra has |δ_j| ≈ 0.2848, so the fine package instantiated there would need |δ_j| ≤ 0.0453
   for that slot: false. FAILS.

Arithmetic (e): 2,932,720 grid points (p < 400, R ≤ 5, 40(n + 1) ≤ 3p, 8j ≤ b): the cap inequality, 2(i + 1) ≤ b
and `depth` hold at every point; `radix`: 2,331 `Windows` cases with p, R < 40, n ≤ 4, none with R > p^n.

## (j) The contributed `check.py` (read, not run)

- Part 1 (p = 5, R = 2, n = 4): a real identity test of the word values (weighted kept words against injective
  strings over the alphabet) and of the coordinate masses. Vacuous pieces: the "unreduced query" assertion compares a
  Python range with itself modulo m and never queries the family; "changed by renormalising" equals pairs minus
  empty by construction (every class has a repeat, asserted), so 7,360 = 12,288 − 4,928 tests nothing. Reproduced:
  12,288 pairs, 4,928 without survivors, 7,360 changed.
- Part 2 (p = 3, R = 2): bins at deadlines 0 to 3 on 120 ordered histories (value against spare inside `bins`: a
  real identity). The printed "ordinary-centre error 1/3" is arithmetic on the last history's value (always 0), not
  an evaluation of a mutant family. Reproduced (120; −1/3; 0; 1/3 by my mutant family). The notes call these
  histories "legal": legal in Lean's sense (distinct, nonzero), not under the cap ⌊3/2⌋ = 1 (4 letters in 2 bins).
- Part 3 (p = 59): a real evaluation. Reproduced exactly: 318703183/7030123170 (narrow class 4) and 8/59 (bin 0,
  deadlines 7 to 11) with vacant extras; 29743/104430 and 7858/17405 with the pair law.

## (k) The record

**May state:** proved in Lean (Lean not compiled by me; the compile report `compile-2026-12-29j/REPORT.md`, present when these verdicts were written, has all six files at exit 0 with no warning, 28 theorems on the three standard axioms and `radix` on two, and prints `Ready`, `discrepancy`, `bound_iff`, `balance`, `word_tests`, `inputs`, `indexed_four` as I read them from the sources: no difference), namespace `Lumen.Indexed`: for positive coprime
p, R, b = pR, n ≥ 1, the family `family n s extra : Family.Tests p R n s` (bins at every deadline with zero kept and
weighted centre λ_min(j,t); ordinary and narrow word classes with repeats at weight zero, the denominator not
renormalised, ordinary centre λ_j^n; b^40 arbitrary extras) satisfies, with D_j the largest |δ_j| over all its tests
(extras included): D_j ≤ D ≤ 1/10, j ≤ s, a legal history, 40(n + 1) ≤ 3p and 8j ≤ b give `Fine.Balanced` at 2j
with u = λ_j; j ≤ s and D_j ≤ D give `Avoid.WordTests`; and (`indexed_four`) under k + n + 1 ≤ m, a legal frozen
history under the cap, `Windows p R n l t`, 40(n + 1) ≤ 3p, 8j ≤ b, i < s, M ≥ 4 and `Ready` at i for each extra,
every slot satisfies the three estimates of C4.62 with D = D_j and G = max(`Tuple.rateK n`, 10C), with no hypothesis
of `Balanced`, `WordTests` or D_j < 1/10. The word centre is C4.36's λ_j^n (the repeat loss is inside D_j), not
C4.44's w·λ_j^n.
**Must not state:** a typical or small size of D_j (nothing here bounds it; at n = 800 it is at least about 1/10 at
small depth unless p ≥ 3·10^6); the Taylor step; the bound on T; (6); the transfer estimate; the chain; content at
a reachable size; conjecture 4, which is OPEN (C4.55 is on paper, conditional, asymptotic, read here only).

## Rule slips of my own

- One Python call on ivory that edited my own script (a string replacement, under a second) ran without
  `timeout 20` and `nice -n 19`. Every other Python run on ivory (`B/sizes.py`) was under both.
- The text of issue 257 was read with `gh issue view` (read only), which the assignment neither names nor forbids.
- Nothing else that I know of: all enumeration ran on the M4 in my own folder, detached, one process at a time, each
  start after a busy count in a call of its own (0, then 1); one look at each marker; both runs ended (their PIDs are
  gone) and their outputs are copied here; the error files there are empty; nothing written under `/tmp`.
