# Brief S4-fix2: the card run's two fixes merged in, and the second review's three items (2026-12-02)

You are the engineer for the second, small fix round of the `midout` server work. Work alone: do NOT spawn
subagents. Read first, in `~/projects/nice/scratchpad/2026-10-research-program/`: **`G2/BUILD/REVIEW-S4C.md`** (the
second review: its should-fixes are your items 2–4, with reproductions), `G2/BUILD/NOTES-S4FIX.md` (the round it
reviewed), `G2/BUILD/NOTES-S3B.md` (the card run; its two client fixes are your item 1), `G2/BUILD/NOTES-S3A.md` (how
to run the end-to-end checks). Code: worktree `~/projects/nice/.worktrees/mo-server`, branch `dev/mo-server` (fork
only), head `09f1c641`. Nobody else commits there now.

1. **Merge `fork/dev/mo-e2e`** (`ffcf859c`: a submission recorded just before a stop signal is now logged;
   `b7a06c72`: the bench's `--help` names the client's real group size) into `dev/mo-server` with a merge commit;
   resolve conflicts with the client changes already on the branch; the client's tests must pass.
2. **The jobs' findings line repeats for ever** (REVIEW-S4C Q4): report at WARN or ERROR only what is new since
   the previous run (above the run's own cursor: say exactly which cursor in a comment), and the standing totals
   in one INFO line. A found number or a disagreement must still be reported at least once, and survive a jobs
   run that crashes before committing (test both).
3. **A megabyte log line from any client** (REVIEW-S4C Q4): refuse a body whose `nice_numbers` has more than 64
   entries (422, the JSON error body; say the limit in the message); in every new log line, cap what is copied
   from a request (the first 8 numbers and a count; strings truncated to 64 characters and logged through the
   logger's structured fields, never spliced into the message).
4. **A NUL in telemetry** (REVIEW-S4C Q2): drop the telemetry with a WARN, as an oversized telemetry is dropped
   today, and record the search; a NUL in `username` or `client_version` stays a 400.
5. **The operator notes' undo recipes** (REVIEW-S4C Q5): give them a first step that makes the base
   unclaimable, in an order that cannot fail on the claims' foreign key while clients run; run every recipe on a
   copy of a database with claims outstanding and a client loop running against it, and keep that as a test or
   a script under the tests' directory if the repository has a place for such scripts (otherwise paste the
   session into your notes).
6. At your final head: `cargo test --workspace --no-fail-fast` with the test database; `just lint`; S3a's two
   end-to-end checks (small bases through the local API with 69 recorded at base 10; `s3a/refusals.py`, updating
   expected answers where this brief changes one and saying which); then dispatch both fork workflows
   (`gh workflow run "GPU Device Parity" -R wasabipesto-bot/nice --ref dev/mo-server`,
   `gh workflow run "Rust Cross-Platform Build, Test, and Release" -R wasabipesto-bot/nice --ref dev/mo-server`)
   and report the run ids without waiting for them.

Not to change: anything listed as an open choice in `DECISIONS.md` item 7 (the credit margin; showing a found
number on the site; whether a check needs a second user; whether a disagreement sends the field back); the API's
5-second answer when the database is down (the card run's note): leave it and say so.

Rules as the first fix round: **127.0.0.1 only**, never a production API or database (container `midout-dev-pg`,
port 55432; `createdb -T` a copy before writing to a database you did not create, and drop only the databases you
created); ivory `nice -n 19`, `-j 2`, one cargo build, `CARGO_TARGET_DIR=<worktree>/target`, **no second build
tree**, stop and report below 8 GB of free disk; **compile before every push**; never force-push, amend a pushed
commit or delete a branch; no pull request; push only to `fork`'s `dev/mo-server`; commit trailer naming the model
you are; plain technical wording in code, comments and commits; changelog one short sentence per user-visible
change; kill only processes whose PID you recorded.

Write `G2/BUILD/NOTES-S4FIX2.md` (head, commits, each item with its test and the log line or answer as it now
reads, the final results, the CI run ids) and hand back in under 250 words. Record times with `date -u`.
