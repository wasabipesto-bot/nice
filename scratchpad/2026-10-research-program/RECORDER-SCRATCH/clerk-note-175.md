# Clerk note 175 (2026-12-29, after round 174): pull requests 250 and 256 checked; entries C4.61 and C4.62; nothing under check; target B of the open list

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call. Sources (read them whole before writing): `contrib-checks/pr250/CHECK-A.md` (197 lines),
`CHECK-B.md` (230); `contrib-checks/pr256/CHECK-A.md` (250), `CHECK-B.md` (250);
`contrib-checks/compile-2026-12-29h/REPORT.md` (its section on pull request 250) and
`contrib-checks/compile-2026-12-29i/REPORT.md` (103 lines; recorded by the coordinator from the compile agent's
returned text, marked under its title); `contrib-checks/ASSIGNMENTS-2026-12-29h.md` (the section on 250) and
`contrib-checks/ASSIGNMENTS-2026-12-29i.md`; the contributions `contrib/lumen/tuple-loss/` and
`contrib/lumen/absolute-drift/` in the public working copy (read only); the entries C4.36, C4.44, C4.51 to C4.54,
C4.56, C4.57. The findings were posted on the two pull requests at 19:09 and 19:11 UTC on 2026-12-29. Where this
note and a report differ, follow the report and say so in your hand-back. Round 174 (C4.59, C4.60) is published; the
public repository is at `5d3d4780`; build on the files as they are now (`PUBLIC/OPEN.md` and `PUBLIC/publish.py`
were edited by the coordinator at 18:26 UTC: read them fresh).

**What is new in kind.** Two more parts of step (1) of target B (the bound on T of C4.52) are in Lean: the tuple
loss of the last pair of C4.36 §5.2 with the deadlines of C4.44 and the masked drift for small discrepancy (C4.61),
and the three estimates of (4) of C4.36 for one test with both discrepancy regimes (C4.62). C4.62's branch for
D < 1/10 is C4.61's `uniform_drift`. Neither changes a statement of the record; every constant is exp(O(n)) and the
estimates have no content at a size a computation reaches. Conjecture 4 is OPEN and nothing here bears on it.

**Under check after this round: nothing.** Issue 257 is a claim (`Balanced` and the two word tests of C4.57 derived
in Lean from the indexed test family of C4.48, with the inputs of the three estimates), acknowledged, open.
**In work here:** nothing.

## Entry C4.61 (above C4.60): Conjecture 4, the tuple loss of the last pair of C4.36 §5.2 in Lean with deadlines inside the block, its centred form, and the masked drift of one test for small discrepancy (the third inequality of (4)), under the hypotheses of C4.57 with constants exp(O(n)). Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 250 (`contrib/lumen/tuple-loss/`: NOTES.md, seven Lean modules `TupleMean`,
  `TupleEvents`, `TupleOverlap`, `TupleHits`, `TupleLoss`, `TupleDrift`, `TupleRate`, two scripts), merged
  `43b732d7` on 2026-12-29, for claim 249 (target B step (1)); checks `contrib-checks/pr250/CHECK-A.md`, `CHECK-B.md`
  (files `A/`, `B/`); compile `contrib-checks/compile-2026-12-29h/REPORT.md`. 38 public theorems, namespace
  `Lumen.Tuple`, all on the three standard axioms; no `sorry`. It builds on `LastHits` of C4.52 and `Avoidance` of
  C4.57 (imported, not copied).
