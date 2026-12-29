# Assignments, 2026-12-29, fourth batch (pull request 240; merged 06:55 UTC, public repository at `180458e3`; written 06:57 UTC on 2026-12-29)

Brief: `contrib-checks/BRIEF-CHECK.md`. **These parts of `contrib-checks/ASSIGNMENTS-2026-12-29b.md` are in force
word for word: its opening paragraph (lines 3 to 18: machines and rules, through the section of
`ASSIGNMENTS-2026-12-26.md` it names), its paragraphs on formalisations, on the two referees' methods, on `FIRST.md`
and on the compile report (lines 23 to 47), its section "What is recorded" (lines 49 to 78) and its section
"Verdicts".** Read them first. One other referee may share the M4 today. The compile report of this batch is
`contrib-checks/compile-2026-12-29d/REPORT.md`; if it exists when your verdicts are written, compare it with your
reading and say so; do not wait for it.

| Pull request | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|
| 240 | `final-hits` | `NOTES.md` (150), five Lean modules (386 lines: `Likelihood` 87, `Proposal` 98, `ExactHit` 88, `Comparison` 60, `FinalHits` 53), `check.py` (105), `reproduce.sh` (55) | `contrib-checks/pr240/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr240-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written. **Treat
every claim as wrong until you have checked it.**

## What is recorded, in addition

**C4.50** = pull request 234 (`contrib/lumen/narrow-words/`, namespace `Lumen.Narrow`: `words`, `ordinary`,
`counts`, `residue`, `mem_band`, `mem_shift`, `place`; checks `contrib-checks/pr234/`). **C4.51** = pull request 236
(`continued-draw/`, `Lumen.Continue`: `run`, `retained`, `at_most_three`, `across`, `exponential`; checks
`contrib-checks/pr236/`; compile `contrib-checks/compile-2026-12-29b/REPORT.md` prints them). **C4.52** = pull
request 238 (`moving-centres/`, `Lumen.Moving`; checks `contrib-checks/pr238/`; compile
`contrib-checks/compile-2026-12-29c/REPORT.md`): the recurrence (6) of C4.36 reduced to a signed term T, which is
not bounded. All three: proved in Lean, contributed, compiled here unmodified, statements audited twice against the
recorded text. Earlier: C4.47 (`projected-draw/`: the path in letter order, `value`, `freeze`, `turn_step`), C4.49
(`adjacent-draws/`: `roll`). What the record's text says about the hits of the last pair: C4.36
(`offset-words/NOTES.md`) §5.1 (the density of the first n pairs of the continued draw relative to reference words,
the single hit of order 1/b, the double hit of order 1/(bp)) and the display (4); C4.44 (`low-sampler/NOTES.md`)
§3.2. The open-items file (`OPEN.md`, target B, step (1)) lists what a bound on T needs: the density of the first n
pairs relative to two reference words (BOTH bounds; in Lean so far only the rate bound 3 per letter), its product
with the offset mass and the product loss, the last letter and (5) with the double hit, §5.2, the Taylor step,
under λ_j ≥ 3/4 and with every ordinary-centred test's deadlines beyond the step. **How much of that step this
contribution delivers, and whether its statements are the ones (4) and (5) need, is the main question.**
Conjecture 4 is decided by nothing in this batch, and the contribution says so.

## Pull request 240, `final-hits` (claim 239; part of target B step (1): the hits of the last pair, coarse bounds)

The notes claim, proved in Lean (24 theorems, namespace `Lumen.Hits`): the continued draw of C4.51 through any l
pairs equals the independent proposal average of C4.49 weighted by the likelihood L_2l, the product of the rates
along the endpoint path (`endpoint`), with L_t ≤ 3^t under the start hypotheses (`coarse`) and so domination by
3^(2l) for every nonnegative payoff (`dominate`); under the proposal the l digits read from position k of each word
are uniform on the class {v < b^l : v ≡ A (mod R^l)}, the two slots independent (`uniform_blocks`); an exact count
of the words of that class with a prescribed top digit and any condition on the lower digits (`exact_hit`), giving
proposal probability N/p^(n+1) ≤ 2/b when R ≤ p^n (`hit_mean`, `hit_bound`); and, with h = n + 1 and C = 3^(2h),
for any letters z, y: Pr(X = z), Pr(Y = y) ≤ 2C/b and Pr(X = z, Y = y) ≤ 4C/b² for the final square and cube digits
of the continued draw (`final_hits`). Left open by its own account: the relative density at low discrepancy, the
avoidance estimate (5), tuple losses, the drift bound for T. Points for both referees (A by derivation from the
sources, B by exact evaluation with programs of its own):

- **(a) Statement audit.** Set each named statement (`likelihood`, `positive_or_zero`, `extend_legal`, `coarse`,
  `agree_likelihood`, `pair_step`, `weighted_roll`, `endpoint`, `unroll`, `start`, `block`, `readBlock`, `actual`,
  `inject`, `image_words`, `uniform_blocks`, `last_digit`, `exact_hit`, `hit`, `hit_mean`, `hit_bound`, `total`,
  `dominate`, `compare_blocks`, `product_bound`, `read_hit`, `unit_mean`, `final_hits`) beside the recorded sentence
  it is to replace. Is `run` the record's draw continued without killing, with the square before the cube? Is
  `roll` the independent proposal average the record compares with? Which letters of the record are "the final
  square and cube digits X, Y" (which path indices, which position of which word), and is "X = z" the event that
  (4) and (5) call a hit of the last pair on a coordinate? Are the definitions of C4.47, C4.49, C4.50 and C4.51
  imported and used as recorded, or copied with a different convention?
- **(b) The likelihood.** Re-derive `endpoint` (run(f) = roll(L_2l·f) for every complex terminal payoff, by
  `weighted_roll` and `pair_step`): why each shift preserves the factor already accumulated; that it needs neither
  the cap nor the room assumption. The rates: p divided by the number of spares in the bin for an unused nonzero
  letter, zero otherwise; the cube's spare count after the square's removal; **the bin of residue 0, which has
  p − 1 nonzero letters: is the spare count right there, and does 3(⌊p/2⌋ + 2h) ≤ 2p still give a rate at most 3 in
  that bin through the whole block?** `extend_legal`, `coarse`: the cap is used at the start only; what "under"
  and "legal" are; why the bound survives after the cap is passed.
- **(c) The uniform blocks.** `unroll`, `actual`, `inject`, `image_words`, `uniform_blocks`: the block read at
  position k is (A + R^(m−k)·a) mod b^l with A = ⌊w/b^k⌋ of the canonical representative; the reduction modulo b^m
  drops out; membership in the class modulo R^l needs l ≤ m − k; injectivity by coprimality; the class has p^l
  elements; the two slots independent under the proposal. The frozen prefix and the carries: where they sit in
  the statement. Composite R; R = 1; k = 0; l = m − k.
- **(d) The exact count.** `exact_hit`: the bijection u ↦ u + b^n·z; the count N with N·R < p^n + R and
  p^n < (N + 1)·R; `hit_mean` N/p^(n+1); `hit_bound` at most 2/b when R ≤ p^n, and where the factor 2 is needed;
  "no multiplicity p as in the offset-only count": compare with C4.50's count; n = 0 forces R = 1; what stays
  true when the width assumption fails.
- **(e) The final bounds.** `final_hits` with every hypothesis listed (p, R positive and coprime; k + h ≤ m; the
  2r + 2k earlier digits distinct and nonzero, at most ⌊p/2⌋ used per residue modulo R; 3(⌊p/2⌋ + 2h) ≤ 2p;
  R ≤ p^n). Total probability one (`total`). Equal offsets; a start already at the cap. Can the hypotheses be met
  together on the record's ranges (n = 800 with R² ≤ p^15; R ≤ p^A with C4.48's block length), and is the bound
  below 1 there? Against the record: §5.1 has the double hit of order 1/(bp); this claims 4·9^h/b²: which is
  smaller where, and which does (5) need? The record's (4) needs a density of the first n pairs relative to
  reference words with BOTH bounds and a relative error; this is an upper bound with the constant 9^h: say exactly
  which sentences of §5.1 and §3.2 it replaces and which it does not.
- **(f) What is delivered and what is left** of target B step (1), in the order a formalisation would have to
  proceed, and what this rests on (234, 236, 228, 232 standing).
- **(g) The claim's rules** (issue 239, as the contributor wrote them): the actual shifts, with carries and a
  frozen prefix, on arbitrary retained histories with sufficient room for the p/3 lower bound; the square-first
  order; equal offsets, composite R and continuation after passing the cap allowed; all rounding and width
  assumptions exposed; an explicit constant at most exponential in the block length; single and simultaneous hits
  tested against exact enumeration with at least one nonzero freeze; a missing link isolated if the comparison or
  the identification fails. Met or not, one by one.
- **(h) Your own programs** (exact rationals, small cases, written from the Lean definitions for A and from the
  recorded definitions for B): the whole ordered distribution of the final pair under the continued draw; the
  likelihood identity; the uniform blocks; the exact count; the three bounds. Cases: R = 1; composite R; equal
  offsets; a start at the cap; the cap crossed inside the block; a nonzero frozen prefix; both shifts wrapping;
  the width assumption failing (the bound must not be claimed, the identities must still hold); the bin of
  residue 0. Mutants that must fail: the cube's rate without the square's removal; the zero letter counted as a
  spare; the block read without the frozen prefix; the class taken modulo R^(l+1); the constant 2/b of
  `hit_bound` replaced by 1/b; C = 9^n in place of 9^(n+1) in `final_hits`; the joint bound with one factor 1/b.
  If a mutant of this list cannot fail on any case you can reach, say why and how much room the bound has.
- **(i) The contributed `check.py`** (read, not run): what it really tests, what is vacuous or circular in it, and
  whether its numbers of positive ordered pairs (56, 72, 6114, 20306 in the four cases of the notes' table) are
  reproduced by your own count where your program covers the same cases.
- **(j) The record.** The sentence the record may state (given a clean compile and given that 234 and 236 stand),
  with ranges and conditions, and what it must not state: the density with both bounds, (4), (5), the bound on T,
  (6), the chain, conjecture 4.

## The compile (report `contrib-checks/compile-2026-12-29d/REPORT.md`)

The five contributed Lean modules, unmodified, against our Mathlib, on eventeo in `~/research/compile1228d/`, by the
agent that made it, on top of the seventy-four modules built there (the five import `Across` of pull request 236
and `Completion` of pull request 234: the same sources, hashes compared). No new module name is among the
seventy-four: check that before copying, and if one is, stop and report (never rename a contributed file). READ
`reproduce.sh` (do not run it or any contributed script; it offers `lake exe cache get` under a variable: never
that). The scan of the brief's rule 5 over the five files first. Order, one file at a time under
`flock ~/research/pr-lean.lock`, warnings as errors, each in the foreground with a timeout under ten minutes, each
in a call of its own: `Likelihood`, `Proposal`, `ExactHit`, `Comparison`, `FinalHits`; then one check file of ours,
`Check240.lean`, with `#check` and `#print axioms` of every public theorem (24 by the notes' count) and `#print` of
the definitions named below. Hold file `~/research/keep-up.compile1229d` first thing; at the end remove it and run
`bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 250 LINES (tables and one line per hypothesis
list): exit code, warnings, wall time per file; versions; sha256 of every file; axioms (one line if all are the
three standard ones, every exception by name); **in full as Lean prints them, and then in ordinary mathematics:
the definitions `Lumen.Hits.likelihood`, `start`, `block`, `readBlock`, `hit`, and the cited `run`, `roll`, `legal`
and `under` wherever they live; the theorems `extend_legal`, `coarse`, `endpoint`, `uniform_blocks`, `exact_hit`,
`hit_mean`, `hit_bound`, `total`, `dominate`, `compare_blocks`, `product_bound`, `last_digit`, `read_hit`,
`final_hits`** (if a name lives elsewhere or does not exist, say so and give the nearest); every other public
declaration in one line; differences from the notes' own account. Never `lake update`, never
`lake exe cache get`, never a `lake build` of Mathlib. Name no other agent's files or work on that machine. If the
harness declines the write of the report, the report is returned as text and not written another way.
