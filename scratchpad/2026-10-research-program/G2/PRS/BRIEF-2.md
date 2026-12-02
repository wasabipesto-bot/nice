# Brief for the next runner of the pull-request series relay (reusable; 2026-12-02)

You are the next runner of a relay that prepares finished work for review as a chain of stacked git branches.
Work alone: do NOT spawn subagents. Read first, in `~/projects/nice/scratchpad/2026-10-research-program/` on
ivory: **`G2/PRS/STATE.md`** (the relay's state: the design of the whole cut, the branches already cut and
verified, the verification scripts on eventeo, what to do next: you start from it), **`G2/PRS/README.md`** (what
"done" means), **`G2/PRS/BRIEF-1.md`** (how to work and every rule: all of it applies to you unchanged: git
surgery on ivory without builds, builds and tests on eventeo with the one shared build directory, device tests
on the RTX 3060 through CUDA and Vulkan for every branch that changes device code, new `prs/…` branch names
only, never force-push, never touch `origin` or an existing branch, NO pull request opened, never a production
API or database, bodies drafted only from runs that exist), and the drafted bodies in `G2/PRS/bodies/` for
their form.

Continue the chain from the last verified branch in `STATE.md`, in its order. Before you start and before you
hand over, check that the source of truth has not moved
(`git -C ~/projects/nice ls-remote fork refs/heads/dev/mo-server`; `git ls-remote origin refs/heads/main`): if it
has, record it in `STATE.md` and cut from the new head. On eventeo: `ls ~/research/keep-up.prs` (your hold file:
create it if it is gone); device tests wait while `~/research/keep-up.smoke`, `keep-up.prep` or `keep-up.w4` exists
(another engineer has the card).

If you find a previous runner's branch wrong, do not rewrite it: cut a corrected branch under a new name with a
letter suffix, re-stack what follows, and say so in `STATE.md`.

Hand-over as `BRIEF-1.md` says: update `STATE.md` when about two thirds of your context is used or the series
is complete; remove `~/research/keep-up.prs` only if the series is complete (the last branch's tree equals the
source of truth: show the empty `git diff --stat`); hand back in under 250 words: branches cut and verified
this run, where the chain stands, what was hard. Record times with `date -u`. Never claim a build or a test you
did not run.
