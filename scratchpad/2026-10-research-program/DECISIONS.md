# Open decisions for the maintainer (kept current; last updated 2026-12-02 03:36 UTC)

Only what is still open is here. What you have already decided, with your words and what I did about each, is
in `DECIDED.md` beside this file. To answer, write a note under an entry (a line starting with `%%`), or reply in
the chat.

Paths are relative to `~/projects/nice/scratchpad/2026-10-research-program/`.

The section numbers are kept as they were (other documents cite them). Number 1, the server proposal, was
answered on 2026-12-02 ("Assume the proposal is OK as is and build it") and number 2, on Lean, on 2026-11-30;
both are in `DECIDED.md`.

## 0. Where things stand, in ten lines

- **The server side of `midout` is being built** as `G2/PROPOSAL-B.md` specifies, every sub-decision at its stated
  default. Plan, definition of done and status: `G2/BUILD-B.md`. Nothing is deployed, no production system is
  touched, and nothing is opened as a pull request: you are told when it is ready for your review.
- **The one thing in its definition of done that only you can supply** is item 4 below: about two hours of the
  RX 9070 XT. Without it the readiness report will say plainly that nothing has run at 64 lanes since
  2026-11-25.
- Main is at `4c4432fa` (your merges of 2026-12-02); #277 was closed and is treated as declined. The fork's dev
  branch `dev/mo-mode` is at `7f210a01`; the build happens on `dev/mo-server`.
- **Dan's conjectures:** three of the twelve are settled here (7 proved; 8 and 9 by count). The document for him
  is `DAN12/FOR-DAN.md` (and the Claude doc of the same content). Nothing has been sent to him.
- Odds: base 64 holds 73 % of the odds within reach; the model behind them has now passed two exact-event tests
  (cubes, and (n, n²) near misses) with no correction.

## 3. A known-answer check in validation (your note: validation, not the benchmark)

- **Background:** `niceonly --validate` is refused by the client today ("Configuration not supported"), so
  nice-only results have no validation path at all; detailed validation compares a distribution.
- **The proposal, one page: `T2/VALIDATION-PROPOSAL.md`.** In short: `niceonly --validate` stops being
  refused and runs a few fixed fields whose two counts (join survivors, candidates checked) were computed on
  a CPU and are compiled into the client; a device that drops candidates fails by its counts. No server
  change, about 150 lines, one pull request.
- **If you do not answer:** nothing is built.

## 4. Two hours of demoux as the test run before base 64; and a correction: base 64, not base 65, holds most of the odds

