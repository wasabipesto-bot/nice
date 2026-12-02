# Brief for the first runner of the pull-request series relay (2026-12-02)

You are an engineer preparing a large body of finished work for review as a chain of stacked branches. Work
alone: do NOT spawn subagents. Read first, in `~/projects/nice/scratchpad/2026-10-research-program/` on ivory:
**`G2/PRS/README.md`** (what "done" means: follow it), **`G2/PR-PLAN-2.md`** (the pieces and their order; its two
open questions are decided by their defaults: four stacked device pieces; base 65 after base 64), the pull-request
rules in `README.md` (search for "PR") and in `G2/PR-PLAN-2.md` ("What each pull request must not contain"),
`G2/BUILD-B.md` (what the server side consists of), and `~/projects/nice/scratchpad/2026-11-midout-design/DESIGN.md`
§11 (where the code is). The source of truth is the fork branch `dev/mo-server` at **`02b1916a`** (it may gain a
few commits today: check `git ls-remote fork refs/heads/dev/mo-server` when you start and before you hand over;
if it moved, say so in `STATE.md` and cut from the new head); the base is `origin/main` at `4c4432fa`.

## How to work

- **Git surgery on ivory, no builds there** (its disk is nearly full): a worktree of your own under
  `~/projects/nice/.worktrees/prs`. Build each branch's content by taking files, or parts of files, from the
  source of truth onto the branch before it, never by replaying the development history. Push each branch to
  the fork under its new `prs/…` name (new names only; never force-push; if you must redo a branch, give the
  redo a new name with a letter suffix and note it in `STATE.md`).
- **Builds and tests on eventeo** (`ssh -o BatchMode=yes claude@eventeo`; on; 6 slow cores, 15 GB, 160 GB free;
  no sudo; only `/home/claude`; research root `~/research`; first `touch ~/research/keep-up.prs`; leave the other
  `keep-up.*` files alone; another engineer may be using the RTX 3060 for a short test when you start: device
  tests wait until `~/research/keep-up.smoke` is gone; CPU builds may run under `nice -n 10`). Fetch your
  branches from the fork there, one build directory for the whole series
  (`CARGO_TARGET_DIR=~/research/t/prs`). How device builds and tests are run on that machine:
  `AUD2/FIXES-NOTES.md`, `AUD2/NOTES-NOTES.md`, `G2/BUILD/NOTES-S3B.md`. Database tests need a PostgreSQL: a
  stopped container `e2e-pg` exists there (or another the smoke test leaves); make your own database in it from
  the branch's `schema/schema.sql`; 127.0.0.1 only; **never a production API or database**.
- Start with the design of the cut in `G2/PRS/STATE.md` (every file of
  `git diff --stat origin/main dev/mo-server` assigned to a branch; for files shared by several branches, which
  functions and tests go where), then cut the branches in order, verifying each before the next. The device
  pieces built by subtraction are the hard part: each intermediate state is code that has never run in that
  form, so each needs its device tests on the card.
- Bodies: draft each `bodies/<branch>.md` when its branch is verified, from the measurements already recorded
  (`EXPERIMENTS.md`, `G2/BUILD/NOTES-*.md`, `AUD2/`), copying numbers exactly and naming the device each was
  measured on. Never claim a run you did not make or cannot point to.
- Open no pull request. Do not touch `origin`, `dev/mo-server`, `dev/mo-mode` or any existing branch.
- Kill only processes whose PID you recorded; never `pkill -f` or `pgrep -f`.

## Hand-over

When about two thirds of your context is used, or the series is complete: update `G2/PRS/STATE.md` as the
README's item 5 says; `rm ~/research/keep-up.prs` only if the series is complete (otherwise leave it for your
successor); hand back in under 250 words: branches cut and verified, where the chain stands, what was hard,
whether the last branch's tree equals the source of truth yet. Record times with `date -u`.
