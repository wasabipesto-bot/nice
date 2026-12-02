# Brief S0 + S1: main merged in, then the server's tables, queries and the two endpoints (2026-12-02)

You are the server engineer for the `midout` mode of the nice-number search (Rust workspace at `~/projects/nice`
on this host, "ivory"; worktrees under `~/projects/nice/.worktrees/`). Work alone: do NOT spawn subagents.
Read first, in `~/projects/nice/scratchpad/2026-10-research-program/`: `G2/BUILD-B.md` (the plan and the
definition of done), **`G2/PROPOSAL-B.md` (your specification: build it as written; where it offers options the
stated default is the decision: §7 items 1–5, §9 items 1–7)**, `G2/MODE-NOTES.md` §6 (what the client already
speaks), `scripts/midout_coordinator.py` and `scripts/midout_audit.py` on the branch (the development server the
client was built against: your endpoints must accept what that client sends and answer what it expects).

## S0: merge main

Fork = git remote `fork` (`wasabipesto-bot/nice`); upstream = `origin` (read only). `fork/dev/mo-mode` is at
`7f210a01`; `origin/main` is at `4c4432fa` (new since the last merge: #276, #278, #279, dependency updates
including diesel 2.3 → 2.4, clap, rand, cc, cookie). Create **`dev/mo-server`** from `fork/dev/mo-mode`, merge
`origin/main` into it with a merge commit, resolve conflicts (changelog lines; anything the diesel update
breaks), build, run the workspace tests that need no card, `just lint`. Push the branch (new branch; never
force-push; never push to `dev/mo-mode` or `origin`).

## S1: what to build on `dev/mo-server`

1. The migration of the proposal's §2 (one additive file under `schema/migrations/`, named as the others are;
   tables, indexes, the sequence or cursor row, read grants), and the diesel schema and model code where the
   existing tables have theirs.
2. The queries behind the two endpoints, in `common/src/db_util/` beside the existing ones: the index-bounded
   claim (order `base_id, id`; aged claims freed; the scan bounded when the front is all live claims), the
   submit transaction (the four primary-key writes), every refusal of the §3 table.
3. `GET /claim/midout` and `POST /submit/midout` in the API crate, typed bodies as §3 gives them, the answers
   and status codes of its table exactly; 204 while no midout base exists; the body-against-field validator;
   nice-number membership checked through `Coord`.
4. The tests of §6 that belong to this stage: `common/tests/midout_queries.rs` (claim order; 8 threads × 100
   claims never share a field; aged claims freed, live ones held; bounded scan; overlapping inserts refused; a
   coordinate change refused while fields exist), one submit test per row of the §3 table, a midout claim id
   sent to the old `/submit`, the validator's unit tests. They follow the existing pattern (real PostgreSQL,
   skipped unless `NICE_TEST_DATABASE_URL` is set).
5. Run them: a PostgreSQL in a rootless podman container **on ivory**, bound to 127.0.0.1 only, with a small
   memory limit (ivory has 7 GB; earlier sessions lost a dev database to the OOM killer: give the container
   1 GB and check `free -g` first), the database built from the repository's own schema files plus your
   migration. Name the container `midout-dev-pg`; leave it running at the end and say so (the next stage uses
   it). Also run the existing database tests of the old paths against the same database: they must still pass.
   If ivory cannot hold the build and the database together, say so and stop rather than work around it.

Not in this stage: the scheduled jobs, the insertion script, the site, changes to the client, any card.

## Rules

- **Never contact the production API or database.** Every URL you use is 127.0.0.1. Do not read or copy
  production credentials; none are needed.
- Builds on ivory: `nice -n 19`, one cargo build at a time, `-j 2`, `CARGO_TARGET_DIR` of your own under the
  worktree (other worktrees share artifact slots otherwise); `df -h /` before you start (stop below 8 GB free).
- **Compile before every push.** Never force-push, amend a pushed commit or delete a branch; open no pull
  request; commit trailer `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>` if that is the model you
  are, otherwise your own.
- Code comments and commit messages carry no mention of plans, briefs, agents, reviews or this directory: plain
  technical wording, as the rest of the repository has. Changelog: one short sentence per change, no PR number
  yet (none exists).
- Where the proposal is silent or cannot be built as written, choose the smallest thing consistent with it,
  and list every such choice.
- Kill only processes whose PID you recorded; never `pkill -f` or `pgrep -f`.

## Notes and hand-back

Write `G2/BUILD/NOTES-S1.md`: the branch head and commit list; the migration as applied (table by table against
§2); each endpoint against §3's table (row, status, body: built, tested by which test); the test results with
commands; every choice where the proposal was silent; every deviation; what S2 and S3 need to know (how to start
the database and the API locally, the environment variables, the test database URL). Then hand back in under
300 words: the branch head, what is built, test counts passed and failed, deviations, the state of the
container, and what you did not finish. A partial result reported as partial is fine; an unreported gap is not.
