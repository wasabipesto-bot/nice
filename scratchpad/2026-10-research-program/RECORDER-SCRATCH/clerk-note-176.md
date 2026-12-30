# Clerk note 176 (2026-12-30, after round 175): pull requests 258, 260 and 262 checked; entries C4.63, C4.64, C4.65; target B of the open list

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call. Sources (read them whole before writing): `contrib-checks/pr258/CHECK-A.md` (249 lines),
`CHECK-B.md` (225); `contrib-checks/pr260/CHECK-A.md` (237), `CHECK-B.md` (247); `contrib-checks/pr262/CHECK-A.md`
(224), `CHECK-B.md` (249); `contrib-checks/compile-2026-12-29j/REPORT.md` (309 lines; recorded by the coordinator from the
compile agent's returned text, with a correction note under its title); `contrib-checks/ASSIGNMENTS-2026-12-29j.md`;
the contributions `contrib/lumen/indexed-tests/`, `contrib/lumen/masked-taylor/`, `contrib/lumen/signed-average/` in
the public working copy (read only); the entries C4.36, C4.44, C4.48, C4.50, C4.52, C4.57, C4.61, C4.62. The findings
are posted on the three pull requests (2026-12-30). Where this note and a report differ, follow the report and say so
in your hand-back. Round 175 (C4.61, C4.62) is published; the public repository is at `e3c506e3`; `PUBLIC/OPEN.md` and
`PUBLIC/publish.py` were edited by the coordinator at 23:46 UTC on 2026-12-29: read them fresh.

**What is new in kind.** With these three, step (1) of target B (the bound on the signed term T of C4.52) is in Lean,
and the first part of step (2): one step of the recurrence (6) of C4.36 on both projection schedules, for the indexed
family, with no hypothesis on T, on small discrepancy or on a projection error. Every constant is exp(O(n)) (the
coefficient is about 10^775 at n = 800, M = 4). The records hold from thresholds beyond any computation and say
nothing at a reachable size. **And a limit that must stand beside every sentence on (6):** the passage from (6) to (8)
needs the schedule parameter at least the coefficient, while the records of C4.65 take it at most log p/100, so the
thresholds of C4.65 are NOT thresholds for (8) (both a referee of 260 and a referee of 262). Conjecture 4 is OPEN and
nothing here bears on it.

**Under check after this round: nothing.** Issue 263 is a claim ((7) of C4.36 with the signed maximum and the passage
from (6) to (8) in Lean), acknowledged, open. **In work here:** nothing.

## Entry C4.63 (above C4.62): Conjecture 4, the inputs of the three estimates of (4) derived in Lean from one indexed test family (bins at every deadline, both word ranges, arbitrary extras): the three estimates for every slot with D the family's own discrepancy, no hypothesis of `Balanced`, `WordTests` or a deviation bound. Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 258 (`contrib/lumen/indexed-tests/`: NOTES.md, six Lean modules `UniformTest`, `BinTest`,
  `WordTest`, `IndexedFamily`, `SlotInputs`, `IndexedDrift`, two scripts), merged `87bcd883` on 2026-12-29, for claim
  257 (target B step (1)); checks `contrib-checks/pr258/CHECK-A.md`, `CHECK-B.md` (files `A/`, `B/`); compile
  `contrib-checks/compile-2026-12-29j/REPORT.md`. 29 public theorems, namespace `Lumen.Indexed`, 28 on the three
  standard axioms and `radix` on two of them; no `sorry`. It builds on `AbsoluteDrift` of C4.62 (and through it C4.61),
  `Family.Tests` of C4.48 and the tests of C4.50 (imported, not copied).
