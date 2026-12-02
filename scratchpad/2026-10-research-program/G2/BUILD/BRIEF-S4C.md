# Brief S4c: a second pair of eyes on the fix round (2026-12-02)

You are a reviewer. You did not write this code. Work alone: do NOT spawn subagents; change nothing on the
branch; push nothing. Review exactly the six commits `eb4df1fc..09f1c641` of the fork branch `dev/mo-server`
(`git -C ~/projects/nice log --stat eb4df1fc..09f1c641`; read with `git show`; the worktree
`~/projects/nice/.worktrees/mo-server` is at that head: do not edit it). They answer two reports, which you read
first: `G2/BUILD/REVIEW-S4A.md` and `G2/BUILD/SOUNDNESS-S4B.md` in
`~/projects/nice/scratchpad/2026-10-research-program/`; the engineer's brief and notes are `G2/BUILD/BRIEF-S4FIX.md`
and `G2/BUILD/NOTES-S4FIX.md`.

Questions, in order:
1. Does each of the nine items of the brief really do what it says, and does its test fail without the fix
   (judge by reading the test; run it if you can without a second build tree)?
2. Did any fix introduce a new wrong result, a new lock-order problem (the `--full` rebuild now locks the midout
   cursor first: against which other transactions can it deadlock or wait for ever?), a new way to refuse a
   valid submission (the NUL check; the 409 for a missing canon), or a change of the proposal's semantics that
   the brief said to leave alone?
3. The jobs' new guard reports a chunk as not searched when its fields do not sum to its range: can a healthy
   chunk ever trip it (rounding, the last chunk of a base, fields that straddle chunks, a base inserted with an
   older script)? Check against the rows of the local database `nice_full` (container `midout-dev-pg`,
   `127.0.0.1:55432`, user and password `nice`; read only, or `createdb -T` a copy and drop it afterwards).
4. The new log lines: is anything logged at ERROR that will fire in normal operation, or at WARN so often that
   it would be ignored? Is any secret or anything a user typed logged unescaped?
5. The operator notes (printed by the insertion script's `--help` and at the top of the migration): follow each
   recipe on a copy of the database; say which step is wrong, missing or dangerous.

You may run tests with the existing build tree (`CARGO_TARGET_DIR=~/projects/nice/.worktrees/mo-server/target`,
`nice -n 19`, `-j 2`, `NICE_TEST_DATABASE_URL=postgres://nice:nice@127.0.0.1:55432/nice`) when no other cargo
process is running (`pgrep -x cargo`): do not create a second build tree (the disk has 9 GB free; stop below
8 GB). Never contact a production API or database. Kill only processes whose PID you recorded.

Output: `G2/BUILD/REVIEW-S4C.md` (verdict in one line; findings as must-fix, should-fix, notes, each with file and
line and how you know). Hand back in under 200 words. Record times with `date -u`.
