# S4-fix2 notes: the card run's fixes merged, and REVIEW-S4C's three should-fixes (2026-12-02)

Brief: `G2/BUILD/BRIEF-S4FIX2.md`. Started 07:56:43 UTC, pushed 08:52:03, finished 08:53 (`date -u`). Worktree
`~/projects/nice/.worktrees/mo-server`, branch `dev/mo-server`, pushed to `fork` only, as a fast-forward
`09f1c641..02b1916a`. There was no force-push and no PR. Only 127.0.0.1 was contacted: PostgreSQL `midout-dev-pg`
on :55432 and the APIs on 18570/18571.

## Head and commits

**Head `02b1916a`** (= `fork/dev/mo-server`):

| commit | item |
|---|---|
| `74b11cd7` | 1: a merge commit of `fork/dev/mo-e2e` (`ffcf859c`, `b7a06c72`). It had no conflicts. `cargo test -p nice_client`: 49 passed |
| `2b2b2840` | 3, 4: the API's log-line caps, the 64-number limit, and telemetry with a NUL dropped |
| `d9eb805f` | 2, 5: jobs findings reported once (with a new cursor), the operator notes' undo recipes, and their test; changelog |
| `02b1916a` | 4: the dropped-telemetry WARN is now logged only after the search is recorded (it was logged at parse time) |

Changelog: two existing lines were reworded (the NUL line and the log line), the findings line was reworded, and one
line was added (64 numbers). The merged client log fix has no line, because the mode is unreleased (as in S4-fix).

## Items

**2. Findings once.**
- A new column, `midout_job_state.last_reported_submission_id` (`BIGINT NOT NULL DEFAULT 0`), is in the migration
  and in `schema.sql`.
  - It is the findings cursor, documented in `report_new_midout_findings`, `main.rs` and the migration.
  - It is **not** the credit cursor `last_submission_id`. The credit cursor stays 10,000 ids behind the newest
    submission, so a window above it would repeat the same submissions run after run.
- Each run does the following:
  1. It prints one INFO line of standing totals.
  2. It reads a watermark, `MAX(id)` under `LOCK TABLE midout_submissions IN SHARE MODE`.
     - The lock waits for every insert in flight, so no lower id can commit later.
     - `lock_timeout` is 2 s. If the lock times out, the run prints a WARN and the next run reports.
  3. In one transaction, it locks the cursor and prints the ERROR line (new disagreements) and the WARN line (new
     numbers) for ids in `(cursor, watermark]`. It then moves the cursor and commits.
  4. If a run crashes before that commit, the next run reports the same findings again.
- Tests:
  - `findings_of_the_tables`: old findings are not reported; new ones are reported once; an `Err` before the
    commit leaves the cursor, and the next run reports again; lists stop at 20 items with `...`.
  - `findings_watermark_waits_for_inserts`: the watermark gives `None` after 2 s while an insert is open, and waits
    for it otherwise.
  - The jobs binary test: a check and a number are reported once and do not appear on the next incremental run or
    on `--full`. In a crash run, a trigger refuses to move the cursor and the binary exits non-zero. The next run
    reports `16003`; the run after that does not.
- **A choice made beyond the brief's wording:** a searched field without its canon row stays at ERROR on every run.
  - Unlike a finding, this is a state, not a submission, so it has no place above a cursor. An operator's edit
    caused it, and the reset recipe clears it.
  - Incomplete chunks also stay at ERROR on every run, unchanged.
- The lines as printed (S3a e2e 1):
```
Middle-out totals: 0 fields whose check disagrees with the canon; 1 submissions with nice numbers; 0 searched fields whose canon row is missing.
WARN: Middle-out, new since the last report (submissions 1 through 70): 1 submissions report nice numbers [submission 45 (base 10, field 10): ["69"]].
Middle-out findings reported through submission 70.
ERROR: Middle-out, new since the last report (submissions 16001 through 16002): 1 checks disagree with their canon [submission 16001 (base 64, field 2001, canon …)].
ERROR: 1 middle-out fields are recorded as searched but their canon row is missing [18000]; reset them (see the operator notes).
```
- Dev databases built from the earlier migration lack the column. I added it to my copies with `ALTER TABLE`.
  Production has never had the migration.

**3. Bounded lines.**
- A body with more than 64 `nice_numbers` is refused with 422 before the claim lookup:
  `{"error":"unprocessable_entity","message":"the submission reports 65 nice numbers: at most 64"}`.
- Every new line now carries server text only in its message. What it copies from a request is in structured fields
  (`user`, `client`, `shape`, `nice_numbers` (first 8), `nice_numbers_count`, `canon_*`, `lacking_*`, `claim`,
  `base`, `v_start`, `answer`). Each string is cut to 64 characters plus `...`, and the logger quotes and escapes it.
- The answer text is capped at 64 characters too, because it can quote the body.
- Tests:
  - `what_a_line_copies_is_capped` (unit).
  - The HTTP test sends a body of 100,000 numbers plus 150 KB of `u\n`: it gets 422 and one ERROR line under
    1,000 bytes.
  - The updated alert tests.