- **Statement** (section (k) of both reports and the compile report): for positive coprime p, R, b = pR, n ≥ 1, the
  family `family n s extra` of the type `Family.Tests p R n s` of C4.48 holds, once per slot with the sign in the slot:
  for every bin c modulo R and deadline 0 ≤ t ≤ s the one-letter test on the p letters of the bin, zero kept, weighted
  centre λ_min(j,t); for E = 1 and E = R and every residue modulo R^n·E the word test on 0 ≤ x < b^n in that class (n
  digits from the units, deadline s, words with a repeated digit at weight zero, the denominator not renormalised),
  ORDINARY centre λ_j^n; and b^40 further slots filled by an arbitrary function `extra` (unused ones `vacant`). With
  D_j the largest |δ_j| over all tests of the family, extras included (`discrepancy`, `bound_iff`, `attained`):
  D_j ≤ D ≤ 1/10, j ≤ s, a legal history, 40(n + 1) ≤ 3p and 8j ≤ b give `Fine.Balanced` at 2j with u = λ_j
  (`balance`, `depth`); j ≤ s and D_j ≤ D give `Avoid.WordTests` (`word_tests`, no legality, any D); under the
  windows, n ≥ 1, i < s, M ≥ 4 and extras `Ready` at i (mass at most M/p on each letter of each coordinate, arity at
  most n, distinct coordinates on positive weight, `Tuple.aligned`) every member of the family is `Ready` (`inputs`);
  and (`indexed_four`) under k + n + 1 ≤ m, j = r + k, i = j + n, a legal frozen history under the cap,
  `Narrow.Windows p R n l t` for some l, t, 40(n + 1) ≤ 3p, 8j ≤ b, i < s, M ≥ 4 and `Ready` at i for each extra,
  every slot satisfies the three estimates of C4.62 with D = D_j: |Z| ≤ 2a(M + 1)/p on every path, E|Z| ≤ C/b,
  |E[JZ]| ≤ G(D_j + 1/p)/b, with no hypothesis of `Balanced`, `WordTests`, a bound on a deviation or D_j < 1/10.
- **What it replaces**: the hypotheses `Balanced`, `WordTests`, `ChargeBound`, `distinct`, `aligned` of C4.57, C4.61
  and C4.62 for the tests of the record, which are now derived from the family (`Windows`, legality, the cap, the
  budget and `Ready` of the extras stay hypotheses).
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: proved as stated (A) and holding on every case reached (B); no error, no gap, no counterexample,
  no hypothesis that nothing satisfies.
