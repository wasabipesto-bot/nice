# S4a review: server side of `midout` at `dbddf87c` (2026-12-02)

Reviewer started 06:31 UTC, finished 06:45 UTC (`date -u`). Branch `dev/mo-server`, commits `c8f77cea..dbddf87c`,
held against `G2/PROPOSAL-B.md` (§2–§4, §7 and §9 defaults). The builders' notes were read last. Note: during the
review the branch head moved to `eb4df1fc` (a `gpu-parity.yml` change only); nothing reviewed here changed.

**Verdict: ready.** No must-fix. Two should-fixes (one wrong credit total under a race, one 503 that should be a
4xx) are each a few lines and worth doing before step 5's first claims.

## Must-fix

None. Every path to a wrong *search* result I could think of is closed, and the ones I could exercise held (below,
"What I tried").

## Should-fix

### S1. `--full` can count a midout credit window twice when it overlaps an incremental run
`common/src/db_util/cache.rs:94–107` with `common/src/db_util/midout_jobs.rs:224–268`.
`rebuild_search_totals` locks the n-range cursor (`job_state`) first, then `DELETE FROM cache_search_daily_totals`,
then the full n-range `ADD_TO_TOTALS` (minutes on production), and only then `readd_midout_totals`, which is the first
thing to lock `midout_job_state`. An incremental run that has already passed its n-range windows (so is not stopped
by the `job_state` lock) can commit a midout window between the rebuild's DELETE and its re-add. The re-add then reads
the advanced cursor and adds that window again on top of the row the incremental run inserted:
- for a (date, `midout`, username) key that the DELETE did not hold, the window is counted **twice**, permanently
  until the next `--full`;
- for a key the DELETE did hold, the incremental run waits on that row while the rebuild later waits on the midout
  cursor: a deadlock, one of the two runs aborts (the jobs `unwrap` and exit).

The n-range path avoids this by taking its cursor lock before the DELETE (the comment at `cache.rs:97–98` says so); the
midout cursor needs the same. **Reproduced** in SQL on a copy of `nice_full` (base 64, 131,072 submissions): session A
ran the rebuild's statements in order with a 4 s pause after the DELETE; session B ran one `update_midout_totals`
window (100,000, 110,000] whose user had no prior row; afterwards that user's total was 2,882,303,761,517,117,440,000
against a reference of 1,441,151,880,758,558,720,000 (exactly double). The window between an incremental run's
n-range commit and its midout commit is short, so this needs a manual `--full` started at an unlucky moment; still
a wrong total. Fix: call `midout_jobs::get_midout_cursor(conn)?` right after `set_cache_cursor` in
`rebuild_search_totals` (before the DELETE), and let `readd_midout_totals` reuse that value.

### S2. A NUL in `username`, `client_version` or telemetry answers 503 "retry", not a 4xx
`api/src/midout.rs:77–85`, `common/src/db_util/midout.rs:775–779`. Any diesel error becomes
`MidoutSubmitError::Database` → 503 "The submission was not recorded …; retry." PostgreSQL refuses `\u0000` in
`VARCHAR` and in `JSONB`, so such a body can never be recorded, and the client retries its ladder (about nine minutes)
and exits; the field is then held for the claim's hour. **Reproduced** against the builders' debug `nice_api` (built
05:56 from this tree) on 127.0.0.1:18547 and a copy of `nice_schema`:
```
username "a\u0000b"        -> 503 {"error":"service_unavailable","message":"The submission was not recorded (database error: invalid byte sequence for encoding \"UTF8\": 0x00); retry."}
telemetry {"gpu":"x\u0000"} -> 503 {... (database error: unsupported Unicode escape sequence); retry.}
```
§3's table says a refused body is a 4xx and only a failed write is 503. Fix: in `parse_submission`, refuse (400) a
`\0` in `username`, `client_version`, `shape`, or anywhere in the serialized telemetry. (`/submit` has the same
behaviour, as a 500; out of scope.)