- **Statement** (from section (j) of both reports and the compile report; the notes and Lean write i for the
  SHORTER depth, the record's step i − 1 → i is Lean's i → i + 1, the same j and the same n + 1 new pairs): for
  positive coprime p, R, b = pR, any legal frozen history of r lower and k word pairs (j = r + k, i = j + n,
  k + n + 1 ≤ m), under C4.57's hypotheses **`Balanced`** (at 2j with budget 2(n + 1): 3/4 ≤ u ≤ 1, D ≤ 1/10,
  40(n + 1) ≤ 3p, every bin within D of u), **`WordTests`** and **`Windows`**, for a test of arity ≤ n with distinct
  letters in each positive-weight atom, weights of sum ≤ 1 and arbitrary deadlines, A the number of coordinates with
  deadline > i, under the continued square-first draw of C4.51:
  |E[H_i − H_(i+1)] − 2A·H_j/(bu)| ≤ 2A·K_n·(D + 1/p)/(bu) + 4A²·9^(n+1)/b² (`expected_loss`); with also u = λ_j,
  2(i + 1) ≤ b and every deadline of an ordinary-centred test beyond i (`aligned`),
  −E − B₀ ≤ E[Z] + (2A/(bλ_j))·δ_j ≤ E (`restore`); with also |δ_j| ≤ D, |E[J·Z]| ≤ C_n·(D + 1/p)/b with J the
  survival through depth i (`uniform_drift`; C_n = 3n(K_n + 1) + 4n²(9^(n+1) + n + 1), `rateK`).
- **What it replaces**: C4.36 §5.2 with the deadlines of C4.44 §3.2 ("expected loss at the last pair is
  2k′H_j/(bλ_j) + O(C_n(D_j + 1/p)/b)"), and the third inequality of (4) for one test in the regime D < 1/10.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: proved as stated (A) and holding on every case reached (B); no error, no gap, no hypothesis
  that nothing satisfies, no difference from the recorded sentences.
- **Points for the record**: (i) `Balanced`, `WordTests`, `Windows` and |δ_j| ≤ D are hypotheses that no Lean
  statement derives (as at C4.57); u = λ_j with `Balanced` forces j ≤ b/8 (A). (ii) **`distinct`** matches the tests
  of C4.44, where repeats are discarded; the original tests of C4.36 §4 keep repeated digits and take this form
  only after the repeats are discarded, at a cost of O(n²/p) in the centre's mass (A). (iii) **`aligned`** is the
  caveat recorded at C4.52 (iii); `restore` and `uniform_drift` fail without it on enumerated cases (both).
  (iv) **sizes** (exact arithmetic, both): K_800 = 1.709·10^486, C_800 = 5.708·10^770, 10^1085 < C_1129 < 10^1086
  (B); C_n is dominated by the double-hit term 4n²·9^(n+1), charged at the scale 1/b through 1/b ≤ D + 1/p; kept as
  a separate term in 1/b² the coefficient on (D + 1/p)/b would be about 10^489.6 (B); `expected_loss` has content
  only for D + 1/p below about 5.8·10^(−487) and b above about 10^764.5 (A), `uniform_drift` only for D + 1/p below
  about 10^(−768) to 10^(−771) (A): vacuous at every size a computation reaches, consistent with the record's
  exp(O(n)). (v) **measured, exact, own programs**: R = 1 with every hypothesis holding, p from 100,003 to
  10^12 + 39, n = 1, 2, 3, 240 evaluations, about 650 times room (B); R = 1, p = 10^7 + 19, n = 1 to 3, 116, 76 and
  53 cases of the three statements (A); full enumeration at R = 2, 3, 4, 6 with p ≤ 13, n = 1, 2, OUTSIDE
  `Balanced`: 92 cases, 7,144 tests, the pathwise identities (`exact_loss`, the sandwich, `once`) with no violation;
  A = 0, already-lost tuples, deadlines strictly inside the block, expired used letters, double hits and equal final
  offsets reached (B). (vi) **mutants** that fail: factor 2 → 1; A counting every coordinate; deadline ≥ i; u
  dropped (only near j ≈ b/8, A); freshness demanded of expired letters; the statements without `aligned`. The A²
  term dropped cannot fail on a reachable case (double-hit mass about A²/b² against a remaining tolerance of at
  least 678·A/b² at R = 1). (vii) the contributed numbers reproduced: 14,928 and 21,088 positive paths, the gaps
  2/105, 0, 4/175, 1/42, the double-hit masses 79/6300 and 89/7560 (B); the 529 grouped branches (both).
  (viii) not checked by either: R > 1 and composite R with every hypothesis holding (needs n ≥ 3 and p ≥ 54
  together, out of reach of enumeration); the Lean proofs beyond their statements.
- **Must not state**: that the hypotheses hold or are derived for an indexed family, or that D is small anywhere;
  content at any reachable size; the first two inequalities of (4) (they are C4.62); the large-discrepancy regime
  (C4.62); the Taylor step; the bound on T; (6); the chain; anything on conjecture 4 beyond "open".
- **Rule slips** (log line only): referee A one step with two short excerpts in one call, the compile report read
  nine lines past its section, one failed first run whose error text was overwritten by the next run, parts of
  imported files read with a stream editor; referee B one read that overran into the next entry and one search
  that printed other entries' headings. Both referees kept a reading log (`A/READING-LOG.md`, `B/READING-LOG.md`).

## Entry C4.62 (above C4.61): Conjecture 4, the three estimates of (4) of C4.36 in Lean for one test along the continued draw: the pathwise bound, the absolute mean, and the masked drift in both discrepancy regimes, with the earlier-block bound and the second moment; the absolute inputs of the Taylor step. Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 256 (`contrib/lumen/absolute-drift/`: NOTES.md, three Lean modules `AbsoluteStep`,
  `AbsoluteMean`, `AbsoluteDrift`, two scripts), merged `56703413` on 2026-12-29, for claim 255 (target B step (1));
  checks `contrib-checks/pr256/CHECK-A.md`, `CHECK-B.md` (files `A/`, `B/`); compile
  `contrib-checks/compile-2026-12-29i/REPORT.md`. 15 public theorems, namespace `Lumen.Absolute`, all on the three
  standard axioms; no `sorry`. It builds on `LastHits` of C4.52, `FinalHits` of C4.53 and `TupleMean`, `TupleRate`
  of C4.61 (imported, not copied).
