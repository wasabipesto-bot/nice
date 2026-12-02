# Brief S4-fix: the review's and the soundness pass's findings (2026-12-02)

You are the engineer for the fix round of the `midout` server work. Work alone: do NOT spawn subagents. Read
first, in `~/projects/nice/scratchpad/2026-10-research-program/`: `G2/BUILD-B.md` (plan), **`G2/BUILD/REVIEW-S4A.md`**
and **`G2/BUILD/SOUNDNESS-S4B.md`** (the findings, with file and line and reproductions), `G2/PROPOSAL-B.md` (the
specification), `G2/BUILD/NOTES-S1.md`, `NOTES-S2.md`, `NOTES-S3A.md` (how to build, start and test locally). Code:
worktree `~/projects/nice/.worktrees/mo-server` on branch `dev/mo-server` (fork only), head `eb4df1fc` or later.

**Another engineer may still commit `.github/workflows/gpu-parity.yml` in this same worktree** (a CI fix): never
stage that file, never use `git add -A`, `git add .` or `git commit -a`; stage your own files by name; leave any
change that is not yours untouched; before each push `git pull --ff-only fork dev/mo-server` if the remote moved.

The rule for this round: the proposal's semantics stay as written (what a claim, a canon and a check are; the
statuses of §3's table; the credit margin; no site change for found numbers). What changes is that nothing goes
wrong silently: errors are refused or logged where an operator will see them, and derived statistics never
claim more than the rows justify. Each item needs a test that fails before the fix.

1. **Credit counted twice** (REVIEW S1): in the `--full` rebuild, take the midout cursor's lock before the
   DELETE. Test: the reviewer's reproduction as a test.
2. **A NUL in a string** (REVIEW S2): `username`, `client_version`, any string inside telemetry or elsewhere in
   the body that PostgreSQL cannot store answers 400 with the JSON error body and writes nothing. Test over HTTP.
3. **A check that disagrees with its canon** (SOUNDNESS way 1): the API logs it at ERROR with the field, both
   submission ids, both sets of counters and both `numbers`; when the check carries a nice number the canon
   lacks, the log says so in words. A late submission for a field whose canon row is missing answers a
   non-retryable error with a clear message, not "503 retry", and is logged at ERROR.
4. **Nice numbers** (SOUNDNESS way 2, REVIEW note 11): every accepted submission (canon or check) with a
   non-empty `numbers` is logged at WARN with base, field, claim, user and the numbers; a refused body that
   carried `nice_numbers` is logged at ERROR with the numbers and the reason for the refusal.
5. **Zero counters** (SOUNDNESS way 3): accepted as today, logged at WARN when a canon has `survivors` or
   `checked` equal to zero for a field of base 64 or above.
6. **The jobs say what they saw:** each run of the midout pass logs one summary line; at WARN or ERROR when
   non-zero: fields whose check disagrees with the canon (list up to 20 ids), submissions carrying numbers
   (list them), fields at level 1 or more whose canon row is missing.
7. **A chunk never claims more than its fields** (SOUNDNESS way 4): when the fields present in a chunk do not sum
   to the chunk's `range_size`, or a chunk has no fields, the jobs log an ERROR and report that chunk as not
   searched (`minimum_cl` 0, `checked_niceonly` only what the present searched fields justify); the base row
   follows. No schema change.
8. **Operator steps** (SOUNDNESS way 5, REVIEW notes 4, 10): (a) the migration starts with
   `SET LOCAL lock_timeout = '5s';` after `BEGIN`, with a comment saying why; (b) the jobs on a schema without the
   midout tables log a WARN once and do the n-range work as before, instead of panicking; (c) the insertion
   script refuses a base whose chunks exist without fields, and refuses bases no client build searches unless
   `--any-coordinate` is given (SOUNDNESS way 6: bases 68–70 today); (d) look at how the existing `fields` table
   treats `canon_submission_id` in `schema/schema.sql`: if it has a foreign key, give `midout_fields` the same
   in the (still unapplied) migration and in `schema.sql`; if it has none, add none; (e) an operator's page in
   the place where this repository documents server operation (if there is none, a section at the top of the
   migration file and in the insertion script's `--help` is enough): the order of the rollout and of each undo
   (proposal §5), how to reset a field or a base (and that the chunk statistics need `--full` afterwards), what
   disqualifying a submission does and does not do (credit only; the SQL to put a version's fields back to
   unsearched), and that an older jobs binary must not run `--full` once midout rows exist.
9. **Small:** the jobs test imports the margin constant instead of copying it (REVIEW note 13).

Not to change (they are put to the maintainer as open choices): the 10,000-submission credit margin; showing a
found number on the site; whether a check needs a second user; whether a disagreeing check sends the field back
to unsearched; the table's fillfactor.

## Rules

- **Never contact the production API or database:** 127.0.0.1 only (container `midout-dev-pg`, port 55432, user
  and password `nice`; `createdb -T` a copy before writing to a database you did not create; drop your copies
  and the nine `s4b_*` databases at the end).
- ivory: `nice -n 19`, one cargo build at a time, `-j 2`, `CARGO_TARGET_DIR=<worktree>/target`; the disk has
  about 11 GB free and one build tree takes 14 GB: **do not create a second build tree**; stop and report below
  8 GB free.
- **Compile before every push;** one commit per item or per coherent group; never force-push, amend a pushed
  commit or delete a branch; open no pull request; push only to `fork`'s `dev/mo-server`; commit trailer
  naming the model you are; plain technical wording in code, comments and commits (no mention of reviews,
  audits, briefs, agents or this directory); changelog: one short sentence per user-visible change.
- At your final head: the whole workspace suite (`cargo test --workspace --no-fail-fast`, with
  `NICE_TEST_DATABASE_URL`), `just lint`, and S3a's two end-to-end checks again (`G2/BUILD/NOTES-S3A.md`: the
  small bases through the local API, with 69 recorded at base 10; `s3a/refusals.py`, whose expected answers you
  update where this brief changes one, saying which).
- Kill only processes whose PID you recorded; never `pkill -f` or `pgrep -f`.

## Notes and hand-back

Write `G2/BUILD/NOTES-S4FIX.md`: head and commits; for each of items 1–9 what changed, the test, and the log line
or answer as it now reads (paste them); anything you could not do as written and why; the final suite, lint and
end-to-end results. Hand back in under 300 words. Record times with `date -u`.