### S3. Credit is invisible for the first 10,000 midout submissions
`jobs/src/main.rs:463–476`. Credit is counted only up to `MAX(midout_submissions.id) − 10,000`. At §5 step 5 (one
machine, ~30 s a field) that is about 3.5 days before the first user sees any midout credit, and then always 10,000
submissions behind (17 min at §4's 10/s). This is what §4 says ("the margin of `WATERMARK_SAFETY_MARGIN`"), and
NOTES-S2 §8 flags it, so it is a decision rather than a defect: a margin sized to the midout rate (e.g. 500 ids; a
midout submission commits within milliseconds of taking its id) would show credit the same hour. By reading.

## Notes

1. **Claim and submit are non-HOT updates** (`midout_fields` is filled at fillfactor 100). Measured on the `nice_full`
   copy: 3,000 claims, 80 HOT (2.7 %). Each claim and each submit therefore writes new entries in all four indexes,
   `idx_midout_fields_cl0` included (the claimed row is still level 0). Harmless at b³ rows (NOTES-S2 measured 55 →
   85 MB per base), but `ALTER TABLE midout_fields SET (fillfactor = 90)` before insertion would make the claim's
   update HOT (it changes only `last_claim_time`, which no index or predicate reads) and halve the index churn.
2. **Claim cost at base 64 half done:** prepared generic plan, 131,072 fields searched, 150 live claims, autovacuum off:
   the first claim after the mass update walked the dead `cl0` entries (99,785 buffers, 39 ms); every later one was an
   Index Scan on `idx_midout_fields_cl0`, Rows Removed by Filter = 150, 615 buffers, 0.9 ms. In production fields leave
   level 0 one at a time, so each dead entry is paid once. Matches NOTES-S2 §8.
3. **The incremental jobs' dirty-chunk query hash-joins over a seq scan of `midout_fields`**
   (`midout_jobs.rs:122–126`; 55 MB, 63 ms for a 10,072-id window at base 64), not the primary-key read §4 describes.
   Cheap at this size; it would follow the credit window's `SET LOCAL enable_hashjoin = off` if bases multiply.
   Measured. The credit window itself is a nested loop over the primary keys as intended (`--full`'s re-add of 121,072
   submissions: 633 ms).
4. **The migration:** one transaction; a second application fails at the first `CREATE TABLE` and changes nothing
   (applied twice to a copy of the pre-change schema; `midout_job_state` still one row). Locks outside the new tables:
   `ShareRowExclusiveLock` + `AccessShareLock` on `bases` and `AccessShareLock` on `bases_pkey`, held to COMMIT; no
   130M-row table is touched. Without `lock_timeout` it would queue behind a jobs transaction writing `bases` and hold
   up later writers of `bases` (reads are not blocked); adding `SET LOCAL lock_timeout = '5s';` after `BEGIN` makes
   "apply between scheduled runs" self-enforcing. Old API on the migrated schema: unaffected (no existing table
   changed). New API on the old schema: both endpoints 503. **New jobs on the old schema panic at start-up**
   (`jobs/src/main.rs:87–90`, `midout_base_ids(...).unwrap()`), n-range work included: fine under §5's order
   (migration before jobs), but an undo that drops the tables must redeploy the old jobs first, as §5 step 3 says.
5. **Level 2 does not require a second user or machine** (`midout.rs:906–911`). A field whose claim expired and was
   handed back to the same client reaches "double-checked" on two runs of one card. §2 says "a second, agreeing
   submission" and the n-range consensus does not look at users either; worth knowing before (b) double-checking.
6. **Unknown body fields are accepted** (`validate.rs:38`, no `deny_unknown_fields`): reproduced (`"extra": 1` → 200
   canon). Fine for forward compatibility; a misspelt counter is still a 422 because it is then missing.
7. **`username` and `client_version` are unbounded** up to the 1 MiB body, and `username` becomes a key of the cache
   tables and the public leaderboard. Same as `/submit`. By reading.
8. **5xx bodies carry the PostgreSQL error text** (S2's examples above). Same as the other endpoints; no credentials
   or SQL, but table and constraint names can appear.
9. **A row the server cannot convert poisons the claim:** `try_claim_midout_field` converts the claimed row after the
   UPDATE inside the transaction (`midout.rs:736`); a conversion error rolls back and answers 503, and the next claim
   takes the same row again, so every client gets 503 until the row is fixed. Unreachable with rows the script
   writes. By reading.
10. **Re-running the insertion on a base whose fields were deleted but whose chunks were not**
    (`insert_midout_base_rows`, `Some(_)` arm, `midout.rs:624–659`) inserts a second set of chunks; `bases`
    progress then sums both. NOTES-S2's removal recipe deletes chunks too, so only a hand-made partial undo hits it.
11. **Nice numbers have no consumer.** They are stored (`midout_submissions.numbers`, decimal strings, unlike
    `submissions`' `{number, num_uniques}` objects) and exposed via PostgREST, but no job, log line or site element
    surfaces them; §4 names only the PostgREST query. A base-64 find would be seen only by someone querying for it.
12. **Spec differences, all listed by the builders:** extra 422s (ascending distinct numbers; `checked ≤ survivors`);
    progress window `(cursor, max]` rather than §4's `(cursor, max − 10,000]` (better: progress is current); caption
    wording. None found that the builders did not list.
13. **Maintainability:** `jobs/tests/midout_pass.rs:23` copies `WATERMARK_SAFETY_MARGIN` by hand (drifts silently if
    the constant changes); `SubmittedResult::of_body` repeats checks `check_against_field` already made;
    `insert_midout_fields` (single-chunk wrapper) exists only for tests. The API tests assert what their names say;
    the concurrent-submission cases (one claim twice at once; two claims of one field at once) are not in the suite
    (I ran them by hand, below).

## What I tried (and found correct)

- **Concurrency, by reading the SQL** (READ COMMITTED throughout): claim = CTE `FOR NO KEY UPDATE SKIP LOCKED` + UPDATE
  in one transaction (a row being submitted is skipped; a row committed to level 1 after the snapshot is re-checked
  and dropped); submit locks the field row before reading prior submissions or the canon, so per field one canon and
  per claim one row; FK key-share locks do not conflict with the claim's lock. Jobs read fields unlocked and write only
  `midout_chunks`/`bases`/totals, which the API never writes.
- **Over HTTP** (builders' debug `nice_api` from this tree, 127.0.0.1:18547, base 10 under `midout:0,1,0` on a copy of
  `nice_schema`; PID recorded and killed): 20 identical submissions of one claim in parallel → 1 `canon`, 19
  `already_recorded`, one row; two claims of one field (first expired, field re-issued) submitted in parallel with
  different counters → one `canon`, one `check` with `matches_canon = false`, level stays 1; float `claim_id` → 400;
  duplicate key → 400; NUL cases (S2).
- **On a copy of `nice_full`** (all 262,144 base-64 fields): the claim plan (note 2), HOT ratio (note 1), the jobs'
  dirty-chunk, chunk-recompute (2 chunks via `idx_midout_fields_chunk`, 3.9 ms) and credit plans (note 3), the S1 race.
- **Migration** applied once and twice to a copy of the pre-change schema, with its lock list (note 4).
- **Jobs incremental vs `--full`:** progress is a pure function of current levels, recomputed for every chunk with a
  submission above the credit cursor (a superset of the margin window), so incremental equals `--full` except for
  hand edits, which only `--full` sees (the jobs test covers this). Credit: windows commit with their cursor; correct
  except S1.

## Not read or not checked

- **No build and no test run of my own.** My debug build of `nice_api`/`nice_jobs` was stopped by PID at 06:37 when `/`
  fell below 8 GB (another build was running beside it), and its target directory deleted; the HTTP probes used the
  builders' binary instead. The suite (`cargo test` with `NICE_TEST_DATABASE_URL`) was not re-run; the jobs binary was
  not run (S1 is reproduced in SQL with the binary's statements).
- Not read: `client/src/midout_route/tests/local_api.rs` (client side, S4b's scope), `common/tests/*` beyond their
  test lists, the CHANGELOG lines, `coord.rs` beyond the added `field_contains`.
- Not checked: PostgREST's handling of the new tables and its `numbers=neq.[]` filter, the site in a browser, any
  plan at production statistics beside the 130M-row tables.

Scratch databases `s4a_review`, `s4a_tests`, `s4a_mig` and the worktree `.worktrees/s4a` were removed at the end;
`nice_full` and the branch are untouched.
