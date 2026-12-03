# Brief S6: the end-to-end proof once more, at the final head (director, 2026-12-03 08:49 UTC)

You are an engineer. Work alone (no subagents). The code is final on the fork branch `dev/mo-server` at
**`dd8d9188`** (repository `~/projects/nice` on this host, "ivory"; builds and tests on a second machine,
"eventeo", `ssh -o BatchMode=yes claude@eventeo`, which is on and must stay on: hold file
`~/research/keep-up.s6`, yours, removed at the end; never power it off). Its tree is also the tree of the last
review branch. Stage S3a proved the path end to end on 2026-12-02 at an earlier commit
(`G2/BUILD/NOTES-S3A.md` under `~/projects/nice/scratchpad/2026-10-research-program/`: read it for how each thing
was run; `G2/BUILD/s3a/` has its scripts, `refusals.py` among them). Several fix rounds came after it. **Your job
is to repeat that proof at `dd8d9188` and to change nothing**: no commit, no push, no edit of the repository; if
something fails, you report it with the evidence, you do not fix it.

Rules: everything runs on eventeo against a local stack only (PostgreSQL in your own rootless container with its
own name and port, the API and jobs binaries built from `dd8d9188`, every address 127.0.0.1); the production API
and database are never contacted; every script sources `~/research/scripts/env.sh`. Another job of mine
(`~/research/prs3/db.sh dd8d9188 dirDD`: worktree `.worktrees/p3db`, target `t/p3db`, container `p3-pg` on port
55436) may still be running when you start: do not use its worktree, target, container or port, and build in your
own target directory (reuse of an existing warm target directory that nothing else is using is fine; say which).
No card is needed; do not start device jobs. Record times with `date -u` and write the time the clock shows.
Never claim a test you did not run or whose result you did not read. If the harness declines an action, do not
work around it: say so.

What to run, each with its command, its exit status and the numbers:
1. **The client's tests on a local stack** (`client/src/midout_route/tests/local_api.rs`, which says what it needs:
   `NICE_TEST_MIDOUT_DB`, `_API`, `_JOBS`, `_API_BIN`, `_API_PORT`): a fresh database from `dd8d9188`'s
   `schema/schema.sql`, bases 10, 12 and 13 inserted by `scripts/insert_midout_fields.rs`, the API running on it,
   `--test-threads 1`. They must pass, not skip. Afterwards **read the database yourself**: the nice number 69 at
   base 10 must be in the middle-out submissions (quote the row: field, numbers, whether it is the canon), every
   field of the three bases must be searched and consistent, and the jobs' output must show the finding. Leave
   that database and its container **running** at the end and write its URL into the notes: I will read the row.
2. **The refusals**: `G2/BUILD/s3a/refusals.py` (copy it to eventeo; read it first) against the same API: every
   case must get the answer the script expects (S3a: 79 of 79). If the script needs adapting to a renamed option
   or path, say exactly what you changed.
3. **The old paths on the same stack**: with a few n-range fields in that database (as S3a did), the existing
   `niceonly` and `detailed` modes of the client built from `dd8d9188` against this API on the CPU (small bases or
   whatever S3a used): claims and submissions accepted as before; and `GET /claim/niceonly` etc. unchanged in
   shape (compare with S3a's record).
4. **Late and duplicate submissions, an aged claim re-issued** as S3a provoked them (its notes say how), and the
   restart test of item 1.
5. `nice_client --help` and `nice_client midout --help` from the built binary: paste both.

Deliver `G2/BUILD/NOTES-S6FINAL.md`: a table (item, command, result, the S3a result beside it), the quoted database
rows, anything that differs from S3a and why, anything not run and why, and the database URL left running. If the
harness declines the write, hand back the text and say so. Hand back in under 200 words.