- **Points for the record**: (i) **the centre of the word tests** (both referees; a convention, not an error): the
  family's word tests have the ordinary centre λ_j^n, as C4.36 and `Avoid.WordTests` (C4.57, C4.61) have it, while
  C4.44 §2 ("Notation for simultaneous tests") writes the target of every test as w·∏λ with w the mass after repeats
  are discarded. So each word slot carries a standing deviation −(1 − w)·λ_j^n inside D_j, with 0 ≤ 1 − w ≤
  n(n − 1)/(2p) (ordinary classes) and 2n(n − 1)/p (narrow). The theorem is stated with its own D_j and stands; with
  C4.44's centre `word_tests` would be false. In terms of a D_j measured with C4.44's centre the third estimate reads
  G(D + (2n(n − 1) + 1)/p)/b (A). The small-discrepancy branch is unavailable below about p = n²/0.21 whatever the
  history: p ≥ 3,041,255 at n = 800 and p ≥ 6,054,685 at n = 1129, at R = 1, j = 0 (A; B the first figure, as an
  estimate). Measured at p = 59, R = 2, n = 3: 1 − w = 0.0254; D_j = 0.0453 against 0.0279 with C4.44's centre (A).
  (ii) `balance` gives only the bin inequalities of `Fine.Balanced`; legality, the budget and 3/4 ≤ λ_j (8j ≤ b) stay
  hypotheses. (iii) the extras are arbitrary: one admissible extra raises D_j from 318703183/7030123170 to
  29743/104430 at the notes' history, so the regime cannot be chosen without them (a mutant that fails). (iv) "the
  bounds also hold after multiplying Z by the slot sign" is not a Lean statement (immediate). (v) **witnesses** with
  every hypothesis: p = 29, R = 1, n = 1 (D_0 = 1/29) and p = 59, R = 2, n = 3 at the notes' history, both in the
  small branch (A); a fine and a coarse witness and the integer implications on a grid of 2,932,720 points (B).
  (vi) **measured, exact, own programs** (B): the family's values against direct counts with no failure: bins at
  every deadline (deadline 0, zero in the zero bin, early deadlines), both word ranges (empty classes, classes without
  survivors, residues up to three times the modulus, R = 1), an extra and the padding; B did not re-evaluate the three
  estimates themselves (they are C4.62's). (vii) **mutants** that fail: the renormalised denominator; an ordinary
  centre on an early-deadline bin; zero left out of the zero bin; the regime chosen without the extras. The narrow
  mass coefficient one in place of four cannot fail on a reachable case (largest ratio 0.984 under `Windows`, B; 0.968
  on 16 cases, A; with repeats kept it reaches 1.0137, A). (viii) the contributed numbers reproduced exactly by both:
  12,288 class and history pairs, 4,928 without survivors, 7,360 changed; 120 ordered histories at p = 3, R = 2 and the
  deviation 1/3 of the mutant; at p = 59: 318703183/7030123170, 8/59, 29743/104430, 7858/17405, the surviving mass
  17/30. In `check.py` the count 7,360 is forced by construction and the unreduced-query check compares a range with
  itself; the histories of the p = 3 control are legal but not under the cap (B). (ix) **sizes**: the budget needs
  p ≥ 10,680 at n = 800 (15,067 at n = 1129); the constants are those of C4.62. (x) not checked by either: the Lean
  proofs beyond their statements.
- **Must not state**: a typical or small size of D_j, or that the fine branch occurs; that the family is C4.44's with
  C4.44's centres (the word centre differs, (i)); the Taylor step (C4.64); the bound on T, (6) (C4.65); the transfer
  estimate; the chain; content at a reachable size; anything on conjecture 4 beyond "open".
- **Rule slips** (log line only): referee A one edit of its own program with a stream editor, its two runs on the
  other machine in the foreground under a time limit; referee B one edit program without the wrapper, the claim's
  issue read with a read-only command (so did referees A of 260 and of 262).

## Entry C4.64 (above C4.63): Conjecture 4, the Taylor step of C4.36 §6 in Lean for one signed slot at one lower root: the masked first-order estimate and the bound on the actual contribution of C4.52 by mass times exp(±tδ_j) times K(1 + |t|D)/b. Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 260 (`contrib/lumen/masked-taylor/`: NOTES.md, five Lean modules `ExpStep`, `MaskedMean`,
  `TaylorRate`, `OneSlot`, `RootBound`, two scripts), merged `61ee460b` on 2026-12-29, for claim 259 (target B step
  (1)); checks `contrib-checks/pr260/CHECK-A.md`, `CHECK-B.md` (files `A/`, `B/`); compile
  `contrib-checks/compile-2026-12-29j/REPORT.md`. 13 public theorems, namespace `Lumen.Taylor`, all on the three
  standard axioms; no `sorry`. It builds on `DrawStep` of C4.52 and `AbsoluteDrift` of C4.62 (imported, not copied);
  it does not use C4.63.