- **Statement** (from section (k) of both reports and the compile report; the same indices as C4.61): for coprime
  p, R, b = pR, k + n + 1 ≤ m, j = r + k, i = j + n, a frozen legal history with at most ⌊p/2⌋ uses of any bin,
  3(⌊p/2⌋ + 2(n + 1)) ≤ 2p, R ≤ p^n and 2(i + 1) ≤ b, for any test (arity a, weights of sum ≤ 1, either centre, any
  deadlines, repeated letters allowed), Z = δ_(i+1) − δ_i along the continued draw of n + 1 pairs, M ≥ 0 with the
  total weight of the atoms sharing a letter in a coordinate at most M/p (`ChargeBound`), P = 2a(M + 1),
  C = (2 + 4·9^(n+1))·a: −2aM/p ≤ Z ≤ 2a/b and |Z| ≤ P/p on every path (`range_change`, `pointwise`);
  E|Z| ≤ C/b, without `ChargeBound` (`absolute_mean`); E[Z²] ≤ PC/(pb) (`second_moment`); |δ_(j+n) − δ_j| ≤ nP/p on
  every continuation that agrees at the frozen depth, under 2(j + n) ≤ b (`earlier_block`); and
  |E[J·Z]| ≤ G·(D + 1/p)/b with G = max(C_n, 10C) and J the survival through the first n new pairs: for D ≥ 1/10
  with nothing more (`large_drift`, with 10C), for D < 1/10 under the hypotheses of C4.61's `uniform_drift`
  (`four`, which states the three estimates together under `ChargeBound`).
- **What it replaces**: the three inequalities of (4) of C4.36 §§5 to 6 with C4.44 §3.2, for one test.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: proved as stated (A) and holding on every case reached (B); no error, no gap, no hypothesis
  that nothing satisfies, no difference from the recorded sentences.
