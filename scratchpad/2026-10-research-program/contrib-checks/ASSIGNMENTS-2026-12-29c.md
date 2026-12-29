# Assignments, 2026-12-29, third batch (pull request 238; merged 06:05 UTC, public repository at `0e31e8e8`; written 06:07 UTC on 2026-12-29)

Brief: `contrib-checks/BRIEF-CHECK.md`. **These parts of `contrib-checks/ASSIGNMENTS-2026-12-29b.md` are in force
word for word: its opening paragraph (lines 3 to 18: machines and rules, through the section of
`ASSIGNMENTS-2026-12-26.md` it names), its paragraphs on formalisations, on the two referees' methods, on `FIRST.md`
and on the compile report (lines 23 to 47), its section "What is recorded" (lines 49 to 78) and its section
"Verdicts".** Read them first. Two other referees and one author share the M4 today. The compile report of this
batch is `contrib-checks/compile-2026-12-29c/REPORT.md`; if it exists when your verdicts are written, compare it
with your reading and say so; do not wait for it.

| Pull request | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|
| 238 | `moving-centres` | `NOTES.md` (210), six Lean modules (580 lines: `Variation` 74, `Coordinates` 125, `CentreStep` 76, `LastHits` 103, `DrawStep` 65, `SignedStep` 137), `check.py` (102), `reproduce.sh` (58) | `contrib-checks/pr238/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr238-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written. **Treat
every claim as wrong until you have checked it.**

## What is recorded, in addition

**C4.48** = pull request 230 (`contrib/lumen/signed-sums/`: `Family.Test`, `Family.center`, `Family.temperature`,
`Family.block`, `signed_original`, `signed_variable` in `ViaDraw.lean`; checks `contrib-checks/pr230/CHECK-A.md`,
`CHECK-B.md`; the compile report `contrib-checks/compile-2026-12-28d/REPORT.md` prints them). **C4.49** = pull
request 232 (`adjacent-draws/`: `history_eq`, `paid`, `prefix_law`; `contrib-checks/pr232/`). **Pull requests 234
and 236 are merged and under check, nothing of them is recorded yet**: `contrib-checks/pr236/CHECK-A.md` and
`contrib-checks/compile-2026-12-29b/REPORT.md` exist (the latter prints `Lumen.Continue.across` and `exponential`
as Lean elaborates them) and may be read; referee A on 236 found no error and names three limits, of which (L2)
matters here: `across` holds per lower root, and the statement that its root average is the difference of the two
`drawn` expectations was a theorem nowhere. This contribution uses `Continue.exponential` and says it needs
nothing from 234. What the record's text says about the centres: C4.36 (`offset-words/NOTES.md`) §4 (the tests),
§5 (the drift, the display (4), S_− and S_+, the centred test δ), §6 (the single exponential and the recurrence
(6)); C4.44 (`low-sampler/NOTES.md`) §3.2 (the drift with cutoffs inside a block, the weighted product with
deadlines, the error of order k²(n+1)/b²). Both reports on 232 and referee A on 236 name "moving the tests' centre
from the shorter depth to the longer" as the step after the continued draw: **how much of that step this
contribution delivers, and whether its statements are the ones (4) and (6) need, is the main question.**
Conjecture 4 is decided by nothing in this batch, and the contribution says so.

## Pull request 238, `moving-centres` (claim 237; target B step (2): moving the tests' centre across a depth step)

The notes claim, proved in Lean (37 theorems, namespace `Lumen.Moving`): the exact update of both centres of
C4.48's `Family.Test` (the ordinary power λ^k and the weighted product with deadlines) across one depth step, with
a two-sided first-order estimate (1) whose error is at most 4·W·a·(k−1)(i+1−j)/b²; the exact loss of the actual
test across the step, a tuple counted once when both new letters hit; the signed increment with each centre at its
own depth; and (3), the comparison V_(i+1) − V_i ≤ T + two projection errors on the original weighted roots, with
`fixed_estimate` and `variable_estimate` paying the projection errors through C4.48. Left open by its own account:
the signed continued-draw term T of (2), the hit probabilities of (4) and (5), the exponential estimate for (6).
**The notes write i for the SHORTER depth; the record writes i for the longer.** Points for both referees (A by
derivation from the sources, B by exact evaluation with programs of its own):

- **(a) Statement audit.** Set each named statement (`ratio`, `first_step`, `block_bound`, `correction`,
  `variation`, `remainder`, `letter_step`, `alive_step`, `exact_loss`, `actual_change`, `sandwich`, `payoff_eq`,
  `dev_eq`, `as_paid`, `one_root`, `draw_step`, `slot_step`, `signed_step`, `space`, `depth_succ`,
  `fixed_estimate`, `variable_estimate`) beside the recorded sentence it is to replace, with the shift of the depth
  index made explicit in every line. Are `Family.Test` and `Family.center` used as C4.48 defines them, or are there
  copies with a different convention? Which coordinates count as active at the step i → i+1 (the notes: deadline
  d_q > i; the claim's rule: "deadline at least i at the step from i−1 to i"): is this the record's cutoff in C4.44
  §3.2, on the same side? Does the ordinary centre ignore deadlines while the membership test uses them, and is
  that what C4.36 §5 does?
- **(b) The deterministic estimate (1).** Re-derive `variation` and `remainder` (the insertion identity
  E_new = h·E + (h−f)(F−G) + (f−g)(H−G) and the induction), then `ratio`, `first_step`, `block_bound`,
  `correction`: constants 2Wa/b, 2Wk(i−j)/b, 4Wa(k−1)(i+1−j)/b²; the hypothesis 2(i+1) ≤ b and the lower bound
  λ_j ≥ 2/b used for the division (is it the density bound the claim's rules ask for, and is it enough where (4)
  divides?); the cases k = 0, k = 1, all factors frozen, weight 0, λ_(i+1) = 0; both signs of (1); how sharp the
  constant 4 is; whether "of order k²(n+1)/b², uniformly for variable k" is what C4.44 §3.2 needs.
- **(c) The actual loss.** `exact_loss` (H_i − H_(i+1) = L_i): the alphabet at depth min(i, d_q), a tuple with two
  hits counted once, a tuple already missing at i, deadlines 0, i and i+1, illegal paths, a tuple list with
  repeats. `actual_change` and `sandwich`: is Z the record's last change of the centred test, with the square
  before the cube and the path indices 2i and 2i+1? `payoff_eq`: is `Law.exponentialTest` at its terminal depth
  exactly exp(t·δ_i) with the centre of THAT depth? `dev_eq`: the short test depends only on the shared letters
  (the hypothesis `across` needs).
- **(d) The comparison (2), (3).** `one_root`, `as_paid`, `draw_step`: do they state the root average that referee
  A on 236 found missing (the average over the lower roots a₀ + p·a, 0 ≤ a < p^(j−1); what happens at j = 0 under
  natural subtraction)? Are the two sides the C4.47 `drawn` expectations at depths i+1 and i with widths m, m′ and
  frozen depth j = i − n on both? `slot_step`, `signed_step`: V_d = `originalSum` is which sum of the record (which
  slots, both signs, which family), and are the two `pairedGap` sums exactly C4.48's? "The same family and the same
  temperature t at both depths": is that what the record's §6 uses, or does the record's temperature depend on the
  depth? One-sidedness: (3) bounds V_(i+1) − V_i above only; is that the direction (6) needs?
- **(e) The two estimates.** `fixed_estimate`, `variable_estimate`: V_(i+1) ≤ V_i + T + 2E with E ≥ 0 and
  E^(1000N) ≤ 1/p^i. List every hypothesis; recompute the thresholds (ln p ≥ 76,140,000 at n = 800; 10⁴(A+1)²(n+46)
  in the variable case; i ≥ exp(2·ln p/5); 2(i+1) ≤ b; p prime, p ≥ 5; K ≤ ln p/100) against C4.48's own (reports
  on 230) and say whether the set of (p, R, i, s) that satisfies them all is non-empty, and where it lies relative
  to the ranges of C4.36, C4.37 and C4.44 (R² ≤ p^15 with n = 800; R ≤ p^A with `Family.block A`). `space`: the spare
  condition ⌊p/2⌋ + 2(n+1) + 1 ≤ p from the thresholds. `depth_succ`: the projection bound at the second depth.
- **(f) What is delivered and what is left.** Which sentences of C4.36 §5 and §6 and of C4.44 §3.2 are now Lean
  statements, on which ranges; what they rest on (236 standing, 228, 230, 232). What is left of target B, in the
  order a formalisation would have to proceed: the bound on T (the hits (4), (5), the Taylor step), (6) to (8),
  §6.2, the summation of §7, C4.37's transfer.
- **(g) The claim's rules** (issue 237, as the contributor wrote them): active coordinates exactly those with
  deadline at least i at the step from i−1 to i, the ordinary centre independent of deadlines; subprobability
  weights including zero and the empty product; deadlines at j, inside the block and at either endpoint; an
  explicit uniform quadratic remainder on the scale arity²·block length/b² with a stated positive lower bound on
  the density used for division; small rational examples with both signs; a missing link isolated if the interface
  or rate fails. Met or not, one by one.
- **(h) Your own programs** (exact rationals, small cases, written from the Lean definitions for A and from the
  recorded definitions for B): both centres across a step with deadlines at 0, j, inside the block, i, i+1 and
  beyond; both sides of (1) and how close the upper side comes; `exact_loss` with double hits and repeated tuples;
  the signed increment. Mutants that must fail: a deadline equal to i counted as active; a = k for the weighted
  centre whatever the deadlines; the ordinary centre made to respect deadlines; the upper constant of (1) halved;
  the lower side of (1) reversed; a double hit counted twice; the new centre used for the old membership test.
  If a mutant of this list cannot fail, say why.
- **(i) The contributed `check.py`** (read, not run): what it really tests, what is vacuous or circular in it, and
  whether its numbers (46,464 centre cases, 12,810 with no active factor, 21,222 with positive error, 7,680 wrong
  updates under the deadline mutant, 13,392 signed cases, 16 double hits) are reproduced by your own count where
  your program covers the same cases.
- **(j) The record.** The sentence the record may state (given a clean compile and given that 236 stands), with
  ranges and conditions, and what it must not state: the bound on T, (4), (5), (6), the chain, conjecture 4.

## The compile (report `contrib-checks/compile-2026-12-29c/REPORT.md`)

The six contributed Lean modules, unmodified, against our Mathlib, on eventeo in `~/research/compile1228d/`, by the
agent that made it, on top of the sixty-eight modules built there (the six import `Terms` and `ViaDraw` of pull
request 230, `Shared` of 232 and `Across` of 236: the same sources, hashes compared). No new module name is among
the sixty-eight: check that before copying, and if one is, stop and report (never rename a contributed file).
READ `reproduce.sh` (do not run it or any contributed script; it offers `lake exe cache get` under a variable:
never that). The scan of the brief's rule 5 over the six files first. Order, one file at a time under
`flock ~/research/pr-lean.lock`, warnings as errors, each in the foreground with a timeout under ten minutes, each
in a call of its own: `Variation`, `Coordinates`, `CentreStep`, `LastHits`, `DrawStep`, `SignedStep`; then one
check file of ours, `Check238.lean`, with `#check` and `#print axioms` of every public theorem (37 by the notes'
count) and `#print` of the definitions named below. Hold file `~/research/keep-up.compile1229c` first thing; at
the end remove it and run `bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 250 LINES (the last
one had 343: use tables and one line per hypothesis list, not one bullet per hypothesis): exit code, warnings,
wall time per file; versions; sha256 of every file; axioms (one line if all are the three standard ones, every
exception by name); **in full as Lean prints them, and then in ordinary mathematics: the definitions
`Lumen.Moving.step`, `amp`, `age`, `coord`, `moves`, `active`, `linear`, `budget`, `alive`, `hit`, `value`, `lost`,
`dev`, `change`, `payoff`, `exponential`, `contribution`, `originalSum`, `changes`, `Estimate`, and
`Lumen.Family.center`; the theorems `variation`, `remainder`, `ratio`, `first_step`, `block_bound`, `correction`,
`exact_loss`, `actual_change`, `sandwich`, `payoff_eq`, `dev_eq`, `as_paid`, `one_root`, `draw_step`, `slot_step`,
`signed_step`, `space`, `depth_succ`, `fixed_estimate`, `variable_estimate`** (if a name lives elsewhere or does
not exist, say so and give the nearest); every other public declaration in one line; differences from the notes'
own account. Never `lake update`, never `lake exe cache get`, never a `lake build` of Mathlib. Name no other
agent's files or work on that machine. If the harness declines the write of the report, the report is returned as
text and not written another way.
