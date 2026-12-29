# Assignments, 2026-12-29, fifth batch (pull request 242; merged 07:06 UTC, public repository at `e2221ebb`; written 07:08 UTC on 2026-12-29)

Brief: `contrib-checks/BRIEF-CHECK.md`. **These parts of `contrib-checks/ASSIGNMENTS-2026-12-29b.md` are in force
word for word: its opening paragraph (lines 3 to 18: machines and rules, through the section of
`ASSIGNMENTS-2026-12-26.md` it names), its paragraphs on formalisations, on the two referees' methods, on `FIRST.md`
and on the compile report (lines 23 to 47), its section "What is recorded" (lines 49 to 78) and its section
"Verdicts".** Read them first. Three other referees may share the M4 today. The compile report of this batch is
`contrib-checks/compile-2026-12-29e/REPORT.md`; if it exists when your verdicts are written, compare it with your
reading and say so; do not wait for it.

| Pull request | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|
| 242 | `fine-density` | `NOTES.md` (150), three Lean modules (317 lines: `BinRoom` 95, `Ratios` 89, `FineLaw` 133), `check.py` (97), `reproduce.sh` (51) | `contrib-checks/pr242/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr242-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written. **Treat
every claim as wrong until you have checked it.**

## What is recorded, in addition

The section "What is recorded, in addition" of `contrib-checks/ASSIGNMENTS-2026-12-29d.md` (its lines 18 to 35) is
in force: C4.50 (pull request 234), C4.51 (pull request 236: `Lumen.Continue`, with `run`, `rate`, `under`, `room`,
`growth`, `normalized`, `at_stop`), C4.52 (pull request 238), C4.47, C4.49, and what C4.36 §5.1 and C4.44 §3.2 say
about the density of the first n pairs of the continued draw relative to reference words. **Pull request 240
(`contrib/lumen/final-hits/`, namespace `Lumen.Hits`) is merged and under check, nothing of it is recorded**: its
compile report `contrib-checks/compile-2026-12-29d/REPORT.md` exists (clean; it prints `Lumen.Hits.likelihood`, the
product of the rates along the endpoint path, and the cited `run`, `roll`, `legal`, `under` as Lean elaborates
them) and may be read. This contribution says its product is the same expression as that likelihood and that it
does not import 240. The open-items file (`OPEN.md`, target B, step (1)) asks for the density with BOTH bounds, its
product with the offset mass and the product loss, the last letter and (5), §5.2 and the Taylor step, under
λ_j ≥ 3/4. **How much of that this contribution delivers, on what hypothesis, and whether the hypothesis is one
the record supplies, is the main question.** Conjecture 4 is decided by nothing in this batch, and the contribution
says so.

## Pull request 242, `fine-density` (claim 241; part of target B step (1): the relative density of the continued draw)

The notes claim, proved in Lean (23 theorems, namespace `Lumen.Fine`): for a legal starting history whose spare
fraction in EVERY bin modulo R is within D of a target u, with 3/4 ≤ u ≤ 1, D ≤ 1/10 and 20t ≤ 3p (the structure
`Balanced`), the nominal spare fraction stays within η = D + t/p ≤ 1/4 of u through t letters, even on illegal
extensions (`fraction`, `half`), so the cap of C4.51 cannot intervene (`no_cap`, `ample`); the product L_i of the
first i rates satisfies |u^i·L_i − I_i| ≤ 4((3/2)^i − 1)·η·I_i with I_i the legality indicator (`relative`, through
`scaled_rate`, `telescope`, `on_legal`, `off_legal`); and for every nonnegative terminal payoff f, with P the
continued draw, Q the independent proposal average, I the indicator that the whole extension is legal and
M = Q(I·f): |u^t·P(f) − M| ≤ 4((3/2)^t − 1)(D + t/p)·M (`transfer`), with normalisation for coprime p, R
(`certain`), the survival indicator at any pair cut inside the block dropped (`unmask`) and the killed draw equal
to P (`unrestricted`). Left open by its own account: `Balanced` is a hypothesis and is not derived from a test
family; M is not estimated; (5), the tuple loss, the Taylor step and the bound on T. Points for both referees (A by
derivation from the sources, B by exact evaluation with programs of its own):

- **(a) Statement audit.** Set each named statement (`Balanced`, `move`, `error_nonneg`, `used_mono`, `quota`,
  `fraction`, `half`, `no_cap`, `ample`, `err`, `err_succ`, `small`, `scaled_rate`, `telescope`, `on_legal`,
  `off_legal`, `relative`, `average`, `weighted`, `partialWeight`, `advance`, `restrict`, `progress`, `transfer`,
  `certain`, `unmask_aux`, `unmask`, `unrestricted`) beside the recorded sentence it is to replace. Is `Balanced`
  the record's hypothesis: where does C4.36 (§4, §5.1) or C4.44 (§3.2) obtain a bound on the spare fraction of
  every bin at the starting depth, of what size, and is the target u = λ_j of the starting pair depth the record's?
  Are `run`, `rate`, `under`, `room` and the mask used as C4.51 defines them, imported and not copied?
- **(b) The bins.** `quota` with natural subtraction; **the bin of residue 0, which has p − 1 nonzero letters**;
  `used_mono` and the growth by at most one use a letter; `fraction` (|q_c(i)/p − u| ≤ D + t/p for every i ≤ t and
  every bin, on illegal extensions too) and `half`; `small` (D + t/p ≤ 1/4 from D ≤ 1/10 and 20t ≤ 3p); `no_cap`
  (at most ⌊p/2⌋ uses of every bin through all t letters) with the floor, odd p and the case of equality the notes
  name (p = 40, a bin at 14 uses, six more); `ample`; `move`. Which of the three thresholds (u ≥ 3/4, D ≤ 1/10,
  20t ≤ 3p) each statement really needs.
- **(c) The pointwise ratio.** `scaled_rate`: y = u·p/q_c(i) with |y − 1| ≤ 2η and |y| ≤ 3/2, the count taken just
  BEFORE each letter, also when the square and the cube of a pair fall in the same bin; `telescope`:
  |xy − 1| ≤ (3/2)|x − 1| + 2η; the solution E_i = 4((3/2)^i − 1)η of the recurrence (`err_succ`); `off_legal`: an
  illegal extension of a legal prefix has likelihood zero (the zero letter, a repeated letter; what if the
  illegality is at the very first new letter, or at the cube after a legal square); `relative` for every i ≤ t,
  in particular i = 2n with t = 2(n + 1). How much room the constant has: the true worst case of |u^i·L_i − 1| on
  legal paths against E_i.
- **(d) The transfer.** `weighted`, `average`, `advance` (a shift fixes the earlier letters; the next two factors
  are exactly the ordered pair density), `progress` (the induction with the partial product outside the draw),
  `transfer`: the statement with every hypothesis; P(f) as the real part of a complex-valued `run`; M = Q(I·f)
  unnormalised, M = 0 allowed, no division by M; no coprimality. `certain`. `unmask`, `unrestricted`: which mask
  and which killed draw (C4.51's `at_stop`?), for which payoffs, and is "no cap can intervene" exactly what C4.36
  §5.1 uses when it passes from the killed draw to the continued one.
- **(e) Against the record.** The record's (4) needs the density of the first n pairs relative to two reference
  words, BOTH bounds: is `transfer`, applied to a payoff that depends on the first n pairs only (i = 2n inside
  t = 2(n + 1)), that statement, with which reference law (the proposal restricted to legal endpoints against the
  record's reference words)? The relative error 4((3/2)^t − 1)(D + t/p): at the record's block lengths (n = 800;
  C4.48's `Family.block A`) how small must D be for the error to be below 1, and does the record have a bin
  discrepancy that small at the starting depth (from which estimate)? Against the third reading of C4.44
  (`contrib-checks/pr220/CHECK-C.md`: every n-dependent constant exp(O(n))): consistent? What the transfer does
  NOT give: the size of M (ordinary and narrow tests of C4.50, cross repeats, avoidance), the last letter and (5),
  the derivation of `Balanced`. Its relation to pull request 240: same product as `Lumen.Hits.likelihood`? Would
  the two together give more than each alone?
- **(f) What is delivered and what is left** of target B step (1), in the order a formalisation would have to
  proceed, and what this rests on (236, 228, 232 standing).
- **(g) The claim's rules** (issue 241, as the contributor wrote them): the actual spare counts including the
  deletion of zero; λ in [3/4, 1]; bin discrepancy D ≤ 1/10; an explicit linear room condition on t against p; a
  proof that no cap can intervene and that illegal extensions have zero likelihood; an error at most exponential
  in t times D + 1/p, multiplying the event mass; exact-fraction checks on legal and illegal paths, with repeated
  offsets; the missing interface identified if the transfer fails. Met or not, one by one. (The rule says
  "D + 1/p"; the theorem has D + t/p: say whether that meets the rule.)
- **(h) Your own programs** (exact rationals, small cases, written from the Lean definitions for A and from the
  recorded definitions for B): the nominal counts on every bin sequence; the pointwise bound on every prefix of
  every path at small sizes, legal and illegal; the transfer for several payoffs (a constant, one prescribed final
  letter, a rare event, an event of proposal mass zero) by full enumeration of the continued draw and of the
  proposal. Cases: the bin of residue 0; square and cube in one bin; all three thresholds at equality; R = 1;
  composite R; a nonzero frozen prefix; a start that is legal but not balanced (the bound must not be claimed).
  Mutants that must fail: the zero letter not deleted (p letters available in the bin of residue 0); the count
  taken after the letter instead of before; the cube's count without the square's removal in a shared bin; the
  factor u^t dropped; the constant 4 replaced by 2; (3/2)^t replaced by 1 + t; 20t ≤ 3p weakened to 20t ≤ 4p in
  `no_cap`; D ≤ 1/10 weakened to D ≤ 1/5; the error multiplied by Q(f) instead of M. If a mutant of this list
  cannot fail on any case you can reach, say why and how much room the bound has.
- **(i) The contributed `check.py`** (read, not run): what it really tests, what is vacuous or circular in it, and
  whether its numbers (legal, zero, repeat: 182, 30, 44 at (p, R, t) = (16, 3, 2); 188340, 39832, 303269 at
  (27, 4, 4); 729 bin sequences at p = 40 with the three thresholds at equality) are reproduced by your own count
  where your program covers the same cases.
- **(j) The record.** The sentence the record may state (given a clean compile and given that 236 stands), with
  its hypothesis `Balanced` named as a hypothesis, and what it must not state: that the record's bin discrepancy
  is derived, the size of M, (4), (5), the bound on T, (6), the chain, conjecture 4.

## The compile (report `contrib-checks/compile-2026-12-29e/REPORT.md`)

The three contributed Lean modules, unmodified, against our Mathlib, on eventeo in `~/research/compile1228d/`, by
the agent that made it, on top of the seventy-nine contributed modules built there (this file said eighty-one until the compile counted them: the coordinator's slip) (the three import `Across` of pull request
236: the same sources, hashes compared). No new module name is among them: check that before copying,
and if one is, stop and report (never rename a contributed file). READ `reproduce.sh` (do not run it or any
contributed script; it offers `lake exe cache get` under a variable: never that). The scan of the brief's rule 5
over the three files first. Order, one file at a time under `flock ~/research/pr-lean.lock`, warnings as errors,
each in the foreground with a timeout under ten minutes, each in a call of its own: `BinRoom`, `Ratios`, `FineLaw`;
then one check file of ours, `Check242.lean`, with `#check` and `#print axioms` of every public theorem (23 by the
notes' count) and `#print` of the definitions named below. Hold file `~/research/keep-up.compile1229e` first
thing; at the end remove it and run `bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 250 LINES
(tables and one line per hypothesis list): exit code, warnings, wall time per file; versions; sha256 of every
file; axioms (one line if all are the three standard ones, every exception by name); **in full as Lean prints
them, and then in ordinary mathematics: the structure `Lumen.Fine.Balanced` with every field, the definitions
`quota`, `err`, `partialWeight`, `restrict`, and the cited `rate`, `room`, `available`, `used`, `fresh` wherever
they live; the theorems `fraction`, `half`, `no_cap`, `ample`, `small`, `scaled_rate`, `telescope`, `on_legal`,
`off_legal`, `relative`, `weighted`, `advance`, `progress`, `transfer`, `certain`, `unmask`, `unrestricted`** (if a
name lives elsewhere or does not exist, say so and give the nearest); every other public declaration in one line;
differences from the notes' own account. Never `lake update`, never `lake exe cache get`, never a `lake build` of
Mathlib. Name no other agent's files or work on that machine. If the harness declines the write of the report,
the report is returned as text and not written another way.
