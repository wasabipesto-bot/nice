# Assignments, 2026-12-29, tenth batch (pull requests 258, 260, 262; merged 23:42 UTC, public repository at `5de676c3`; written 23:46 UTC on 2026-12-29)

Brief: `contrib-checks/BRIEF-CHECK.md`. **These parts of `contrib-checks/ASSIGNMENTS-2026-12-29b.md` are in force
word for word: its opening paragraph (lines 3 to 18: machines and rules, through the section of
`ASSIGNMENTS-2026-12-26.md` it names), its paragraphs on formalisations, on the two referees' methods, on `FIRST.md`
and on the compile report (lines 23 to 47), its section "What is recorded" (lines 49 to 78) and its section
"Verdicts".** Read them first. Other referees share the M4 in this batch: the busy count decides, not this sentence.
The compile report of this batch is `contrib-checks/compile-2026-12-29j/REPORT.md`; if it exists when your verdicts
are written, compare it with your reading and say so; do not wait for it.

| Pull request | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|
| 258 | `indexed-tests` | `NOTES.md` (195), six Lean modules (434 lines: `UniformTest` 95, `BinTest` 52, `WordTest` 74, `IndexedFamily` 78, `SlotInputs` 67, `IndexedDrift` 68), `check.py` (144), `reproduce.sh` (94) | `contrib-checks/pr258/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr258-a/`, `-b/` |
| 260 | `masked-taylor` | `NOTES.md` (195), five Lean modules (323 lines: `ExpStep` 53, `MaskedMean` 68, `TaylorRate` 63, `OneSlot` 91, `RootBound` 48), `check.py` (131), `reproduce.sh` (90) | `contrib-checks/pr260/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr260-a/`, `-b/` |
| 262 | `signed-average` | `NOTES.md` (183), five Lean modules (336 lines: `RootAverage` 61, `SumSlots` 66, `SlotProof` 65, `DepthStep` 59, `Schedules` 85), `check.py` (126), `reproduce.sh` (116) | `contrib-checks/pr262/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr262-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written. **Treat
every claim as wrong until you have checked it.**

## What is recorded, in addition

The section "What is recorded, in addition" of `contrib-checks/ASSIGNMENTS-2026-12-29h.md` (its lines 21 to 45) is
in force (C4.57, C4.58, C4.55 and, through the section it names, C4.50 to C4.56). Recorded since (entries in
`EXPERIMENTS.md`, each refereed twice and compiled here): **C4.59** and **C4.60** (pull requests 252, 254; not used by
this batch); **C4.61** (pull request 250, `contrib/lumen/tuple-loss/`, namespace `Lumen.Tuple`: the tuple loss of the
last pair and `uniform_drift`, under `Balanced`, `WordTests` and `Windows` as hypotheses); **C4.62** (pull request
256, `contrib/lumen/absolute-drift/`, namespace `Lumen.Absolute`: `pointwise`, `absolute_mean`, `large_drift`,
`second_moment`, `earlier_block`, `four`, with `ChargeBound` and the constant G = max(`Tuple.rateK n`, 10C)). Read
the entries C4.61 and C4.62 before the Lean of this batch.

**The three pull requests of this batch are merged and NOT refereed and NOT recorded.** 258 and 260 each stand on
what is recorded (260 does not use 258). 262 imports `IndexedFamily` and `IndexedDrift` of 258 and `RootBound` of
260. Each referee has ONE pull request. A referee of 262 does not referee 258 or 260: they say exactly which statements
of them 262 uses, with which hypotheses, and which statements of 262 would stand if either were withdrawn. No referee
reads `contrib-checks/pr258/`, `pr260/` or `pr262/` of another pull request.

The open-items file (`OPEN.md`) lists under target B: step (1), the bound on T of C4.52, with the indexed test
family (claim 257: pull request 258), the Taylor step (claim 259: pull request 260) and the bound on T itself (claim
261: pull request 262, which also derives one step of (6), the first part of step (2)); claimed since and not part of
this batch: (7) and the passage from (6) to (8) (issue 263). Conjecture 4 is decided by nothing in this batch, and
the contributions say so.

## Pull request 258, `indexed-tests` (claim 257; target B step (1): the inputs of (4) from the indexed test family)

The notes claim, proved in Lean (29 theorems, namespace `Lumen.Indexed`): a function `family` of the type
`Family.Tests p R n s` of C4.48 holding (1) for every bin c modulo R and deadline 0 ≤ t ≤ s one test with a coordinate
of weight 1/p per letter of the bin, zero included, weighted centre λ_min(j,t); (2) for E = 1 and E = R and every
residue modulo R^n·E the word test on 0 ≤ x < b^n in that class (n digits from the units, deadlines s, words with a
repeated digit at weight zero, the others at weight 1/|W|, the denominator not renormalised), ordinary centre λ_j^n;
(3) b^40 further slots filled by an arbitrary function `extra`, each output `Ready` (mass at most M/p on each
letter of each coordinate, arity at most n, injective tuples on positive weight, `Tuple.aligned`), unused slots
`vacant`. With D_j the maximum of |δ_j| over ALL tests of the family, extras included (`discrepancy`, `bound_iff`,
`attained`): `balance` (D_j ≤ D ≤ 1/10 and j ≤ s give the bin inequalities of `Fine.Balanced`), `word_tests` (the
two word ranges give `Avoid.WordTests`), `counted`, `word_distinct`, `inputs`, `radix`, `depth`, and
`indexed_four`: for coprime positive p, R, n ≥ 1, a legal frozen history under the cap, 40(n + 1) ≤ 3p, 8j ≤ b,
i < s, `Narrow.Windows p R n l t` for some l, t, M ≥ 4 and `Ready` at step i for each extra, the three estimates of
C4.62 hold for every slot with D = D_j: |Z| ≤ 2a(M + 1)/p, E|Z| ≤ C/b, |E[JZ]| ≤ G(D_j + 1/p)/b, with no hypothesis
of `Balanced`, `WordTests`, a bound on a deviation or D_j < 1/10. Points:

- **(a) Statement audit.** Every definition and theorem of the six modules (`item`, `weight`, `expand`,
  `fraction`, `mass`, `subprob`, `uniform`, `read_value`, `distinct`, `compare`, `counted`; `bin`,
  `bin_value`, `bin_center`, `bin_mass`, `bin_distinct`; `letters`, `word`, `word_value`, `word_center`,
  `word_distinct`, `word_mass`, `reduce`; `Index`, `Extras`, `family`, `discrepancy`, `bound_iff`, `attained`,
  `balance`, `coverage`, `word_tests`; `Ready`, `word_ready`, `inputs`, `vacant`, `vacant_dev`,
  `vacant_ready`; `radix`, `depth`, `indexed_four`) beside the recorded sentences: the test family of C4.44 §3.1
  and §3.2 (`contrib/lumen/low-sampler/NOTES.md`), the tests of C4.36 §§4 to 5 (`contrib/lumen/offset-words/NOTES.md`)
  and `Family.Tests`, `Family.Slot` of C4.48. Write the record's family out (which tests, which deadlines, which
  centres, how many slots, where the sign sits) and say which Lean object carries which. The slot count
  2(R(s + 1) + R^n + R^(n+1) + b^40) against the record's count, padding included.
- **(b) The bins.** One coordinate of weight 1/p per letter of the bin, zero included: the value at depth j, the
  weighted centre λ_min(j,t); the zero bin (value (p − 1)/p against centre one from the start: is that the record's
  test, and what it does to D_j); deadline zero; a bin frozen before the block against an ordinary centre (the notes'
  example of a spurious deviation 1/3).
- **(c) The word tests.** The classes modulo R^n and R^(n+1) on 0 ≤ x < b^n; digits from the units; repeats at weight
  zero with the denominator |W| kept: is that the convention of C4.44 ("repeats discarded") and of
  `Avoid.WordTests` as C4.57 and C4.61 use it (print its definition); the centre λ_j^n against a value that loses the
  repeated words (how large is that loss, and is it inside D or a standing deviation); `reduce` and `coverage` for
  queries outside the representative range; R = 1.
- **(d) The extras.** `Ready` field by field against what `Absolute.four` and `Tuple.uniform_drift` assume of a
  test; `Tuple.aligned` (every deadline of an ordinary-centred test beyond i); do the extra tests of C4.44 §3 (the
  record's, of length at most three) satisfy `Ready` with M = 4 and n ≥ 3, with which centre; what `extra` being
  arbitrary means for D_j (the notes' example where one admissible extra raises D_j from about 0.045 to 0.285).
- **(e) The discharge.** `balance`: which inequalities of `Fine.Balanced` it gives and which stay hypotheses
  (legality, the budget 2(n + 1), 3/4 ≤ u from 8j ≤ b); `word_tests`; `counted` and the coefficients one (ordinary)
  and four (narrow) behind M ≥ 4; `radix` (R ≤ p^n from the first window inequality); 3(⌊p/2⌋ + 2(n + 1)) ≤ 2p from
  40(n + 1) ≤ 3p; 2(i + 1) ≤ b from 8j ≤ b and the budget. Each derived by you.
- **(f) `indexed_four`.** Its hypotheses one by one against those of `Absolute.four` as C4.62 records them; the case
  split at D_j < 1/10; that the fine branch is instantiated at D = D_j with |δ_j| ≤ D_j for the selected slot; that
  the sign of the slot changes nothing; what is NOT assumed. Is there a history and a family satisfying every
  hypothesis (a witness), and one in the fine branch.
- **(g) Sizes.** At n = 800: the budget's p ≥ 10,680; `fixed_windows` at (800, 8, 80) for R ≤ p^8 and
  `growing_windows` under R ≤ p^A; the constants of C4.62 unchanged. For which sizes the estimates have content.
- **(h) The claim's rules** (issue 257): the existing signed slot indexing with no duplication of the sign; the full
  denominator for word classes with repeats discarded; zero deletion, empty surviving sets, residues outside the
  representative range and bins at early deadlines by exact small enumeration; ordinary centres live through the
  step; the rest as the issue lists them. Met or not, one by one.
- **(i) Your own programs** (exact fractions, small cases, on the M4): the family's values at frozen histories from
  the recorded definitions (bins at every deadline, both word ranges, an extra) against direct counts; `Balanced`
  and `WordTests` read off the family against their definitions. Mutants that must fail: the denominator renormalised
  after the deletion of repeats; an ordinary centre for a bin with an early deadline; zero left out of the zero bin's
  coordinate; the narrow mass coefficient one in place of four; the regime chosen without the extras. If a mutant
  cannot fail on a case you can reach, say why.
- **(j) The contributed `check.py`** (read, not run): what each of its three parts tests and what is vacuous; its
  numbers reproduced where your program covers the case: 12,288 class and history pairs at p = 5, R = 2, n = 4, of
  which 4,928 without survivors and 7,360 changed by renormalising; 120 ordered histories at p = 3, R = 2; at p = 59,
  R = 2, n = 3: D_j = 318703183/7030123170 and 8/59 with vacant extras, 29743/104430 and 7858/17405 with the pair law.
- **(k) The record.** The sentence the record may state, with every hypothesis named; what it must not state: a
  typical size of D_j, the Taylor step, the bound on T, (6), the transfer estimate, the chain, conjecture 4 (OPEN;
  C4.55 is on paper, conditional, asymptotic, read here only, and no stronger word is used for it).

## Pull request 260, `masked-taylor` (claim 259; target B step (1): the Taylor step for one signed slot)

The notes claim, proved in Lean (13 theorems, namespace `Lumen.Taylor`, on `DrawStep` of C4.52 and
`AbsoluteDrift` of C4.62): for the actual `Moving.contribution` of C4.52 at one lower root (b = pR coprime; lower
letters x and two words w from `Bins.low` and `Energy.words`; j = r + k, i = j + n, d = path(x, w), W = mass(d, 2j);
k + n + 1 ≤ m, 3(⌊p/2⌋ + 2(n + 1)) ≤ 2p, R ≤ p^n, 2(i + 1) ≤ b), a test of arity a ≤ n with `ChargeBound` M, and for
q ∈ {a, n}: P_q = 2q(M + 1), C_q = (2 + 4·9^(n+1))q, G_q = max(`Tuple.rateK n`, 10C_q); under `Small` for the real
temperature t ((n + 1)|t|P_n/p ≤ 1 and |t| + t² ≤ p), with D chosen at the root and, only if W > 0 and D < 1/10,
`FineInputs` (the hypotheses of C4.62's fine branch at depth j): for θ = ±t,
|contribution(z, r, m, k, n, c, y, θ)| ≤ W·exp(θδ_j(d))·K(1 + |t|D)/b with K = G_n + (4n + 1)P_nC_n (`slot_bound`;
`weighted` for arbitrary x, w; `from_means` from the two mean estimates). The intermediate estimate
(`masked_linear`): |E[J·e^(θδ_i)(e^(θZ) − 1)] − E·θ·E[JZ]| ≤ E·(4n + 1)·t²·(P_a/p)·E|Z| with E = exp(θδ_j(d)) and J
the survival through k + n pairs, before the last new pair. `temperature`: p ≥ 8, |t|³ ≤ p and ((n + 1)P_n)² ≤ p give
`Small`. Points:

- **(a) Statement audit.** Every definition and theorem of the five modules (`local_error`, `remainder`, `scalar`;
  `clip`, `read_mask`, `deltaPay`, `masked_linear`; `absorb`, `stepSize`, `coeff`, `coarse_mono`,
  `constant_mono`, `coeff_le`; `Small`, `small_sign`, `from_means`, `FineInputs`, `weighted`; `temperature`,
  `slot_bound`) beside the recorded Taylor step: C4.36 §6 (`contrib/lumen/offset-words/NOTES.md`) and C4.44 §3.3
  (`contrib/lumen/low-sampler/NOTES.md`), and beside `Moving.contribution` as C4.52 defines and records it (print
  it; which root, which split, what c and y are, which average). Write the record's per-slot estimate out and say
  which Lean statement carries it; the indices (the record's i is the longer depth).
- **(b) The Taylor split.** With v = θ(δ_i − δ_j(d)) and u = θZ: the error as (e^v − 1)(e^u − 1) + (e^u − 1 − u);
  the two Mathlib inequalities at |x| ≤ 1; the bound (4|v| + |u|)|u|; |v| ≤ n|t|P_a/p from `earlier_block` and
  |u| ≤ |t|P_a/p from `pointwise` of C4.62 (on which continuations: the agreement through 2j letters); the factor
  (4n + 1); that one factor |Z| is kept for the average. Derived by you, constants included.
- **(c) The mask and the average.** J the survival through k + n pairs, tested before the last new pair, no
  conditioning: is that the J of C4.62's third estimate and of the record's (4); `read_mask` (the complex mask as a
  real indicator); `Tuple.av` as the expectation; that no independence of J and Z and no lower bound on survival is
  used.
- **(d) From the means to the bound.** G_a(|t|D + |t|/p) + (4n + 1)P_aC_a·t²/p ≤ K(1 + |t|D): where each half of
  `Small` enters, the monotonicity in a, D ≥ 0; `coeff` as Lean defines it against K.
- **(e) The cases.** W = 0 (both sides vanish; no division); W > 0 (the prefix legal by the definition of the mass,
  under the cap by `Continue.mass_zero`); D ≥ 1/10 (nothing more); D < 1/10 (`FineInputs` field by field against
  the fine branch of `Absolute.four`); t = 0; both signs (`small_sign`).
- **(f) What the record's §6 needs.** Is "mass times exp(±tδ_j) times K(1 + |t|D)/b" the per-slot statement that the
  record's passage to (6) uses (form, the depth of the exponential, the measure, the factor 1 + tD); the temperature
  ranges |t| ≤ p^0.26 (C4.44 §3.3) and C_*·p^(1/4) (C4.36 §6) against `temperature`; what is still missing for the
  bound on T after this (the sum over slots and roots).
- **(g) Sizes.** At n = 800, M = 4 in exact arithmetic: ((n + 1)P_n)² = 41,062,464,000,000; 10^775 ≤ K < 10^776. For
  which b, p, t, D the bound has content.
- **(h) The claim's rules** (issue 259): the survival mask through k + n and the average on the full continued draw
  of n + 1 pairs; the sign of the linear term; the movement of the prefactor and the quadratic error; t = 0 and zero
  mass without division; both signs, mixed deadlines, partial survival on finite examples; no independence of the
  mask; the rest as the issue lists them. Met or not, one by one.
- **(i) Your own programs** (exact rational enclosures of the exponentials, small cases, on the M4): the continued
  draw by full enumeration; the increment E[J·e^(θδ_i)(e^(θZ) − 1)] against E·θ·E[JZ] and the stated error; both
  signs, t = 0, zero mass, mixed deadlines, a coordinate frozen inside the block, partial survival. Mutants that
  must fail: the mask taken through the last pair; (4n + 1) replaced by a smaller factor (which is the smallest that
  holds on your cases); the linear term with the opposite sign; the error bound with the worst case of |Z| in both
  factors dropped to the mean in both. If a mutant cannot fail on a case you can reach, say why and how much room
  the bound has.
- **(j) The contributed `check.py`** (read, not run; it loads the enumerator of `contrib/lumen/absolute-drift/check.py`):
  what is tested and what is vacuous; its numbers reproduced where your program covers the case (units 10^(−12),
  lower endpoints): at (p, R) = (73, 1), θ = −1 and 1: 116669961 and −85860668 with linear terms 101218119 and
  −101218120; at (33, 2), θ = −1/2 and 1/2: 497458875 and −477373035, linear terms 487297128 and −487297129, with the
  final mask 120232859 and −115402599; D = 211/5329 at p = 73; survival 5/21 against 13/216.
- **(k) The record.** The sentence the record may state, with every hypothesis named and the sizes; what it must not
  state: the sum over slots and lower roots, the bound on T, (6), the transfer estimate, the chain, conjecture 4
  (OPEN; C4.55 as above).

## Pull request 262, `signed-average` (claim 261; target B steps (1) and (2): the bound on T and one step of (6))

The notes claim, proved in Lean (16 theorems, namespace `Lumen.Average`, on `SignedStep` of C4.52,
`IndexedFamily` and `IndexedDrift` of pull request 258 and `RootBound` of pull request 260): with i the SHORTER
depth, j = i − n, the original lower-root measure ν_l f = E_a[W_l·f(d)] (a uniform in 0 ≤ a < p^(l−1) with natural
subtraction, y = a₀ + p·a, the low l digit pairs of R^l(c_l·y^e mod p^l), e = 2, 3, square before cube; W_l the mass
of the path), the family of pull request 258 with the same extras at every depth, D_l = max_z |δ_(z,l)| and
V_l(t) = Σ over tests z and signs σ of exp(σtδ_(z,l)): `bound_T`: T ≤ (C/b)·ν_j[(1 + |t|D_j)·V_j(t)] for the actual
`Moving.changes` of C4.52, C = `Taylor.coeff n M` of pull request 260 with no multiplier for the number of slots or
signs; `six`, `fixed`, `growing_step`, and the two records `fixed_record` (n = 800, N = 1000, R² ≤ p^15,
log p ≥ 10000·9·846) and `growing_record` (R ≤ p^A, n = (A + 1)((A + 1)² + A + 2) + A + 10, N = 1000(A + 1),
log p ≥ 10000(A + 1)²(n + 46)): for t = p^(1/4)(1 + K/b)^(s−u), one error E ≥ 0 with E^N ≤ p^(−i) and
ν_(i+1)V_(i+1)(t) ≤ ν_iV_i(t) + (C/b)·ν_j[(1 + |t|D_j)V_j(t)] + 2E, under: p prime, R > 0 coprime to p, a₀ coprime to
p, the inverse conditions at i + 1, i, j; i ≥ exp(2·log p/5), i < s, 8s ≤ b, 0 ≤ K ≤ log p/100; M ≥ 4,
((n + 1)·2n(M + 1))² ≤ p, each extra `Indexed.Ready` at i. Points:

- **(a) Statement audit.** Every definition and theorem of the five modules (`nu`, `potential`, `potential_eq`,
  `lower_agree`, `observed_slot`, `original`; `discrepancy_eq`, `integrand`, `PerSlot`, `sum_root`,
  `sum_changes`; `Conditions`, `local_bound`, `bound_T`; `Step`, `six`, `fixed`, `growing_step`; `schedule`,
  `budget`, `Data`, `fixed_record`, `growing_record`) beside (6) of C4.36 §6 as the record has it
  (`contrib/lumen/offset-words/NOTES.md`) with the tests and temperatures of C4.44 §§3.1 to 3.3
  (`contrib/lumen/low-sampler/NOTES.md`), and beside `Moving.changes`, `Moving.originalSum`, `Moving.Estimate`,
  `Moving.fixed_estimate`, `Moving.variable_estimate` as C4.52 defines and records them (print them). Write the
  record's (6) out and compare it term by term: the measures, the potential, the factor 1 + tD_j and where D_j sits
  (inside the average, at the same root), the coefficient, the error term, the depth indices.
- **(b) The measure.** `nu`: the index (`Fin (p^(l−1))` with natural subtraction; l = 0 and l = 1), the path, the
  mass W_l as the notes' product over bins p^(k_v)/(p − [v = 0]) falling factorial against the weight of the record
  (C4.45 to C4.49); `original`: `Moving.originalSum` equals ν_lV_l for every split width at most l and for a
  different compatible inverse on the left path.
- **(c) The sum.** `sum_root` at long width m (r = i + 1 − m, k = m − (n + 1), r + k = j for n + 1 ≤ m ≤ i + 1); the
  long path and the original lower path agree through 2j letters (from which two inverse conditions); the weight, the
  whole signed maximum (`discrepancy_eq`) and the exponential sum (`potential_eq`) transferred AT THE SAME ROOT;
  the one-sided `PerSlot` against the two-sided bound of pull request 260; the exchange of the signed sum and the
  uniform average (`sum_changes`), its index and normalisation; why no factor counts slots or signs. Derived by you.
- **(d) `local_bound` and `bound_T`.** `Conditions` field by field; that D at each root is the signed maximum of
  the family, extras included; which statements of pull request 258 (`balance`, `word_tests`, `inputs`,
  `bound_iff` or others) and of pull request 260 (`slot_bound` or others) are used, at which depth and root, in
  which branch (positive mass and small discrepancy); zero mass; that no primality, short split or projection
  threshold is used for `bound_T`.
- **(e) `six` and the two records.** `Step`; the substitution in `Moving.Estimate`; the long and short widths
  ⌊l/100⌋ and ⌊l/(100(A + 1))⌋; the common error E, E ≥ 0, E^N ≤ p^(−i); `schedule` (|t| ≤ exp(0.26·log p) by
  `Family.schedule_ok` of C4.48, hence |t|³ ≤ p) and `budget`; R² ≤ p^15 giving R ≤ p^8 and the windows of C4.50;
  `Taylor.temperature`; every finite assumption of the notes' list against the hypotheses Lean prints, nothing
  dropped and nothing added. Are the assumptions satisfiable together (a witness in formulas: p, R, s, i, K, M, the
  extras), for both records.
- **(f) Dependence.** Exactly which statements of pull requests 258 and 260 this one uses and with which hypotheses;
  which of its statements stand if either is withdrawn (`original`, `sum_root`, `sum_changes`, `six` from a
  given `PerSlot` or `Step`).
- **(g) Sizes.** C = `Taylor.coeff 800 4` in exact arithmetic (10^775 ≤ C < 10^776 by the notes of pull request 260);
  the thresholds log p ≥ 76,140,000 (fixed) and the growing one; C/b at the smallest admitted b; the size of
  ((n + 1)·2n(M + 1))²; what (6) with this coefficient says at the recorded thresholds and what the record's own (6)
  says there. No effective threshold reachable by a computation: say how far.
- **(h) The claim's rules** (issue 261): one lower-root average with its original normalisation p^(j−1); no extra
  factor of two or count of slots; different splits and compatible inverses at the same lower depth; zero mass and
  the lower-depth boundary; prefix agreement for both the discrepancy and the potential; the rest as the issue lists
  them. Met or not, one by one.
- **(i) Your own programs** (exact fractions, small cases, on the M4): the original roots at small p, R, n, s; the
  mass by the sequential definition against the bin product; ν_lV_l against the sum C4.52 defines, for every legal
  split width and for inverses changed by whole moduli; the agreement of the long path and the lower path through 2j
  letters; the two orders of summation as exact coefficients of formal exponentials, vacant slots by multiplicity.
  Mutants that must fail: the normalisation p^j in place of p^(j−1); a factor two for the signs; the discrepancy or
  the potential taken at a different root; the padding left out of V_j. If a mutant cannot fail on a case you can
  reach, say why.
- **(j) The contributed `check.py`** (read, not run): what is tested and what is vacuous (it is outside the size
  thresholds by the notes' own account); its table at p = 11, R = 2, n = 2, s = 8, a₀ = 2 reproduced where your
  program covers it (j, roots, positive mass, zero mass, exponents with positive coefficient): (0, 1, 1, 0, 17),
  (1, 1, 1, 0, 27), (2, 11, 6, 5, 57), (3, 121, 34, 87, 115), (4, 1331, 74, 1257, 107).
- **(k) The record.** The sentence the record may state for `bound_T` and for the two records, with every
  hypothesis named and the sizes; which parts rest on the unrefereed pull requests 258 and 260; what it must not
  state: (7), (8), the iteration over depths, the starting estimates, the tail, the transfer estimate of C4.37, the
  chain as a whole, an effective threshold, conjecture 4 (OPEN; C4.55 as above).

## The compile (report `contrib-checks/compile-2026-12-29j/REPORT.md`)

The sixteen contributed Lean modules, unmodified, against our Mathlib, on eventeo in `~/research/compile1228d/`, by
the agent that made it, on top of the contributed modules built there (110 in the common folder after the last
batch; count them and say so if the number differs). READ the three `reproduce.sh` (do not run them or any
contributed script; each offers `lake exe cache get` under a variable: never that; the one of pull request 262
extracts two folders with `git archive`: not needed, the folders are merged). The scan of the brief's rule 5 over
the sixteen files first. One file at a time under `flock ~/research/pr-lean.lock`, warnings as errors, each in the
foreground with a timeout under ten minutes, each in a call of its own. Imported built modules: source hashes
compared. Order: `UniformTest`, `BinTest`, `WordTest`, `IndexedFamily`, `SlotInputs`, `IndexedDrift`; then
`ExpStep`, `MaskedMean`, `TaylorRate`, `OneSlot`, `RootBound`; then `RootAverage`, `SumSlots`, `SlotProof`,
`DepthStep`, `Schedules`; then `Check258.lean`, `Check260.lean`, `Check262.lean`: `#check` and `#print axioms`
of every public theorem (29, 13 and 16 by the notes' counts) and `#print` of every definition and structure. Hold
file `~/research/keep-up.compile1229j` first thing; at the end remove it and run
`bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 300 LINES counted with its blank lines, one section
per pull request: exit code, warnings, wall time per file; versions; sha256 of every file; axioms (one line if all
are the three standard ones, every exception by name); **in full as Lean prints them, and then in ordinary
mathematics: for 258 `Ready`, `discrepancy`, `bound_iff`, `balance`, `word_tests`, `inputs`, `indexed_four`;
for 260 `Small`, `FineInputs`, `coeff`, `masked_linear`, `weighted`, `temperature`, `slot_bound`; for 262 `nu`,
`potential`, `PerSlot`, `Conditions`, `Step`, `original`, `sum_changes`, `bound_T`, `six`, `Data`,
`fixed_record`, `growing_record`**; every other public declaration in one line; differences from the notes' own
accounts. Never `lake update`, never `lake exe cache get`, never a `lake build` of Mathlib. Name no other agent's
files or work on that machine. If the harness declines the write of the report, the report is returned as text and
not written another way.
