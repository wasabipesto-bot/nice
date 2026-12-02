# Open decisions for the maintainer (kept current; last updated 2026-12-02 06:52 UTC)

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
## 7. Four things the server proposal leaves as they are, which the independent review and the soundness pass flagged (new 2026-12-02)

All four are built exactly as `G2/PROPOSAL-B.md` says. None is a defect; each is a choice you may want made
differently before release. Sources: `G2/BUILD/REVIEW-S4A.md`, `G2/BUILD/SOUNDNESS-S4B.md`.

- **A found nice number is stored, and nothing shows it.** It is in the submission's row, readable through the
  public data API, and (being added now) written to the API's log as a warning. The site does not show it and
  no job copies it anywhere, exactly as for nice-only results today. *Options:* (a) as is; (b) the scheduled jobs
  copy a midout find into the base's notable numbers, so the site shows it like a find of the detailed mode.
  *Recommendation:* (b): it is the one event the whole search exists for. *If you say nothing:* (a).
- **Credit appears late.** The jobs count credit only up to 10,000 submissions behind the newest (the proposal's
  safety margin, sized for the fleet). With one machine at the start that is about three and a half days before
  any midout credit shows; progress is not delayed. *Options:* (a) as is; (b) a margin of 100 for midout.
  *Recommendation:* (b). *If you say nothing:* (a).
- **"Double-checked" does not need a second user.** A field whose claim expired and came back to the same
  client counts as checked after two runs of one card. The existing modes' consensus does not look at users
  either. *Options:* (a) as is; (b) require a different user for the check. *Recommendation:* (a) for now; it
  matters only when a share of claims is deliberately served for re-checking, which the proposal defers.

- **A check that disagrees with its canon changes nothing.** Two runs of one field that give different counts, or
  a second run that finds a number the first did not, are both stored; the field stays "searched" with the first
  result. It is being made loud (an error in the API's log and in every jobs run until resolved), but nothing
  searches the field again. *Options:* (a) as is, loud; (b) a disagreement sends the field back to unsearched, so
  that a third run decides. *Recommendation:* (b): two runs of a deterministic search that differ mean one device
  was wrong, and under the proposal checks happen only by accident, so this is the one moment a faulty result
  can be caught. *If you say nothing:* (a).

## What happens next if you say nothing

1. The build of `G2/BUILD-B.md` goes on stage by stage; I report when its definition of done is met, with the
   exceptions it lists.
2. Nothing is opened from the middle-out work; nothing is deployed.
3. No validation change (item 3) without your word; demoux only in the window you grant at the end.
