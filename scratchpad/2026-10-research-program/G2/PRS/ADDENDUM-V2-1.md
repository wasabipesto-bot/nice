# Addendum 1 to BRIEF-V2 (director, 2026-12-02 15:12 UTC)

Read after `BRIEF-V2.md` and `STATE2.md`. Where this file and the brief differ, this file wins. Copy its points
into `STATE2.md` when you act on them, so that your successor does not need this file.

## 1. Two cleanups in the source before anything more is pushed

The first runner flagged two things in `dev/mo-server` (`8fa1b88d`); I confirmed both by grep:

- `common/src/db_util/midout.rs`: `pub fn get_midout_submission_by_claim` has no caller and no test anywhere in the
  tree. Remove it (and anything that becomes unused only because of that, if the compiler says so).
- `common/examples/support/args.rs`: `#[allow(dead_code)] // not every example takes --digits` on `pub fn digits`
  is out of date: all three examples call it. Remove the attribute and its comment. If a branch of the series then
  warns (an example that does not call it at that point of the series), say so in `STATE2.md` and keep the
  attribute only on the branches that need it, removing it on the first branch where every example calls it.

Do it as **one new commit on `dev/mo-server`** (worktree `~/projects/nice/.worktrees/mo-server`; plain
fast-forward push to the fork, never a force-push), message without process wording, with your model's
`Co-Authored-By` trailer. Before pushing it: on eventeo, `just lint`, the workspace tests with the database tests
(a database built from that commit's `schema.sql`), the GPU-library tests, both client builds. Nothing else may
change in that commit. Record the new head in `STATE2.md`; it is the series' new source of truth, and the tree of
the last branch must equal it.

Then rebuild the affected **local** branches of the series (every branch from the one that introduces each file
on; branches 01–06 are untouched) as new commits, one per branch, and record old → new ids. Checks already made on
a tree that did not change stay valid; a branch whose tree changed needs its checks again.

## 2. Push nothing more until the series has been read

Branches 01 and 02 are on the fork. **Do not push 03–19.** Finish the local series first: every branch checked,
all 19 bodies drafted in `bodies2/`. Then hand back. I will have a fresh reviewer read the local branches and the
bodies; fixes it asks for can then be made in place, without a third set of branch names. The push and the parity
runs on the device branches come after that.

So for now: **dispatch no workflow run.** GitHub's macOS runners are short (jobs wait for hours and are cancelled
unstarted); the two parity runs already dispatched on 01 and 02 may stay. In each body, say what was run on the
branch and that the parity workflow has not run on it yet (the sentence is completed after the push).

## 3. The queued checks on eventeo

The first runner's kill of the queued chains for the superseded commits was declined by the harness. Do not retry
it and do not work around it (no kill by another route, no editing of a running chain's inputs): let those chains
run to their end, and queue your own checks behind them. Checks of branches whose tree is about to change (item 1)
will be wasted; that is accepted. If the RTX 3060 is held, wait for it; never run two device jobs on one card.

## 4. Order of work

1. Item 1's commit on the dev branch, checked and pushed.
2. The local branches rebuilt on it; final tree check against the new head (`git diff --quiet`).
3. Checks queued for every branch whose tree is new; meanwhile draft the bodies (start from the first cut's
   `bodies/`, apply the review's series-wide points, and do not state a check before it has finished).
4. When all checks are in and all bodies are written: update `STATE2.md`, leave `keep-up.prs` in place (the
   review and the push still need eventeo), hand back.

If you run low on context, hand back early with `STATE2.md` current; a successor continues from it.
