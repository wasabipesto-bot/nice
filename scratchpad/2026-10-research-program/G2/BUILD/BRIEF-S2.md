# Brief S2: the scheduled jobs, the insertion script, the site, and base 64 at full size (2026-12-02)

You are the server engineer for the `midout` mode of the nice-number search, second stage. Work alone: do NOT
spawn subagents. Read first, in `~/projects/nice/scratchpad/2026-10-research-program/`: `G2/BUILD-B.md` (plan and
definition of done), **`G2/PROPOSAL-B.md`** (the specification, built as written with every stated default:
§4 "What the database pays", §5 step 4, §6, §7 item 4), and **`G2/BUILD/NOTES-S1.md`** (what stage 1 built, how
to run the local database and the tests, the choices it made). The code is in the worktree
`~/projects/nice/.worktrees/mo-server`, branch `dev/mo-server` (fork only), head `23a032d8`; build directory
`<worktree>/target`; the database is the podman container `midout-dev-pg` on `127.0.0.1:55432`
(`NICE_TEST_DATABASE_URL=postgres://nice:nice@127.0.0.1:55432/nice`).

## What to build (new commits on `dev/mo-server`)

1. **Jobs.** The per-base loop of the scheduled jobs skips midout bases, so that `--full` does not zero their
   `bases` row; the midout pass of §4: it reads only new midout submissions and dirty chunks, maintains the
   chunk statistics and the credit (`n_count` per accepted submission as mode `midout`, shown inside the
   nice-only figures: §7 item 4, default (i)). Inert while no midout rows exist.
2. **`scripts/insert_midout_fields.rs`** (§5 step 4): writes the `bases`, `midout_bases`, chunk and field rows
   in batches of 10,000 as `insert_fields` does; checks every field with `Coord::field_digits` and `n_count`;
   refuses overlaps and a changed coordinate (stage 1's helper).
3. **The site:** the one more fetch and the wider mode filter the proposal's summary names. Find the site's
   code in the repository, make the smallest change that shows midout credit as §7 item 4 (i) says, and run
   whatever build, lint or tests the site has. If the site cannot be built on this machine, say so and show
   the change by reading.
4. **Tests** (§6, the jobs' part; same pattern as stage 1): incremental equals `--full`; each submission is
   counted once across windows; `--full` keeps midout credit and the midout base's `bases` row; the insertion
   script on a small base (rows written equal the coordinate's own enumeration; a second run refuses).
5. **Left from stage 1:** provoke a write that fails in the middle of the submit transaction and show that no
   partial row remains (a test); re-run the whole workspace suite (`cargo test --workspace --no-fail-fast`, no
   card) at your final head.
6. **Base 64 at full size, locally:** with the script, insert every field of base 64 into the local database
   (and every field of the smallest two or three bases the mode supports, for the end-to-end stage: say which
   bases those are, and whether base 10, whose nice number is 69, is one of them). Then measure and record:
   row counts and the sizes of each midout table and index against §4's estimates (55 MB of fields and indexes
   per base); `EXPLAIN (ANALYZE, BUFFERS)` of the claim at the start, with 10,000 live claims at the front, and
   with half the base at level 1; the time of 8 threads × 1,000 claims; one jobs run, incremental and `--full`,
   with times. Nothing here may be estimated: paste the plans and numbers. Leave the rows in place and say what
   is in the database at the end. The container is limited to 1 GB of memory: if it cannot hold base 64's rows,
   say so, with what you saw, and do not raise the limit above 2 GB.

Not in this stage: the client, any card, the old paths' regression through a real client (stage 3).

## Rules (as stage 1)

- **Never contact the production API or database:** 127.0.0.1 only; no production credentials.
- ivory: `nice -n 19`, one cargo build at a time, `-j 2`, `CARGO_TARGET_DIR=<worktree>/target`; `df -h /` before
  and during (it has 11 GB free: **stop and report if it falls below 8 GB**; you may delete
  `<worktree>/target/debug/incremental` if needed, nothing else outside the worktree).
- **Compile before every push;** never force-push, amend a pushed commit or delete a branch; open no pull
  request; push only to `fork`'s `dev/mo-server`; commit trailer naming the model you are.
- Code comments and commit messages: plain technical wording, no mention of plans, briefs, agents, reviews or
  this directory. Changelog: one short sentence per change, no PR number.
- Where the proposal is silent, choose the smallest thing consistent with it and list every such choice.
- Kill only processes whose PID you recorded; never `pkill -f` or `pgrep -f`.

## Notes and hand-back

Write `G2/BUILD/NOTES-S2.md`: head and commits; each of items 1–6 with what was built, the tests and their
results (commands), the measured plans and sizes pasted in; every choice and deviation; what stage 3 needs (how
to start the API and the jobs locally against this database, which bases are inserted, how to reset a base).
Hand back in under 300 words: head, what is built, tests passed and failed, the numbers of item 6 in three
lines, deviations, the state of the database, anything not finished. Record times with `date -u`.
