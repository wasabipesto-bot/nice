# Open decisions for the maintainer (kept current; last updated 2026-12-02 03:46 UTC)

Only what is still open is here. What you have already decided, with your words and what I did about each, is
in `DECIDED.md` beside this file. To answer, write a note under an entry (a line starting with `%%`), or reply in
the chat.

Paths are relative to `~/projects/nice/scratchpad/2026-10-research-program/`.

The section numbers are kept as they were (other documents cite them). Number 1, the server proposal, was
answered on 2026-12-02 ("Assume the proposal is OK as is and build it") and number 2, on Lean, on 2026-11-30;
both are in `DECIDED.md`. Number 4 (time on the RX 9070 XT) and number 6 (a Lean proof of Dan's
`conj7`) were answered on 2026-12-02 as well: the Lean proof is under way, and you will grant the card at the end.

## 0. Where things stand, in ten lines

- **The server side of `midout` is being built** as `G2/PROPOSAL-B.md` specifies, every sub-decision at its stated
  default. Plan, definition of done and status: `G2/BUILD-B.md`. Nothing is deployed, no production system is
  touched, and nothing is opened as a pull request: you are told when it is ready for your review.
- **Both the build and a Lean proof of Dan's `conj7` now run continuously,** as you asked on 2026-12-02, not only
  in the daily cycles (`LEAN7/README.md` for the proof). The 64-lane test run on the RX 9070 XT waits for the
  window you said you will grant at the end (`G2/WINDOW4-PLAN.md`).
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
## What happens next if you say nothing

1. The build of `G2/BUILD-B.md` goes on stage by stage; I report when its definition of done is met, with the
   exceptions it lists.
2. Nothing is opened from the middle-out work; nothing is deployed.
3. No validation change (item 3) without your word; demoux only in the window you grant at the end.
