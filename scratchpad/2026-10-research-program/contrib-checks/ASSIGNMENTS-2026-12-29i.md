# Assignments, 2026-12-29, ninth batch (pull request 256; merged 18:24 UTC, public repository at `56703413`; written 18:26 UTC on 2026-12-29)

Brief: `contrib-checks/BRIEF-CHECK.md`. **These parts of `contrib-checks/ASSIGNMENTS-2026-12-29b.md` are in force
word for word: its opening paragraph (lines 3 to 18: machines and rules, through the section of
`ASSIGNMENTS-2026-12-26.md` it names), its paragraphs on formalisations, on the two referees' methods, on `FIRST.md`
and on the compile report (lines 23 to 47), its section "What is recorded" (lines 49 to 78) and its section
"Verdicts".** Read them first. Other referees may share the M4: the busy count decides, not this sentence. The
compile report of this batch is `contrib-checks/compile-2026-12-29i/REPORT.md`; if it exists when your verdicts
are written, compare it with your reading and say so; do not wait for it.

| Pull request | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|
| 256 | `absolute-drift` | `NOTES.md` (203), three Lean modules (297 lines: `AbsoluteStep` 106, `AbsoluteMean` 110, `AbsoluteDrift` 81), `check.py` (185), `reproduce.sh` (82) | `contrib-checks/pr256/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr256-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written. **Treat
every claim as wrong until you have checked it.**

## What is recorded, in addition

The section "What is recorded, in addition" of `contrib-checks/ASSIGNMENTS-2026-12-29h.md` (its lines 21 to 45) is
in force (C4.57, C4.58, C4.55 and, through the section it names, C4.50 to C4.56). Recorded since (entries in
`EXPERIMENTS.md`): **C4.59** (pull request 252: the per-value form of the trial statement of C4.58 in Lean) and
**C4.60** (pull request 254: the bin statement of C4.44 §5 written out, D6 as one written statement); neither is
used by this pull request.

**Pull request 250 (`contrib/lumen/tuple-loss/`, namespace `Lumen.Tuple`) is merged and compiled here (38
theorems on the three standard axioms, `contrib-checks/compile-2026-12-29h/REPORT.md`) but NOT refereed and NOT
recorded.** This pull request imports its `TupleMean` and `TupleRate` and uses its `uniform_drift` in one branch.
You do not referee pull request 250. You do say exactly which statements of it this pull request uses, with which
hypotheses, and which of the three estimates below would stand if `uniform_drift` were withdrawn. Do not read
`contrib-checks/pr250/`.

The open-items file (`OPEN.md`) lists under target B step (1): "the two absolute bounds and both discrepancy
regimes of (4)" (claim 255, this pull request), then `Balanced` and the two word tests from an indexed test family
(claimed since, issue 257: not part of this batch), the Taylor step, and the bound on T itself. Conjecture 4 is
decided by nothing in this batch, and the contribution says so.

## Pull request 256, `absolute-drift` (claim 255; target B step (1): the three estimates of (4) of C4.36 for the continued draw)

The notes claim, proved in Lean (15 theorems, namespace `Lumen.Absolute`, on `LastHits` of C4.52, `FinalHits`
of C4.53 and `TupleMean`, `TupleRate` of pull request 250): b = pR with p, R positive and coprime; r lower
pairs and k pairs of two words of length m frozen, k + n + 1 ≤ m, j = r + k, i = j + n, the step i → i + 1; the
2j frozen letters nonzero and distinct with at most ⌊p/2⌋ uses of any bin; 3(⌊p/2⌋ + 2(n + 1)) ≤ 2p, R ≤ p^n,
2(i + 1) ≤ b; the continued draw, square before cube, for n + 1 more pairs; J the survival through the first n new
pairs (no test on the last pair); a test of arity a with atom weights w_v ≥ 0 of sum w ≤ 1, letters d_vq, deadlines
t_q; δ_l = H_l minus its centre (weighted or ordinary), Z = δ_(i+1) − δ_i; M ≥ 0 with Σ_(v: d_vq = y) w_v ≤ M/p for
every coordinate q and letter y (`ChargeBound`); P = 2a(M + 1), C = (2 + 4·9^(n+1))·a, F_n = `Tuple.rateK n`,
G = max(F_n, 10C). Then (`four`): |Z| ≤ P/p on every path; E|Z| ≤ C/b (without `ChargeBound`); |E[JZ]| ≤
G·(D + 1/p)/b, for D ≥ 1/10 with nothing more, for D < 1/10 under the hypotheses of `uniform_drift` (`Balanced`,
`WordTests`, `Windows`, |δ_j| ≤ D, a ≤ n, distinct letters in each positive-weight atom, every deadline of an
ordinary-centred test beyond i). Also `range_change` (−2aM/p ≤ Z ≤ 2a/b), `earlier_block` (|δ_i − δ_j| ≤ nP/p)
and `second_moment` (E[Z²] ≤ PC/(pb)). Left by its own account: the indexed family, the exponential Taylor
estimate, the bound on T. Points (A by derivation from the sources, B by exact evaluation with programs of its own
written from the recorded text):

- **(a) Statement audit.** Every definition and theorem of the three modules (`marginal`, `ChargeBound`, `charge`,
  `marginal_nonneg`, `charge_bound`, `charge_loss`, `center_step`, `range_change`, `pointwise`, `earlier_block`;
  `expected_charge`, `abs_mask`, `normalized`, `expected_lost`, `coarse`, `absolute_mean`; `constant`,
  `large_drift`, `second_moment`, `four`) beside the recorded sentence it is to replace: (4) of C4.36 §§5 to 6
  (`contrib/lumen/offset-words/NOTES.md`) and C4.44 §3.2 (`contrib/lumen/low-sampler/NOTES.md`). Write the three
  inequalities of (4) out as the record has them and say which Lean statement carries which. The notes say the
  papers use i for the LONGER depth and Lean for the shorter: check the index of every depth, of the mask and of
  the deadlines against that. Which draw, from which frozen history, with which mask.
- **(b) The mass hypothesis.** `ChargeBound`: is the bound on the total weight of atoms sharing a coordinate value
  what (4) of the record assumes, or an added hypothesis; what M is for the tests the record applies (4) to; the
  notes' remark that a bound per atom is not enough (make the example); M = 0 with an ordinary centre of arity one
  (|Z| = 2/p at R = 1): why P has the +1.
- **(c) The pathwise bounds.** `charge_loss` without a disjointness assumption (a lost atom has a live coordinate
  equal to one of the last two letters; weights counted at least once); `center_step` (the centre drop between 0
  and 2a/b: where 2(i + 1) ≤ b enters); `range_change`, `pointwise`; `earlier_block` by telescoping: over which
  steps, on which continuations ("agreeing at the frozen depth").
- **(d) The mean.** `expected_charge`, `expected_lost`, `absolute_mean`: C = (2 + 4·9^(n+1))·a from C4.53's bound
  2·9^(n+1)/b for either last slot hitting a named letter, both slots, a coordinates, and the centre term; that it
  needs no balance, no word test and no `ChargeBound`; its hypotheses beside those of C4.53's `final_hits` (anything
  added or dropped); equal final offsets.
- **(e) The masked drift.** `abs_mask` (|E[J·f]| ≤ E|f| although J and Z may be correlated); `large_drift`
  (D ≥ 1/10, equality included: 1 ≤ 10(D + 1/p)); `four` for D < 1/10: the hypotheses of `Tuple.uniform_drift` as
  the compile report of the last batch prints them, one by one, against what `four` assumes and passes on; the mask
  `Continue.mask x (k+n)` inside a run of n + 1 pairs starting at k: is that "survival through the first n new
  pairs, the frozen history included", and is that the J of the record's (4); the constant `constant n a` =
  max(`rateK n`, 10·`coarse n a`).
- **(f) What the Taylor step needs.** `second_moment` and `earlier_block` are offered as "absolute inputs to the
  exponential argument": from C4.36 §6, which absolute inputs does that argument use, and are these they (form,
  constants, the depth they are taken at)? What is still missing for the bound on T after this.
- **(g) Sizes.** At n = a = 800 in exact arithmetic: C (768 digits by the notes), 10C against F_n, 10^770 < F_n <
  10^771. For which b, p, D does each of the three estimates have content.
- **(h) The claim's rules** (issue 255): the actual continued square-first draw, the earlier survival mask and both
  centre conventions; deadlines in the block; boundary cases, cap crossings and equal offsets by exact
  enumeration; no balance or word-test estimate imported into the coarse case; the test-family derivation and the
  Taylor step kept separate; the combined statement depends on pull request 250. Met or not, one by one.
- **(i) Your own programs** (exact fractions, small cases, on the M4): the continued draw by full enumeration with
  tests of both centre conventions, deadlines inside the block, repeated letters, expired coordinates, zero arity,
  zero mass; the three estimates and `range_change`, `earlier_block`, `second_moment` on every case you reach.
  Mutants that must fail: P without the +1; C with one slot (2·9^(n+1) in place of 4·9^(n+1)) if a case can reach
  it; the upper end 2a/b replaced by a/b; the lower end −2aM/p replaced by −aM/p; `ChargeBound` per atom in place
  of per coordinate value; the mask taken through the last pair; `earlier_block` with (n − 1)·P/p. If a mutant
  cannot fail on any case you can reach, say why and how much room the bound has.
- **(j) The contributed `check.py`** (read, not run): its seven rows (groups 12, 54, 476, 476, 229, 229, 229); what
  is tested and what is vacuous; its numbers reproduced where your program covers the case: Pr(J = 1) = 5/21 and
  survival 13/216 after the last pair at (p, R, n, j) = (33, 2, 2, 13); E[JZ] = −5011/388773 against −1171/1646568
  with the later mask; 9/38 at j = 14; the starting discrepancy 1836/14045 at p = 53.
- **(k) The record.** The sentence the record may state, with every hypothesis named and the sizes; which part
  rests on the unrefereed `uniform_drift`; what it must not state: the indexed family, the Taylor step, the bound
  on T, (6), the chain, conjecture 4 (OPEN; C4.55 is on paper, conditional, asymptotic, read here only, and no
  stronger word is used for it).

## The compile (report `contrib-checks/compile-2026-12-29i/REPORT.md`)

The three contributed Lean modules, unmodified, against our Mathlib, on eventeo in `~/research/compile1228d/`, by
the agent that made it, on top of the contributed modules built there (107 in the common folder after the last
batch; count them and say so if the number differs). READ `reproduce.sh` (do not run it or any contributed
script; it offers `lake exe cache get` under a variable: never that). The scan of the brief's rule 5 over the
three files first. One file at a time under `flock ~/research/pr-lean.lock`, warnings as errors, each in the
foreground with a timeout under ten minutes, each in a call of its own. The modules import `LastHits` (C4.52),
`TupleMean` and `TupleRate` (pull request 250): the built ones, source hashes compared. Order `AbsoluteStep`,
`AbsoluteMean`, `AbsoluteDrift`; then `Check256.lean`: `#check` and `#print axioms` of every public theorem (15
by the notes' count) and `#print` of every definition. Hold file `~/research/keep-up.compile1229i` first thing; at
the end remove it and run `bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 150 LINES counted with
its blank lines: exit code, warnings, wall time per file; versions; sha256 of every file; axioms (one line if all
are the three standard ones, every exception by name); **in full as Lean prints them, and then in ordinary
mathematics: `ChargeBound`, `charge_loss`, `range_change`, `pointwise`, `earlier_block`, `absolute_mean`,
`large_drift`, `second_moment`, `constant`, `four`**, and beside `four` the statement of `Lumen.Tuple.uniform_drift`
as Lean prints it; every other public declaration in one line; differences from the notes' own account. Never
`lake update`, never `lake exe cache get`, never a `lake build` of Mathlib. Name no other agent's files or work
on that machine. If the harness declines the write of the report, the report is returned as text and not written
another way.