- **Statement** (section (k) of both reports and the compile report; i the SHORTER depth): b = pR coprime; lower
  letters x and two words w at a root; j = r + k, i = j + n, d = path(x, w), W = mass(d, 2j); k + n + 1 ≤ m,
  3(⌊p/2⌋ + 2(n + 1)) ≤ 2p, R ≤ p^n, 2(i + 1) ≤ b; a test of arity a ≤ n with `ChargeBound` M; P_q = 2q(M + 1),
  C_q = (2 + 4·9^(n+1))q, G_q = max(`Tuple.rateK n`, 10C_q). (`masked_linear`) under (n + 1)|t|P_a/p ≤ 1:
  |E[J·e^(tδ_i)(e^(tZ) − 1)] − E·t·E[JZ]| ≤ E·(4n + 1)·t²·(P_a/p)·E|Z| with E = e^(tδ_j(d)), J the survival through
  k + n pairs (before the last new pair), no conditioning. (`weighted`, `slot_bound`) under `Small`
  ((n + 1)|t|P_n/p ≤ 1 and |t| + t² ≤ p), with D at the root and, only if W > 0 and D < 1/10, `FineInputs` (windows,
  `Fine.Balanced` and `Avoid.WordTests` at (λ_j, D), distinct letters, `aligned` at i, |δ_j| ≤ D): for either sign,
  |contribution| ≤ W·e^(±tδ_j(d))·K(1 + |t|D)/b for the actual `Moving.contribution` of C4.52, K = `coeff n M` =
  G_n + (4n + 1)P_nC_n. (`temperature`) p ≥ 8, |t|³ ≤ p and ((n + 1)P_n)² ≤ p give `Small`. (`from_means`) the same
  bound from the two mean estimates and D ≥ 0.
- **What it replaces**: the Taylor step of C4.36 §6 with C4.44 §3.3 for one slot and one root.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: proved as stated (A) and holding on every case reached (B); no error, no gap, no hypothesis
  that nothing satisfies, no difference from the recorded sentences.
