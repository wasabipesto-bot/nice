# Brief for the second cut of the pull-request series (relay; reusable for every runner of it; 2026-12-02)

You are an engineer, a runner of the relay that cuts the series a second time. Work alone: do NOT spawn
subagents. The first cut (19 branches `prs/midout-01…19` on the fork; `G2/PRS/STATE.md`, bodies in
`G2/PRS/bodies/`) was reviewed: **`G2/PRS/REVIEW.md`** (in `~/projects/nice/scratchpad/2026-10-research-program/` on
ivory). Read it in full, then `G2/PRS/README.md` (what "done" means: unchanged), `G2/PRS/BRIEF-1.md` (how to work
and every rule: unchanged; git surgery on ivory without builds, builds and tests on eventeo with the build
directory `~/research/t/prs`, device tests on the RTX 3060 through CUDA and Vulkan for every branch whose
device code differs from an already verified state, never force-push, never touch `origin` or an existing
branch, NO pull request opened, never a production API or database, bodies only from runs that exist), and
`G2/PRS/STATE.md` (the first cut's design, its line maps of `gpu.rs`, `audit.rs` and `gpu_wide.rs`, and the
verification scripts on eventeo: reuse them). The relay's state for this cut is **`G2/PRS/STATE2.md`**: if it
exists, start from it; if not, you are the first runner and you create it.

## What changes in the second cut (decided by the director from the review)

- **Names:** a new chain `prs2/midout-NN-<slug>`; bodies in `G2/PRS/bodies2/`. The first cut's branches stay as
  they are.
- **Source of truth:** the fork branch `dev/mo-server` at its head when you start
  (`git ls-remote fork refs/heads/dev/mo-server`; it is `02b1916a` plus one wording-and-changelog commit; if that
  commit is not there yet, wait for it: do not cut from `02b1916a`). After the last branch the tree must equal
  it exactly.
- **Order and content:**
  1. coordinate; 2. CPU reference; 3. device tops, **with the Metal job's time limit** (the workflow change
     the first cut put in 07);
  4. device slice, free of every forward reference the review lists;
  5. device field **with shared parents folded in** (the first cut's 05 + 06 as one change; the body says what
     sharing is for and gives its measured effect as measured, without calling it a speed-up it is not);
  6. kernel lint; 7. bench; 8. route and wire;
  9. server: schema and queries, **only what has a caller or a test on this branch** (`submit_midout` moves to
     the endpoints; `plan_midout_base`, `insert_midout_base_rows` move to the insertion script's branch);
  10. server: endpoints; 11. server: jobs (an ERROR line may not point to operator notes that arrive later:
     either the notes come here or the pointer comes with them);
  12. the development server; 13. the client mode (so that no branch ships a mode whose server does not exist);
  14. insertion script and operator notes; 15. site;
  16. wide slice **without shared parents** (moved to the next branch by the same subtraction the narrow path
     used, so that this branch is smaller); 17. wide field, shared parents, base 65 in the mode; 18. wide bench;
  19. *only if it separates cleanly without new code:* the audit sweeps, the memory test and the tests against
     the staged prototype that `G2/PR-PLAN-2.md` said would stay out of the series, as a last branch the
     maintainer can decline; if they do not separate cleanly, leave them where they are and say why in
     `STATE2.md`.
- **Changelog:** each branch adds exactly its own line of the development branch's `CHANGELOG.md` (one short
  sentence ending in ` (#NNN)`), and only branches a user can see add one.
- **No reference** in code, comments, tests, commit messages or bodies to how the work was produced ("the
  proposal", "earlier draft", "the source", plans, stages, reviews); none to a later branch.
- **Bodies** (`bodies2/`): say exactly which tests ran and where ("the client's and the library's tests", not
  "the workspace", unless `--workspace` ran); say that the fork's parity workflow runs the ignored device tests
  on lavapipe and on Metal, and whether it has run on this branch (dispatch it on the branch and record the
  run id: `gh workflow run "GPU Device Parity" -R wasabipesto-bot/nice --ref <branch>`; macOS jobs are being
  cancelled in GitHub's queue today: a cancelled macOS job is reported as "not run", not as a failure); for
  server branches, that CI has no database and never runs the API's or the jobs' tests, with the exact command
  that ran them by hand; for every branch with device code, one plain sentence: not yet run at 64 lanes.
- A branch whose tree is identical to a verified branch of the first cut needs no new run: say which.

## Hand-over

As `BRIEF-1.md`: update `STATE2.md` (the table of branches with what ran where; what changed against the first
cut; what is left) when about two thirds of your context is used or the series is complete; hold file
`~/research/keep-up.prs` on eventeo while the relay runs, removed only when the last branch's tree equals the
source of truth (show the empty `git diff --stat`); hand back in under 250 words. Record times with `date -u`.
Never claim a build or a test you did not run, and never push a branch before its last check has finished.
