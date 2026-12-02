# Brief S5-hyg: wording and changelog on the development branch, before the series is cut again (2026-12-02)

You are an engineer. Work alone: do NOT spawn subagents. An independent review of the pull-request series
(`G2/PRS/REVIEW.md` in `~/projects/nice/scratchpad/2026-10-research-program/` on ivory: read its sections
"Must-fixes that apply to the whole series" and "Findings per branch") found wording in the final tree that
must not reach a pull request. Fix it on the development branch, with **no functional change**. Code: fork
branch `dev/mo-server` at `02b1916a` (worktree `~/projects/nice/.worktrees/mo-server` on ivory, clean; ivory has
no build tree any more: edit and commit there, build and test on eventeo).

1. **`CHANGELOG.md`.** The branch adds thirteen lines for this work; the maintainer wants one short sentence
   per change a user sees. Replace them by at most seven, each a single short sentence ending in ` (#NNN)`
   (the placeholder for its pull request's number, to be filled when one is opened), in the file's existing
   style: the client mode `nice_client midout` for base 64; base 65 in that mode; the API's two endpoints and
   the tables behind them; the scheduled jobs' handling of midout bases; the insertion script; the site's
   display. Nothing about refusals, log levels or anything that reads as a change from an unreleased state.
2. **References to how the work was produced, anywhere in the tree** (code comments, doc comments, test names
   and messages, script docstrings and `--help`, workflow comments): "the proposal", "§3"/"§4"-style section
   numbers of a document that is not in the repository, "earlier draft", "the source", "the plan", stage or
   round names, reviews, audits (the script `midout_audit.py` and the word "audit" for what it does are fine).
   Find them (`git grep -n -i -E 'proposal|draft|§[0-9]|the plan|review' -- api client common jobs scripts web
   schema .github` is a start: read each hit) and reword each so the comment states the fact itself.
3. Nothing else. No behaviour, no test logic, no schema, no file moved.

Then on eventeo (`ssh -o BatchMode=yes claude@eventeo`; on; `touch ~/research/keep-up.hyg`, remove it at the
end; do not power the machine off; one build directory `~/research/t/prs` is there for this): fetch your
commit (push it first to a new fork branch `dev/mo-hyg`), run `just lint`, `cargo test --workspace` with a test
database of your own in the stopped container `e2e-pg` (start it; create your database from the head's
`schema/schema.sql`; drop it and stop the container at the end; 127.0.0.1 only; never a production API or
database) and the `--features gpu` library tests as `G2/PRS/STATE.md` describes them. When all pass:
fast-forward `fork/dev/mo-server` to your commit (`git push fork <sha>:refs/heads/dev/mo-server`; never
force), and dispatch both fork workflows on `dev/mo-server`.

Commit: one commit, plain technical message, trailer naming the model you are. Open no pull request. Write
`G2/BUILD/NOTES-S5HYG.md` (every reworded place as before → after; the new changelog lines; the test results; the
new head; the CI run ids) and hand back in under 150 words. Record times with `date -u`.
