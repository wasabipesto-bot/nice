# Brief: an independent review of the pull-request series before it is ever opened (2026-12-02)

You are a reviewer. You wrote none of this. Work alone: do NOT spawn subagents; change no branch; push nothing;
open no pull request. Nineteen stacked branches `prs/midout-01-coord` … `prs/midout-19-wide-bench` are on the fork
(`git -C ~/projects/nice fetch fork 'refs/heads/prs/*:refs/remotes/fork/prs/*'`; base `origin/main` at `4c4432fa`;
each branch is one commit on the one before). The last one's tree equals the development branch
`fork/dev/mo-server` (`02b1916a`), which I have checked. For each branch a description is drafted in
`~/projects/nice/scratchpad/2026-10-research-program/G2/PRS/bodies/<branch with / replaced by ->.md`. Read
`G2/PRS/README.md` (what "done" means) and `G2/PRS/STATE.md` (the cut's design and what each runner ran) in that
directory; the project's pull-request rules are in the same directory's parent, `README.md` (search "PR bar"),
and in `G2/PR-PLAN-2.md` ("What each pull request must not contain").

The maintainer who will receive these has little time and reads each pull request cold. For **each** of the 19,
answer:
1. **One discrete change?** Does the diff (`git diff <previous>..<branch>`) contain only what its title says?
   Anything that belongs to an earlier or later branch, anything unused at this point (a function with no
   caller until three branches later), anything that changes the `detailed` or `niceonly` paths without the
   description saying exactly what?
2. **Does it stand alone as a state of the repository?** No reference to a later branch in code, comments or
   docs (the runners recorded one forward-referencing parenthetical in 03 and 04: find it and any other);
   no test that asserts less than its name says because part of it was cut out; no dead feature flags.
3. **The description:** true, complete and short? Every number in it traceable to a recorded run (look in
   `G2/PRS/STATE.md`, `EXPERIMENTS.md`, `G2/BUILD/NOTES-*.md`, `AUD2/` under the same directory) and attributed to
   the device it was measured on; nothing claimed for a device it did not run on (nothing in this series has
   run at 64 lanes; lavapipe and Metal were not run per branch); no reference to how the work was produced, to
   notes directories, plans, briefs, agents, reviews or model names; the changelog line one short sentence with
   `#NNN` for the number, present only where a user sees a change.
4. **Commit message:** plain technical wording, same exclusions.
5. **What a careful maintainer would ask first** about this branch, and whether the description answers it.

Then for the series as a whole: is the order right (could any branch be merged before the ones it is stacked
on; does the server arrive before anything needs it); which branches are too large to review and how they
could be split without new intermediate code; what is missing from the series that the development branch's
notes promise (operator notes, the design document's place, tests that only run by hand with a database:
is that said where a maintainer will see it).

You read; you do not need to build. If you want to run something, eventeo (`ssh -o BatchMode=yes claude@eventeo`)
has the series' build directory `~/research/t/prs` and the verification scripts named in `STATE.md`; touch
`~/research/keep-up.review` first and remove it at the end; do not power the machine off; never contact a
production API or database.

Output: `G2/PRS/REVIEW.md`: a table of the 19 with a verdict each (ready / ready after a named fix / not
ready), then the findings per branch with file and line, then the series-level points. Must-fixes first. Hand
back in under 300 words. Record times with `date -u`.