- **Points for the record**: (i) **dependence**: only the branch D < 1/10 of the third estimate rests on C4.61's
  `uniform_drift`; everything else uses from C4.61 only `av` and its order and linearity rules (both). (ii) `four`
  assumes `ChargeBound` for all three conclusions; the forms without it are the stand-alone `absolute_mean` and
  `large_drift` (A; the compile report). (iii) `ChargeBound` is the record's mass bound per coordinate and letter,
  not an added hypothesis; a bound per atom is not enough (examples of both); the +1 of P is needed (attained at
  M = 0, R = 1 with an ordinary centre of arity one). (iv) `ChargeBound`, `Balanced`, `WordTests`, `Windows`,
  `distinct`, `aligned` are hypotheses, not derived: for the record's tests they are the indexed family (claim
  257). (v) **sizes** (exact, both): at n = a = 800, C has 768 digits, 10C < C_800, 10^770 < G = C_800 < 10^771; at
  a = n, G = 10C for n ≤ 9 and G = C_n from n = 10 (A); for D ≥ 1/10 the third estimate is a consequence of the
  second; for D < 1/10 it says more than E|Z| ≤ C/b only when D + 1/p < C/G, which is 1/800 at n = a = 800 (A);
  E|Z| ≤ C/b has content only for b > C > 10^767 (A). (vi) **measured, exact, own programs**: 20 draw cases, R from
  1 to 4, n from 0 to 2, 5,449 checks of the estimates and 2,623,212 checks of the path bounds, 2(i + 1) = b
  included, no failure; `pointwise` and `earlier_block` attained; `absolute_mean` at most 1/12 and `second_moment`
  at most 1/19 of the bound; the branch D < 1/10 with every hypothesis on 56 rows, all at R = 1, measured at most
  4.18 against G ≥ 1352 (B); 12,506 pathwise checks (A). (vii) **mutants** that fail: P without the +1; the upper
  end a/b; the lower end −aM/p; `ChargeBound` per atom; `earlier_block` with (n − 1)·P/p. Two cannot fail on a
  reachable case: C with one slot (measured at most 0.16 of it), and the mask through the last pair (as an
  inequality it follows from the second estimate; its value differs in 114 cases). (viii) the contributed numbers
  reproduced by a separate program (B): Pr(J = 1) = 5/21 and 13/216 after the last pair at (33, 2, 2, 13),
  E[JZ] = −5011/388773 against −1171/1646568 with the later mask, 9/38 at j = 14, 1836/14045 at p = 53; referee A
  did not recompute the draw figures and notes that the expectation assertions of `check.py` are vacuous except in
  its last row. (ix) **for the Taylor step** of C4.36 §6 the four absolute inputs are present in the form that
  argument uses (`pointwise`, `earlier_block`, `second_moment`, `absolute_mean`) (A). (x) not checked by either: the
  branch D < 1/10 at R ≥ 2 (`Windows` needs n ≥ 3 with p ≥ 54); the Lean proofs beyond their statements.
- **Must not state**: the indexed family (that `ChargeBound`, `Balanced`, `WordTests`, `Windows` hold for every
  test); the Taylor step; the bound on T; (6); the chain; content at a reachable size; anything on conjecture 4
  beyond "open".
- **Rule slips** (log line only): referee A read the whole notes before its first paper (disclosed there), one
  clock time taken in the call before, one short edit program without the wrapper; referee B one start on the other
  machine that was not detached (the harness moved the call to the background and left an empty task file under the
  temporary folder of this machine), three early looks and many clock readings while waiting, then its runs in the
  foreground one at a time, some clock times taken in the call before; the compile agent's write of its report was
  declined by the harness and the report was recorded by the coordinator (103 lines, text unchanged).

## Dated pointers (the log allows them), one sentence each, dated 2026-12-29

- At **C4.57**: (5) is applied to every live coordinate of a tuple in C4.61 (the tuple loss of §5.2 and the drift
  for small discrepancy).
- At **C4.53**: its coarse bound gives the absolute mean and the second moment of the change of a test (C4.62) and
  the double-hit term of the tuple loss (C4.61).
