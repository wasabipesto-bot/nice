# Open decisions for the maintainer (kept current; last updated 2026-12-03 07:08 UTC)

Only what is still open is here. What you have already decided, with your words and what I did about each, is
in `DECIDED.md` beside this file. To answer, write a note under an entry (a line starting with `%%`), or reply in
the chat.

Paths are relative to `~/projects/nice/scratchpad/2026-10-research-program/`.

The section numbers are kept as they were (other documents cite them). Number 1, the server proposal, was
answered on 2026-12-02 ("Assume the proposal is OK as is and build it") and number 2, on Lean, on 2026-11-30;
both are in `DECIDED.md`. Number 4 (time on the RX 9070 XT) and number 6 (a Lean proof of Dan's
`conj7`) were answered on 2026-12-02 as well: the Lean proof is under way, and you will grant the card at the end.

## 0. Where things stand, in ten lines

- **The server side of `midout` is built** as `G2/PROPOSAL-B.md` specifies, every sub-decision at its stated
  default, tested end to end on the local stack and on the owned cards, and reviewed (`G2/BUILD-B.md`: plan,
  definition of done, log). The code is on the fork branch `dev/mo-server` (`8fa1b88d` on 2026-12-02; one more
  small cleanup commit is coming). What is left: the series of stacked review branches (second cut, `G2/PRS/`),
  CI on the last head (GitHub's macOS runners are short), and **the 64-lane test run on the RX 9070 XT, which
  waits for the window you said you will grant** (`G2/WINDOW4-PLAN.md`, about two hours). Nothing is deployed, no
  production system is touched, and nothing is opened as a pull request: you are told when it is ready.
- The Lean proof of Dan's `conj7` is done (`LEAN7/`).
- Main is at `4c4432fa` (your merges of 2026-12-02); #277 was closed and is treated as declined.
- **Dan's conjectures:** five of the twelve are settled here: 7 proved in Lean; 8 and 9 by count; and two proved in
  writing with three independent readings each, not formalised: the existence form of 6 (2026-12-02,
  `DAN12/C6/PROOF.md`) and 10 (2026-12-03, `DAN12/C10/PROOF.md`). The document for him is `DAN12/FOR-DAN.md` (and the Claude doc of the same content). Nothing has
  been sent to him.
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

## 8. Lean proofs of Dan's `conj6` and `conj10`? (2026-12-02, extended 2026-12-03)

**Context.** The existence form of his conjecture 6 (some root with more distinct digits than a random one, in
every large base) now has a complete written proof with θ = 0.635 (`DAN12/C6/PROOF.md`, `EXPERIMENTS.md` C6.1). It
was read line by line by me, by an outside model as a hostile referee, and by an independent agent that also
ran falsification experiments; none found an error. It is not formalised, and his README counts a conjecture as
settled when `conjN` or its negation is proved in Lean, as was done for conjecture 7.

Since 2026-12-03 the same holds for his conjecture 10 (`DAN12/C10/PROOF.md`, `EXPERIMENTS.md` C10.1: a local limit
bound with c = 0.79 for bases 2ᵏ, k ≥ 36369). Its proof is shorter and cites only Wallis' product, but it contains
an inverse theorem for cubic exponential sums with explicit constants, which would have to be formalised too.

**The question.** Should agents formalise either in Lean against his statements?

- **(a) Not now (recommended, and the default).** The written proofs with three readings each go into the document
  for Dan as they are, marked written-only. Cost: nothing more.
- **(b) Formalise it.** My estimate: five to ten times the conjecture-7 formalisation (which was 1,518 lines in
  one hour-long run after a day of preparation), because Weyl differencing for cubics, the Fejér kernel, the
  digit-window bookkeeping and several explicit "for b large enough" inequalities with a 2^16000-size threshold
  all have to be built; a relay of Opus formalisers on eventeo for one to three days, no money beyond the
  subscription. The parameters would be re-chosen to make the formal proof short, not to match the written one.

**If you say nothing:** (a).

## 9. A design note inside the repository? (new 2026-12-02)

**Context.** Both independent reviews of the review branches noted that the repository itself explains the
middle-out join only in module comments; the long design document (`../2026-11-midout-design/DESIGN.md`, 1,170
lines, with the map) lives outside it. The series will carry a 400-word overview for whoever reads the pull
requests (`G2/PRS/bodies2/00-series-overview.md`).

- **(a) No note in the repository (the default).** The overview and the descriptions are what a reader gets.
- **(b) A short note** (`docs/midout.md`, two to three pages cut from the design document: the coordinate, the
  join, the checks, the server's tables, how to operate it), as one more small branch at the end of the series.
  I recommend this if you want the repository to explain itself; it is half a day of an agent's work.
- **(c) The whole design document** in the repository.

**If you say nothing:** (a).

## What happens next if you say nothing

1. The build of `G2/BUILD-B.md` goes on stage by stage; I report when its definition of done is met, with the
   exceptions it lists.
2. Nothing is opened from the middle-out work; nothing is deployed.
3. No validation change (item 3) without your word; demoux only in the window you grant at the end.