- A line as logged:
```
ERROR nice_api::midout: middle-out submission with nice numbers refused (422) search_mode="midout" user="\"s3a\"" nice_numbers="[\"0\", \"1\", \"2\", \"3\", \"4\", \"5\", \"6\", \"7\", ...]" nice_numbers_count="100000" claim="1000000000000500" base="10" v_start="\"47\"" answer="the submission reports 100000 nice numbers: at most 64"
ERROR nice_api::midout: middle-out check disagrees with its canon: base 10, field 4, claim 1000000000000004; check submission 6 (survivors 3, checked 2, slices 1, 0 nice numbers); canon submission 5 (survivors 0, checked 0, slices 1, 0 nice numbers). The canon is kept and the field keeps its level. search_mode="midout" user="first" client="3.4.9-dev" shape="0,2" nice_numbers="[]" ... canon_user="second" ...
```
- The existing INFO "New Submission" line still logs `username` uncapped. It is not a new line, so I left it.

**4. NUL in telemetry.**
- `parse_submission` drops the telemetry and notes the reason. The submission is recorded with `telemetry` NULL.
  The WARN is logged after recording, and not for `already_recorded`.
- A NUL in `username`, `client_version`, `shape` or the coordinate is still a 400.
- An oversized telemetry is still a 413; I did not change it.
- Tests: the unit test (three telemetry cases, including one that is also over 16 KB) and the HTTP test
  `telemetry_with_a_nul_is_dropped`.
- The line:
  `WARN nice_api::midout: middle-out submission's telemetry dropped, it contains a NUL character: the search is recorded without it (claim 1000000000000035) search_mode="midout" user="s3a" client="3.4.9-dev"`

**5. Undo recipes.**
- New step 0 closes the base: `UPDATE midout_fields SET last_claim_time = '9999-12-31' WHERE base_id = B AND
  check_level = 0`. The note also gives the reopen SQL.
- Undo 5 and undo 4 now begin with
  `SELECT COUNT(*) FROM (SELECT 1 FROM midout_fields WHERE base_id = B FOR UPDATE) AS locked`, then delete
  submissions, then claims.
  - Undo 4 then deletes the fields, chunks, `midout_bases` and `bases`, followed by `just jobs-full`.
  - Undo 5 leaves the fields closed.
- **Found while testing:** `'infinity'` (the reviewer's suggestion) breaks the API. Chrono cannot read it, so every
  submit to such a field would answer 503 for ever. The notes say so.
- Test `operator_notes_with_clients_running` (in `common/tests/midout_insert_and_jobs.rs`, the repository's place
  for such tests):
  - It takes each SQL block **from the notes' text** and runs it on bases 25 and 30 (625 and 900 fields).
  - Three client loops run throughout on the server's claim and submit functions, keeping claims outstanding.
  - The recipes run in this order: reset field, client-version SQL, close, undo 5, reopen, undo 4, then undo 1
    rolled back.
  - It asserts that no claim lands on a closed base, and that the base is empty after each undo.
  - An undo waits for a submission in flight. A submission that arrives during an undo waits for it, then gets
    `Database` (503), then `UnknownClaim` (404).
  - The loops see no other error.
- I also ran the recipes over HTTP: the API binary on a copy of `nice_small`, with two Python client loops
  (`s3a/loop-s4fix2-{a,b}.log`):
```
08:51:43 base 12: searched 0, open 12, claims 4, submissions 0
08:51:43 close base 12 exit 0 UPDATE 12
08:51:43 undo5 base 12 exit 0 BEGIN | 12 | DELETE 0 | DELETE 4 | UPDATE 12 | COMMIT
08:51:47 base 13: searched 2, open 11, claims 6, submissions 2
08:51:47 undo4 base 13 exit 0 BEGIN | 13 | DELETE 2 | DELETE 6 | DELETE 13 | DELETE 13 | DELETE 1 | DELETE 1 | COMMIT
08:51:50 after 3 s: base 12: … claims 0, submissions 0 | base 13: … 0 | bases row 13: 0
```
  The loops' held claims then got 404 "unknown claim".

Not changed, as briefed: the open choices in DECISIONS item 7. The API's 5 s answer while the database is down is
left as it is.

## Final results (at `02b1916a`)

- **Suite:** `CARGO_INCREMENTAL=0 NICE_TEST_DATABASE_URL=…/s4fix2_test cargo test -j 2 --workspace --no-fail-fast`,
  08:17–08:49: **365 passed, 0 failed, 52 ignored**, exit 0.
- **`just lint`:** exit 0 (only the existing `web-sys` manifest warning).
- **S3a e2e 1**, run over `s4fix2_e2e`, a copy of `nice_small` plus the column: **pass**. 35 fields; 69 was recorded
  at base 10 and reported once by the jobs.
- **S3a e2e 2**, `s3a/refusals.py` on :18571: **79 of 79 as expected**, exit 0. The output is
  `s3a/refusals-s4fix2.out`.
  - Changed expected answers: a NUL in a telemetry string or key was 400 and is now **200 canon with the telemetry
    stored NULL** (moved to the script's end).
  - Added cases: 65 numbers gives 422; 100,000 numbers with an unknown claim gives 422; 64 numbers reaches row 4
    (422 "not in the field").
- **CI** (dispatched, not awaited): GPU Device Parity **46845340475**; Rust Cross-Platform **46845345828**.

## Left

- My databases `s4fix2_test`, `s4fix2_e2e` and `s4fix2_http` were dropped.
- The two APIs and two loops were stopped by their recorded PIDs (2396116, 2396119, 2397698, 2397701).
- Disk was at its lowest at 9.7 GB free.
