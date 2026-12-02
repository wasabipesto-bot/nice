# Brief: independent review of the second cut, before anything more is pushed (2026-12-02)

You are a reviewer. You wrote none of this. Work alone: do NOT spawn subagents; change no branch, no file outside
the one report named below; push nothing; open no pull request; dispatch no workflow. Record times with `date -u`.

## What you review

Nineteen stacked **local** branches `prs2/midout-01-…` … `prs2/midout-19-…` in the repository `~/projects/nice`
(list them with `git -C ~/projects/nice branch --list 'prs2/*'`; they are checked out nowhere you need: read with
`git show`, `git diff <previous>..<branch>`, `git log`). Base: `origin/main` at `4c4432fa`; each branch is one
commit on the one before. The tree of the last equals the development branch `fork/dev/mo-server` at `caec0a8a`
(I checked). Only 01 and 02 are on the fork; the rest wait for your reading, so that what you find can be fixed in
place. A description for each is drafted in
`~/projects/nice/scratchpad/2026-10-research-program/G2/PRS/bodies2/`.

Read first, in the directory `~/projects/nice/scratchpad/2026-10-research-program/G2/PRS/`: `README.md` (what
"done" means), `REVIEW.md` (the review of the first cut: its must-fixes are what this cut was made to resolve),
`BRIEF-V2.md` and `ADDENDUM-V2-1.md` (what the runners were told), `STATE2.md` (the design of this cut, the
decisions taken while cutting, what each runner ran, the current table). The project's pull-request rules are in
`../../README.md` (search "PR bar") and `../PR-PLAN-2.md` ("What each pull request must not contain").

Checks are still running on a second machine for several branches, so some values in the descriptions are marked
PENDING with the run that will fill them. A pending value is not a finding; a pending value that does not say
what will fill it is.

## Questions, for each of the 19

1. **One discrete change?** Does `git diff <previous>..<branch>` contain only what the title says? Anything that
   belongs to an earlier or later branch; anything unused at this point of the series (a function, a constant, a
   feature flag, a test helper with no caller until later); any change to the `detailed` or `niceonly` paths that
   the description does not state exactly.
2. **Does it stand alone as a state of the repository?** No reference to a later branch in code, comments or
   docs; no test that asserts less than its name says because part was cut out; no doubled or orphaned attribute
   left by the cutting (the second runner found `#[cfg(test)]` twice in a row in 04 and fixed it: look for more
   of that kind in every branch).
3. **The description:** true, complete, short. Every number traceable to a recorded run (`STATE2.md`,
   `../../EXPERIMENTS.md`, `../BUILD/NOTES-*.md`) and attributed to the device it was measured on; nothing claimed
   for a device it did not run on (nothing in this series has run at 64 lanes yet; the fork's parity workflow has
   not run on these branches); no reference to how the work was produced (notes, plans, briefs, agents, reviews,
   model names); the changelog line one short sentence ending in `(#NNN)`, present only where a user sees a
   change.
4. **Commit message:** plain technical wording, same exclusions.
5. **What a careful maintainer would ask first**, and whether the description answers it.
6. **Was the first review's finding for this part resolved?** Go through `REVIEW.md` item by item (per branch and
   series-wide) and say resolved / not resolved / resolved differently, with where.

## Questions for the series and the source

7. **Order and size.** Could any branch be merged before the ones it is stacked on? Does the server arrive before
   anything needs it? Branch 16 adds about 4,400 lines: can it be split into reviewable parts without writing new
   intermediate code, and where exactly would the cut go? Any other branch too large?
8. **The source itself, once more.** One more commit on the development branch is planned before the series is
   final, and it should be the last: list **everything** in the final tree's middle-out files (`git diff
   4c4432fa..fork/dev/mo-server --stat` shows them) that a maintainer would want changed before reading it as
   production code: wording that speaks of how the code came to be, of proposals, stages, prototypes, earlier
   forms or record formats that never shipped (the runner names `scripts/midout_audit.py` and a doubled
   `#[cfg(test)]` before `mod audit` in `common/src/midout/gpu.rs`: confirm or refute, and find the rest);
   functions, constants or arguments nothing uses; stale `allow` attributes; TODOs; comments that contradict the
   code; test names that do not say what is tested. Give file and line for each, and say which branches of the
   series each one touches.
9. **Evidence carried across a no-op change.** Some device and real-client runs were made on a tree that differs
   from the branch's present head only in files the tested binary does not compile (an uncalled database query
   that was removed; an attribute on an examples helper), or only by a doubled attribute. Is a sentence saying
   exactly that acceptable in a description, or must the run be repeated? Say which you would accept as the
   maintainer and give the wording, per case.
10. **What is missing** from the series that a maintainer needs: operator notes, how to run the tests that need a
    database, what is not tested anywhere.

You read; you do not need to build, and the second machine is busy: run nothing on it.

## Output

`G2/PRS/REVIEW2.md` (the only file you write): a table of the 19 with a verdict each (ready / ready after a named
fix / not ready); then **one consolidated fix list**, in the order it should be applied: (a) items for the one
source commit, (b) items per branch that are not in the source (cutting artefacts, placement), (c) description
and commit-message items; each with file and line and the branches it touches; then the findings behind them;
then the answers to 7–10. Must-fixes separated from nice-to-haves. Hand back in under 300 words.
