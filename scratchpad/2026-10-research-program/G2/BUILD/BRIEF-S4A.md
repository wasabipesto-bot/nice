# Brief S4a: independent review of the server side of `midout` (2026-12-02)

You are a reviewer. You did not write this code. Work alone: do NOT spawn subagents; change nothing on the
branch; push nothing. Your output is a ranked list of findings, each one checked.

**What to review:** fork branch `dev/mo-server` at `dbddf87c` (worktree `~/projects/nice/.worktrees/mo-server` on
this host, ivory; make your own detached worktree at that commit for any experiment, under
`~/projects/nice/.worktrees/s4a`, with its own `CARGO_TARGET_DIR`). The server-side commits are
`c8f77cea..dbddf87c` (`git log --stat`): the migration `schema/migrations/2026-12-02_midout.sql` and `schema.sql`;
`common/src/db_util/midout.rs`, `midout_jobs.rs`; `common/src/midout/validate.rs`, `coord.rs`, `wire.rs` (the
parts they touch); `api/src/midout.rs` and its wiring; the jobs' changes; `scripts/insert_midout_fields.rs`;
`web/index.html`; the tests. **The specification is
`~/projects/nice/scratchpad/2026-10-research-program/G2/PROPOSAL-B.md`**, built as written with every stated
default (§7, §9); the builders' notes are `G2/BUILD/NOTES-S1.md`, `NOTES-S2.md`, `NOTES-S3A.md` (read them last, so
that their framing does not become yours).

**What to look for, in this order:**
1. **Wrong results:** a field handed to two clients as canon; a field marked searched without a valid
   submission; a submission accepted for the wrong field; lost updates under concurrency (read the SQL for its
   isolation level and locks; think through two submits, a submit against a re-issue, a claim against a jobs
   run); the jobs counting a submission twice or never; `--full` against incremental.
2. **The migration:** locks it takes and for how long on a database with 130-million-row tables beside it;
   whether it can be applied twice, applied half, or undone as the proposal's §5 says; what an old API binary
   does on the migrated schema and a new binary on the old one.
3. **Input handling:** every field of the two request bodies (sizes, integer ranges, big integers as numbers
   and as strings, unknown fields, missing fields, enormous telemetry, a body of megabytes), SQL built from
   input, panics reachable from a request (`unwrap`, `expect`, slicing, arithmetic overflow), what a 5xx leaks.
4. **Cost:** every query's plan at base 64's size (a local PostgreSQL holds all 262,144 fields: container
   `midout-dev-pg`, `127.0.0.1:55432`, user and password `nice`, database `nice_full`; copy it before you write
   to it, e.g. `createdb -T`), the claim's scan bound, index bloat, the jobs' work per run.
5. **Against the specification:** every place where the code differs from the proposal's §2–§4 and its
   defaults, whether or not the builders listed it.
6. **Maintainability:** anything a maintainer reading this cold would trip over; tests that assert less than
   their names say; dead code; comments that describe history rather than the code.

**How:** read the code yourself; for every finding give file and line, why it is wrong, and a reproduction
(a test in your own worktree, an SQL session, or a request against an API you start on 127.0.0.1) or say
plainly "by reading only". Never contact a production API or database. ivory: `nice -n 19`, `-j 2`, one cargo
build at a time (another agent may be building: wait rather than run two), stop below 8 GB of free disk.
Kill only processes whose PID you recorded.

**Output:** `G2/BUILD/REVIEW-S4A.md`: verdict in one line (ready / ready after the must-fixes / not ready);
findings as must-fix, should-fix, notes, each with its evidence; what you did not read or could not check.
Hand back in under 250 words. Finding nothing is an acceptable result only with a list of what you tried.