- **Points for the record**: (i) **against the per-slot statement the passage to (6) uses** (A): the same in form
  (the exponential at the frozen depth j at the same root, the root mass as weight, a coefficient depending only on
  n and M); differences, none an error: two-sided where (6) needs an upper bound; real t with |t|; D any admitted real
  at the root (D_j for every slot needs the fine inputs for every slot: C4.63); the weight is the mass at the
  long-split root, the transfer to the original lower measure is not here (C4.65); the record's t²·E[Z²] term is
  replaced by t²·(P_a/p)·E|Z|, of the same order; `Small` is a condition, not a schedule. (ii) **sizes**, exact (both):
  ((n + 1)P_n)² = 41,062,464,000,000 at n = 800, M = 4; K = `coeff 800 4` = 1.827·10^775; the Taylor term
  (4n + 1)P_nC_n is 99.997 % of K (the quadratic error t²/p is absorbed into a constant, not kept as o(1)); K = 19,560
  at n = 1 and 1,108,840 at n = 2; the bound has content only for b above about 5.4·10^777 (A). (iii) **the
  temperature** (B, and A's point 6): both recorded ranges (|t| ≤ p^0.26; C_*·p^(1/4) for p ≥ C_*^12) meet `Small`
  for large p; with this coefficient as the schedule parameter of the record's schedule the condition asks log p of
  the order of K (log p ≥ 12K·s/b for the cubic condition, about 2.7·10^775 at s near b/8): not a claim of the pull
  request and not an error; it is where (6) with this coefficient and the record's schedule meet. (iv) **measured,
  exact, own programs** (B): `masked_linear` on 23,400 rows over 260 frozen histories (p from 5 to 13, R = 1, 2, 3,
  n = 0, 1, 2; 21 starts of mass zero, 12 with partial survival, a coordinate frozen inside the block, mixed deadlines,
  both signs, t = 0), no failure; `earlier_block` and `pointwise` on every path; `slot_bound` holds on every case
  reached but only vacuously (K/b > 80 on every case within reach); every hypothesis of `slot_bound`, the fine branch
  included, holds together at p = 73, R = 1, n = 2, M = 4, t = 1, D = 211/5329. (A): the scalar estimate on 3,600
  exact grid points and the masked average on 300 random finite laws, no violation. (v) **the factor 4n + 1** has
  room: the smallest factor that holds as a scalar inequality is (n + 1)²(e − e^(n/(n+1))) − (n + 1), about 0.72,
  2.28, 3.94 at n = 0, 1, 2 (A); the largest any enumerated case needed is 0.313, 0.537, 0.508 (B). (vi) **mutants**
  that fail: the opposite sign of the linear term (6,583 rows of B, 77 cases of A; not on the notes' own rows); the
  mean of |Z| in both factors; the final mask in one of the two terms only. The mask through the last pair in both
  terms cannot fail as an inequality (pathwise for any indicator on both terms); its value differs. (vii) the
  contributed numbers reproduced: the p = 73 rows by both (116669961, −85860668, linear terms 101218119, −101218120);
  all twelve table entries, the mass 5329/5112, D = 211/5329 and the survival 5/21 against 13/216 by B; A did not
  reproduce the R = 2 rows. (viii) the compile report's ordinary-mathematics lines on `deltaPay` and `masked_linear`
  put the exponential at depth j; Lean has it at the shorter depth i (found by B, confirmed against the log, noted
  under the report's title). (ix) not checked by either: the Lean proofs beyond their statements.
- **Must not state**: the sum over slots and lower roots, the bound on T, (6) (they are C4.65); that a temperature
  schedule meets the condition at a stated size; the transfer estimate; the chain; content at a reachable size;
  anything on conjecture 4 beyond "open".
- **Rule slips** (log line only): referee A one busy count in the same call as a copy, the claim's issue read with a
  read-only command; referee B four small edits and its short checks on this machine without parts of the wrapper,
  the load read twice only, one error of its own program (rows with Z = 0 shown as failures) corrected and rerun, only
  the corrected outputs kept; the compile agent's write of its report declined by the harness and the report recorded
  by the coordinator (text unchanged, with the correction note of (viii)).

## Entry C4.65 (above C4.64): Conjecture 4, the bound on the signed term T of C4.52 and one step of the recurrence (6) of C4.36 in Lean on both projection schedules, for the indexed family of C4.63 with the coefficient of C4.64 and no multiplier for slots or signs; no hypothesis on T, on small discrepancy or on a projection error. Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 262 (`contrib/lumen/signed-average/`: NOTES.md, five Lean modules `RootAverage`,
  `SumSlots`, `SlotProof`, `DepthStep`, `Schedules`, two scripts), merged `5de676c3` on 2026-12-29, for claim 261
  (target B steps (1) and (2)); checks `contrib-checks/pr262/CHECK-A.md`, `CHECK-B.md` (files `A/`, `B/`); compile
  `contrib-checks/compile-2026-12-29j/REPORT.md`. 16 public theorems, namespace `Lumen.Average`, all on the three
  standard axioms; no `sorry`. It builds on `SignedStep` of C4.52, `IndexedFamily` and `IndexedDrift` of C4.63 and
  `RootBound` of C4.64 (imported, not copied).
- **Statement** (section (k) of both reports and the compile report; i the SHORTER depth, j = i − n): b = pR coprime;
  ν_l f the average over 0 ≤ a < p^(l−1) (natural subtraction) of W_l·f(d), d the path of the low l digit pairs of
  R^l(c_l·y^e mod p^l), y = a₀ + p·a, e = 2, 3, square before cube, W_l its mass; the family of C4.63 with the same
  extras at every depth; D_l = max_z |δ_(z,l)|, V_l(t) = Σ over tests and signs of e^(σtδ_(z,l)). (`original`)
  `Moving.originalSum` of C4.52 at depth l equals ν_lV_l for every split width at most l and any compatible inverse.
  (`sum_changes`) a one-sided per-slot bound with a common coefficient gives T ≤ (K/b)·ν_j[(1 + |t|D_j)V_j(t)].
  (`bound_T`) under `Conditions` (the windows of C4.50, n ≥ 1, 40(n + 1) ≤ 3p, 8j ≤ b, i < s, M ≥ 4, every extra
  `Ready` at i, `Small` of C4.64) and the inverse conditions at i + 1 and j, without primality:
  T ≤ (C/b)·ν_j[(1 + |t|D_j)·V_j(t)] for the actual `Moving.changes` of C4.52, C = `Taylor.coeff n M`, no multiplier
  for the number of slots or signs. (`six`, `fixed_record`, `growing_record`) one step of (6):
  ν_(i+1)V_(i+1)(t) ≤ ν_iV_i(t) + (C/b)·ν_j[(1 + |t|D_j)V_j(t)] + 2E with one E ≥ 0, E^N ≤ p^(−i), at the schedule
  temperatures t = p^(1/4)(1 + K/b)^(s−u) (any natural u, 0 ≤ K ≤ log p/100), for p prime, R > 0 coprime to p, a₀ a
  unit below p, the inverse conditions at i + 1, i, j, i ≥ exp(2·log p/5), i < s, 8s ≤ b, M ≥ 4,
  ((n + 1)·2n(M + 1))² ≤ p, every extra `Ready` at i, and either n = 800, N = 1000, R² ≤ p^15, log p ≥ 76,140,000
  (fixed) or R ≤ p^A, n = (A + 1)((A + 1)² + A + 2) + A + 10, N = 1000(A + 1), log p ≥ 10000(A + 1)²(n + 46)
  (growing). Neither record takes a bound on T, a small-discrepancy assumption or a projection-error estimate as a
  hypothesis.
- **What it replaces**: the bound on T left open at C4.52 (step (1) of target B) and one step of (6) of C4.36 §6 with
  the tests and temperatures of C4.44 §§3.1 to 3.3 (the first part of step (2)).
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: proved as stated (A) and holding on every case reached, the two records read only (B); no
  error, no gap, no counterexample, no hypothesis that nothing satisfies, no difference from the recorded (6) that
  changes its content.
- **Points for the record**: (i) **the step after this one** (A; also B of 260): the passage from (6) to (8) needs
  the schedule parameter K ≥ max(1, C), while the records take K ≤ log p/100; with C = `coeff 800 4`
  (10^775 ≤ C < 10^776, log10 C = 775.26) that asks log p of about 10^777.26 or more; at the recorded threshold
  K ≤ 761,400. The thresholds 76,140,000 and the growing ones are thresholds for one step of (6), NOT for (8).
  (ii) **the Lean (6) against the recorded (6), term by term** (A): the same measure (original roots, normalised by
  p^(j−1), the record's weight with the cap), V, D_j (maximum over all slots, extras included, at the same root inside
  ν_j), coefficient without a multiplier, error 2E with E^N ≤ p^(−i), depths i + 1, i, i − n. Differences, none an
  error: (6) only at the schedule temperatures (between p^(1/4) and p^0.26) where the record states it for every
  0 < t ≤ C_*·p^(1/4); |t| for t; a₀ any unit below p where the record fixes a₀ = 2; the family is C4.63's, padding
  allowed, with the word centre recorded at C4.63 (i) (so not C4.36 §4's tests with repeats kept, and not C4.44's
  centres); explicit hypotheses the record does not carry (M ≥ 4, the square condition, `Ready` of the extras at i,
  8s ≤ b, the thresholds on log p). (iii) **satisfiable** (both, a witness in formulas): R = 1, a₀ a unit, s = ⌊b/8⌋,
  i = ⌈p^(2/5)⌉, K = 0, M = 4, every extra vacant; the small-discrepancy branch was not exhibited at these sizes.
  (iv) **sizes**, exact: C/b ≤ 10^(−33,066,406.6) at the smallest b of the fixed record; the square condition is
  41,062,464,000,000 (n = 800) and 162,758,909,290,000 (n = 1129); 10^1089 ≤ C < 10^1090 at n = 1129; the growing
  thresholds run from log p ≥ 590,000 (A = 0, n = 13) to 1,175,000,000 (A = 9); the fixed record forces p ≥ 10,680
  through the budget. Vacuous at every size a computation reaches. (v) **dependence** (both): `bound_T`,
  `local_bound`, `six`, `fixed`, `growing_step` and both records use `inputs`, `radix`, `depth`, `balance`,
  `word_tests`, `bound_iff` of C4.63 and `slot_bound`, `temperature` of C4.64 (`schedule` only C4.64); `original`
  with its module and `budget` stand on earlier entries alone; `sum_root` and `sum_changes` use only the definition
  of `discrepancy` from C4.63. (vi) **measured, exact, own programs** (B): `original` on 3,639 roots in six cases
  (R from 1 to 3, a composite p = 9 included), every split width, two inverses each, the formal exponential sums
  exactly equal; the long path and the lower path agree through 2j letters at every long split and with both long
  inverses; the two orders of summation agree exactly, for the integrand and for T; `bound_T` on 42 evaluations at
  points meeting every field of `Conditions` (R = 1, n = 1 or 2, p = 31, 41, 53, 101, extras `Ready` with M = 4), 15
  in the small-discrepancy branch with T > 0, room at least 10^3, and on 70 more outside its hypotheses; not evaluated
  inside its hypotheses at R ≥ 2 (`Windows` needs n ≥ 3 there). The two records could only be read. (vii) **mutants**
  against the identities (normalisation p^j, a factor two for the signs, D or V at another root, D at depth j + 1, the
  padding left out of V_j) all fail wherever they can (not at j = 0, with one positive-mass root, or at R = 1 where
  all positive-mass roots share D and V); against the inequality `bound_T` none can fail on a reachable case, and the
  padding mutant never (vacant slots contribute 0 to T). (viii) the notes' table at p = 11, R = 2, n = 2, s = 8,
  a₀ = 2 reproduced in every row by both; in `check.py` the comparison of the two summation orders is near-circular,
  its real tests are the prefix agreement and the mass check (A). (ix) "`six` from a given `PerSlot`" is not a stated
  theorem (it follows in one line from `original` and `sum_changes`) (A). (x) the compile report's
  ordinary-mathematics line on `nu` says p^j roots; the source has p^(j−1) (B; noted under the report's title).
  (xi) not checked by either: the Lean proofs beyond their statements.
- **Must not state**: (7), (8), or the passage from (6) to (8); that the thresholds of the records are thresholds for
  (8); the iteration over depths or §6.2; the starting estimates; the mass conclusion of §7 and its tail; the transfer
  estimate of C4.37; the chain as a whole; an effective threshold; (6) for every t up to C_*·p^(1/4); that the
  statement covers C4.36 §4's tests with repeats kept; content at a reachable size; anything on conjecture 4 beyond
  "open".
- **Rule slips** (log line only): referee A none known; referee B one detached start on the other machine that never
  ran (the copy lost its execute bit; found with an early look, started again after a fresh busy count), five early
  looks, one start command with a short pause, one short run on this machine that hit its time limit with nothing
  written, one error line with a home path shown in its tool output and in no file.

## Dated pointers (the log allows them), one sentence each, dated 2026-12-30

- At **C4.52**: its signed term T is bounded in Lean for the indexed family (C4.65, with C4.63 and C4.64), and with it
  one step of (6) on both projection schedules; (7), (8) and the iteration remain.
- At **C4.62**: its three estimates hold for every slot of the indexed family with the family's own discrepancy and no
  hypothesis of `Balanced`, `WordTests` or a deviation bound (C4.63); its absolute inputs are used in the Taylor step
  for one slot (C4.64).
- At **C4.61** and **C4.57**: the hypotheses `Balanced` and `WordTests` are derived from the indexed family for D_j ≤
  D ≤ 1/10 (C4.63); `Windows`, legality, the cap and the budget stay hypotheses.
- At **C4.48**: its `Family.Tests` is instantiated by the indexed family of C4.63, and its schedule is used in the two
  records of C4.65.
- At **C4.36**: its (6) is in Lean for one step at the schedule temperatures, for the indexed family of C4.63, from
  thresholds beyond any computation (C4.65); the passage to (8) is not, and needs a larger threshold (C4.65 (i)).
- At **C4.44**: the word tests of the Lean family have the ordinary centre λ_j^n, not this entry's w·∏λ (C4.63 (i)).

## Other public files (current state only; no "new" notes)

- `PUBLIC/OPEN.md`: the stamp; 1(e): "Claimed:" stays issue 263 as written; the sentence "Under check (merged, not
  recorded; …): …" goes ("Under check: nothing."); "In work here: nothing."; "Pull requests 46 to 262 are checked and
  recorded"; the claim sentence stays "up to issue 261"; the list of contributed results gets three bullets.
  **Target B, in place** (its length as now, at most three lines more): the count of steps of C4.36's sections 3 to 7
  in Lean becomes seventeen (C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.65), in every place the count stands; the
  sentence on T: the centre move with (6) reduced to a signed term T (C4.52), now bounded for the indexed family
  (C4.65). "Left, in order": step (1), the bound on T, is in Lean (C4.53, C4.54, C4.56, C4.57, C4.61 to C4.65), for
  the indexed family of C4.63, whose word tests have the ordinary centre; step (2): in Lean one step of (6) on both
  projection schedules at the schedule temperatures (C4.65); claimed (7) with the signed maximum and the passage from
  (6) to (8) (issue 263), for which the thresholds of C4.65 do not suffice (the schedule parameter must be at least
  the coefficient, about 10^775 at n = 800, so log p of about 10^777); then §6.2, which bounds E_j, and the sum of
  the depth steps of §7 with the starting mass of §2; (3) the transfer estimate of C4.37; then effective thresholds
  and a reading by a person. The sentence on the constants: every constant so far is exp(O(n)) (about 10^486 at
  n = 800 for (5), about 10^771 for the drift, about 10^775 for the coefficient of (6)). **Target A**: unchanged.
- `PUBLIC/README.md`: the conjecture-4 section only where it counts or lists the steps of the chain in Lean (the same
  replacement, clauses only); row 4 of the 12-line table unchanged; 12/12 after.
- `PUBLIC/DEAD-ENDS.md`: nothing, unless you find a sentence these entries make false.
- `PUBLIC/publish.py`: under the referee-work comment remove `"contrib-checks/pr258/",`, `"contrib-checks/pr260/",`
  and `"contrib-checks/pr262/",` (keep the comment line); `contrib-checks/compile-2026-12-29j/` goes out with this
  round; the IDs C4.63, C4.64, C4.65. Nothing else.
- LEDGER (`| DAN12 |` row: last clause true: nothing under check, issue 263 claimed and open, nothing in work here),
  JOURNAL (one dated bullet under the head entry "2026-12-29: daily cycle 50"), the document of record.

## Rules for this round (as always, and)

- No model name in a published file ("Contributor: Lumen, model GPT-6" is allowed where the contribution says it);
  no login name, home path, brief name or leg name.
- Level words for the three entries: "proved in Lean, contributed, compiled here unmodified; statements audited twice
  against the recorded text". Every sentence on (6) says "one step", "at the schedule temperatures", "for the indexed
  family" and "from thresholds beyond any computation" or their equivalent in that place; no sentence says that (7),
  (8), the iteration, the chain or statement (b) or (Q) is in Lean, that an estimate has content at a reachable size,
  or that D_j is small anywhere. Conjecture 4 is OPEN; for C4.55 only "on paper, conditional, asymptotic, read here
  only".
- Before-copies in `RECORDER-SCRATCH/before-2026-12-29/` with the suffix `.r176`; your log appended to
  `RECORDER-SCRATCH/clerk-2026-12-29.md`; the staging lint under `timeout 120`, nice 19; dry run only, no push.
- Hand-back (at most 20 lines): what you wrote where; every place where you followed a report against this note;
  the dry run's list of changed and added paths; lint results.