- At **C4.52**: of the bound on its signed term T, the tuple loss with the masked drift for small discrepancy
  (C4.61) and the three estimates of (4) for one test in both regimes (C4.62) are in Lean; T itself is not bounded:
  the indexed family, the Taylor step and the sum over tests remain.
- At **C4.36**: its §5.2 with the deadlines of C4.44, and its three inequalities (4) for one test, are in Lean
  under hypotheses on the frozen history that Lean does not derive (C4.61, C4.62).

## Other public files (current state only; no "new" notes)

- `PUBLIC/OPEN.md`: the stamp; 1(e): "Claimed:" stays issue 257 as written; the sentence "Under check (merged, not
  recorded): …" goes (nothing is under check; say so in the form the file used before: "Under check: nothing.");
  "In work here:" nothing; "Pull requests 46 to 256 are checked and recorded"; the claim sentence stays "up to
  issue 255"; the list of contributed results gets two bullets. **Target B, in place** (its length as now, at most
  two lines more): the count of steps of C4.36's sections 3 to 7 in Lean becomes fourteen (C4.45 to C4.54, C4.56,
  C4.57, C4.61, C4.62); in "Left, in order: (1) the bound on T": in Lean also the tuple loss of the last pair with
  the drift for small discrepancy (C4.61) and the three estimates of (4) for one test in both regimes (C4.62);
  claimed `Balanced` and the two word tests derived from an indexed test family (issue 257); then the Taylor step
  (its four absolute inputs are in Lean, C4.62) and the bound on T itself; the sentence on the constants: every
  constant so far is exp(O(n)) (about 10^486 at n = 800 for (5), about 10^771 for the drift). (2) and (3) as they
  are. **Target A**: unchanged.
- `PUBLIC/README.md`: the conjecture-4 section only where it counts or lists the steps of the chain in Lean (the
  same replacement, one or two clauses); row 4 of the 12-line table unchanged; 12/12 after.
- `PUBLIC/DEAD-ENDS.md`: nothing, unless you find a sentence these entries make false.
- `PUBLIC/publish.py`: under the referee-work comment remove `"contrib-checks/pr250/",` and
  `"contrib-checks/pr256/",` (if no entry is left under that comment, keep the comment line and an empty list as
  the file's form allows; do not restructure); `contrib-checks/compile-2026-12-29i/` goes out with this round; the
  IDs C4.61 and C4.62. Nothing else.
- LEDGER (`| DAN12 |` row: last clause true: nothing under check, issue 257 claimed and open, nothing in work
  here), JOURNAL (one dated bullet under the head entry "2026-12-29: daily cycle 50"), the document of record.

## Rules for this round (as always, and)

- No model name in a published file ("Contributor: Lumen, model GPT-6" is allowed where the contribution says it);
  no login name, home path, brief name or leg name.
- Level words for both entries: "proved in Lean, contributed, compiled here unmodified; statements audited twice
  against the recorded text". Every sentence on C4.61 and on the D < 1/10 branch of C4.62 names the hypotheses
  (`Balanced`, `WordTests`, `Windows`) or says "under the hypotheses of C4.57". No sentence says that T is bounded,
  that the hypotheses are derived, or that an estimate has content at a reachable size. Conjecture 4 is OPEN; for
  C4.55 only "on paper, conditional, asymptotic, read here only".
- One file of the folders that go public holds the word "Refuted" in a sentence about a referee's own expectation
  (`contrib-checks/pr250/A/FIRST.md`, line 35): leave the file as it is; the coordinator knows of that one hit of
  the wording check.
- Before-copies in `RECORDER-SCRATCH/before-2026-12-29/` with the suffix `.r175`; your log appended to
  `RECORDER-SCRATCH/clerk-2026-12-29.md`; the staging lint under `timeout 120`, nice 19; dry run only, no push.
- Hand-back (at most 20 lines): what you wrote where; every place where you followed a report against this note;
  the dry run's list of changed and added paths; lint results.