- **The correction (2026-11-28; `EXPERIMENTS.md` YIELD.2, table in `YIELD/yield2.txt`).** On 2026-11-26 I wrote
  here that base 65 was 73 % of the reachable probability and might be handed out before base 64. That was
  wrong. My table left out the residue factor R_b that your published model has
  (`../2026-08-cost-probability/METHODOLOGY.md` §2: eight admissible residue classes at base 64, one at base
  65). With your model:

  | | base 64 | base 65 |
  |---|---|---|
  | numbers to search (admissible n) | 4.80e21 | 4.34e21 |
  | expected nice numbers (λ) | 8.5e-4 | 3.2e-4 |
  | share of the odds within reach | **73 %** | 27 % |
  | days of your RX 9070 XT at measured speeds | about 56 | about 150 |
  | odds per day of that card | 1.5e-5 | 2.1e-6 |

  Base 64 goes first on every card (7.3 times base 65's odds per day on your card, 4.5 times on an RTX 3060);
  the question about base order that I had added to the server proposal is withdrawn. Bases 64 and 65 are
  still the whole realistic horizon: base 68 costs 19 times more per unit of odds than base 65.
- **What it changes in my work:** base 64's path comes first again. Its one known open loss is the 6–10 % it
  ran slower on your card while the desktop was in use (2026-11-25). The base-65 work of the last three days
  keeps its measured gains (about 11 % of base 65's 150 days, and base 65 is still 73 % of the time to finish
  both bases), but I had ranked it above base 64 on a wrong number.
- **What I ask: about two hours of demoux, any time from 2026-11-30** (the audit fixes are merged; the code to
  test is `dev/mo-mode` at `90d58d81`). The run is written out step by step with time boxes in `G2/WINDOW4-PLAN.md`. This is
  no longer only a measurement: it is the test run that should come before base 64 depends on this code,
  because your card is the only 64-lane hardware and nothing added since 2026-11-25 has run at 64 lanes.
  1. **The audit's 64-lane list** (`AUD2/AUDIT.md` §6; about an hour with builds): the device tests against the
     CPU reference on both paths, the check kernel's probe test (never run at 64 lanes), the fault tests that
     prove the new counts fire (today's nine new tests among them), and a whole base-64 field and a base-65
     field through the real route with the sampled check, which now also compares the final check.
  2. **Base 64 with the desktop in use, at 16, 128 and 256 slices per group** (ten minutes, an argument of the
     benchmark). On eventeo a busy host cost base 64 4.6–6.5 % at 16 slices per group, 1.3 % at 128 and 0.4 %
     at 256 (`EXPERIMENTS.md` B65.8, B65.10): the card idles once per group while the host reads results. Your
     card's slices are three times shorter, so the same pause is three times the share: very likely the
     6–10 % it lost on 2026-11-25. The fork branch now uses 128; your card says whether 256 is worth its
     thinner margin on a counter.
  3. If minutes remain: **a new memory layout for the main kernel** at 64 lanes (`B65/ACO-RESULTS.md`): exact and
     4–14 % slower on the RTX 3060 (`EXPERIMENTS.md` B65.9), so it could only ever be a variant for your card,
     worth at most 3–5 % of a field by its own model. Low priority.
- **If you do not answer:** I develop on eventeo, do not use demoux, and report numbers from the RTX 3060 only.

## 5. How the middle-out work would be cut into pull requests (for when you lift the hold)

- **What it is:** `G2/PR-PLAN-2.md` (2026-11-29; a plan only, nothing is opened). Twelve stacked pieces for base
  64, from the field coordinate to the server, and three for base 65 afterwards; what each shows in CI alone
  and which one needs your card at 64 lanes.
- **The timeline it implies** [judged]: base 62 ends in late December. For base 64 to start on the new join
  (about 56 days of your card) and not on the old one (about 266), your read of the design and your answer to
  the server proposal (§1) would have to come by about mid-December; cutting and testing the series is four to
  five working days on my side before your review of each piece.
- **Two questions, each with a default:**
  1. The device code for base 64 as four stacked pull requests (300–2,600 lines each; two days of my work to
     cut) or as one of about 4,400 lines with the design document as its guide? *Default: four.*
  2. Base 65 in the same release as base 64, or after base 64 has started? *Default: after* (base 64 is 73 % of
     the odds and runs first; nothing waits on base 65 for two months).
- **If you do not answer:** the defaults, and nothing is opened until you lift the hold.
## 6. A Lean proof of Dan's `conj7` (optional; new 2026-12-02)

- **Context.** Dan now states the twelve conjectures in Lean (`conjectures/lean/` of his repository). Our proof of
  conjecture 7 (`DAN12/C7/PROOF.md`) implies his `Niceness.conj7` with (c₀, C) = (2, 87), but it is a written
  proof checked numerically and read by models, not a Lean proof. In his framework a conjecture is closed by
  proving `conjN` or its negation in Lean.
- **Options.** (a) Formalise it: the argument uses finite sums, a count of bijections, Cauchy–Schwarz and a
  Dirichlet-kernel bound, all within Mathlib's reach; my estimate is three to five agent-days beside the server
  build, on eventeo. (b) Leave it as a written proof and let Dan or a mathematician decide.
- **Recommendation:** (a), after the server build's first stages are in: it is the only one of the three settled
  conjectures that can be closed in his own terms, and you said Lean was for a high-value falsifiable statement.
- **If you say nothing:** (b). No Lean work is started.

## What happens next if you say nothing

1. The build of `G2/BUILD-B.md` goes on stage by stage; I report when its definition of done is met, with the
   exceptions it lists.
2. Nothing is opened from the middle-out work; nothing is deployed.
3. No validation change (item 3) and no use of demoux (item 4) without your word.
