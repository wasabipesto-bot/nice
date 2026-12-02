# S4-fix notes: the review's and the soundness pass's findings (2026-12-02)

Brief: `G2/BUILD/BRIEF-S4FIX.md`. Started 06:51:48 UTC, pushed 07:11:19, final checks done 07:44:59 (`date -u`).
Worktree `~/projects/nice/.worktrees/mo-server`, branch `dev/mo-server`, pushed to `fork` only (fast-forward from
`eb4df1fc`; no force-push, no PR). Only 127.0.0.1 was contacted (PostgreSQL `midout-dev-pg` :55432, APIs on
18560/18561). The workflow file `.github/workflows/gpu-parity.yml` was never touched or staged.

## Head and commits

**Head `09f1c641`** (= `fork/dev/mo-server`):

| commit | items |
|---|---|
| `30af13a9` | 1 (and the table check 8(b) needs) — jobs: middle-out cursor locked before the full rebuild's DELETE |
| `eade013c` | 2 — api: NUL in any string → 400 |
| `8e0928bb` | 3, 4, 5 — api: ERROR/WARN lines; missing canon → 409 |
| `a509b1df` | 6, 7, 8(b), 9 — jobs: findings line, incomplete chunks, no-tables mode, margin constant |
| `544ae97d` | 8(a), 8(c), 8(e) — migration lock_timeout, operator notes, two insertion refusals |
| `09f1c641` | rustfmt and clippy fixes to the above |

Each user-visible change has one changelog line (seven lines added under Unreleased).

## Items

**1. Credit counted twice.** `cache::rebuild_search_totals` now reads `midout_jobs::get_midout_cursor` (which takes
`FOR UPDATE`) right after `set_cache_cursor`, before the DELETE; `readd_midout_totals(conn, cursor)` takes that value.
Test `full_rebuild_and_incremental_window` (`common/tests/midout_insert_and_jobs.rs`): the reviewer's race made
deterministic — a third session holds `LOCK TABLE submissions IN ACCESS EXCLUSIVE MODE` so the rebuild is stopped
between DELETE and re-add; meanwhile `update_midout_totals` adds window (20, 30] for a user with no row. **Before the
fix it failed with the user's total doubled** (`late 42` vs `late 21` on both days); after, the incremental run waits
on the cursor and the totals equal the reference.

**2. NUL.** `parse_submission` refuses a NUL in `username`, `client_version`, `shape`, `field.coordinate`, or any key
or string of the telemetry (recursive), as `BodyRefusal::Malformed` → 400. Tests: HTTP in `row1_unparsable_and_oversized`
(six cases; failed before with 503), unit `a_nul_in_any_string_is_malformed`. Answer now:
`400 {"error":"bad_request","message":"username contains a NUL character"}` (also `client_version …`, `telemetry …`).

**3. Disagreeing check / missing canon.** `MidoutSubmitted` now carries `base`, `field_id` and, for a check, the canon's
id and result; new `MidoutSubmitError::CanonMissing` (level ≥ 1 with no canon id, or a canon id with no row) → **409**
(the client stops; was 503 "retry"). Tests: HTTP `disagreement_and_numbers_are_logged` and
`a_missing_canon_is_refused_and_logged` (log captured through a global tracing subscriber), unit
`alerts_of_recorded_submissions`. Lines as logged by the API binary (refusals run below):
```
ERROR nice_api::midout: middle-out check disagrees with its canon: base 10, field 4, claim 1000000000000004; check submission 6 (user "first", client "3.4.9-dev", shape 0,2, survivors 3, checked 2, slices 1, nice numbers []); canon submission 5 (user "second", client "3.4.9-dev", shape 0,2, survivors 0, checked 0, slices 1, nice numbers []). The canon is kept and the field keeps its level. search_mode="midout"
```
with a number the canon lacks the line also says `The check reports nice numbers the canon lacks: [69].` (test-asserted).
```
409 {"error":"conflict","message":"field 21 is recorded as searched (level 1) but its canon submission 33 does not exist, so this search cannot be compared with it; nothing was recorded, and the field needs an operator to reset it"}
ERROR nice_api::midout: middle-out submission not recorded, its field's canon is missing: field 21 is recorded as searched (level 1) but its canon submission 33 does not exist, … (claim 1000000000000033, user "first", base 12, nice numbers []) search_mode="midout"
```

**4. Nice numbers.** Every recorded canon or check with numbers → WARN; any non-200 answer (400–503) to a body whose
raw JSON has a non-empty `nice_numbers` → ERROR with the numbers and the answer (also when it did not parse).
```
WARN nice_api::midout: middle-out canon submission 12 reports nice numbers: base 10, field 10, claim 1000000000000012, user "s3a": [69] search_mode="midout"
ERROR nice_api::midout: middle-out submission with nice numbers refused (422 50 is not nice in base 10): nice numbers ["50"], claim 1000000000000000, user "s3a", base 10, v_start "47" search_mode="midout"
ERROR nice_api::midout: middle-out submission with nice numbers refused (400 malformed submission: invalid type: integer `69`, expected a string at line 1 column 204): nice numbers [69], claim 1000000000000000, user "s3a", base 10, v_start "47"
```

**5. Zero counters.** A canon at base ≥ 64 (`ZERO_COUNTER_BASE`) with `survivors` or `checked` 0 → WARN; still accepted.
Unit test only (no base-64 fixture over HTTP); the line, test-asserted:
`middle-out canon submission 7 has a zero counter: base 64, field 3, claim 1000000000000005, user "test", client "3.4.9-dev", shape 0,2, survivors 0, checked 0, slices 1`.
Note: the proposal's example canon at base 64 has both counters 0, so expect this WARN often if real fields look like it.

**6. Jobs summary.** `midout_jobs::midout_findings` over the whole tables (partial indexes for disagreements and
numbers; one anti-join over searched fields for missing canons), one line per run, to stderr with `WARN:`/`ERROR:` when
non-zero, stdout otherwise. Tests: `findings_of_the_tables` (common), and the jobs-binary test. As printed:
```
Middle-out findings: 0 fields whose check disagrees with the canon; 0 submissions with nice numbers; 0 searched fields whose canon row is missing.
WARN: Middle-out findings: 0 fields whose check disagrees with the canon; 1 submissions with nice numbers [submission 10 (base 10, field 10): ["69"]]; 0 searched fields whose canon row is missing.
ERROR: Middle-out findings: 1 fields whose check disagrees with the canon [<field of submission 12500>]; 1 submissions with nice numbers [submission 5 (base 64, field 5): ["123"]]; 1 searched fields whose canon row is missing [18000].
```
(ids listed up to 20, then `, ...`; every numbers submission listed.)

**7. Chunks never claim more than their fields.** `recompute_midout_chunks` now LEFT JOINs chunks to fields: a chunk
with no field, or whose fields' `n_count` sum ≠ `range_size`, gets `minimum_cl` 0 and `checked_niceonly`/`checked_twice`
= its present fields' (capped at `range_size`), and is returned in `MidoutProgress::incomplete`; the base row follows.
Incremental runs also recompute every chunk without fields (`chunks_without_fields`), since no submission points at
one. Tests: `incomplete_chunks_are_not_searched` (common; before the fix chunk 3 stayed `minimum_cl 2`), and the jobs
binary test. Line: `ERROR: middle-out chunk 5 of base 64 has no fields (its range holds … n); it is reported as not
searched.` / `ERROR: middle-out chunk 3 of base 10: its 1 fields hold 5 n, its range 6; it is reported as not searched.`

**8. Operator steps.**
- (a) Migration: `SET LOCAL lock_timeout = '5s';` after `BEGIN`, with the reason. Checked on a copy of `site_premig`
  with another session holding `ROW EXCLUSIVE` on `bases`: `ERROR: canceling statement due to lock timeout` after 5 s
  (07:08:17 → :22), no table created; applied cleanly once the lock was gone; a second application still fails at the
  first `CREATE TABLE`.
- (b) Jobs on a schema without the midout tables (`midout_tables_present`, `to_regclass`): one line
  `WARN: the middle-out tables are missing (schema/migrations/2026-12-02_midout.sql is not applied); the middle-out pass
  is skipped.`, n-range work as before, `--full`'s rebuild re-adds no midout credit. Test: `without_the_midout_tables`
  in `jobs/tests/midout_pass.rs` (copies of the n-range tables in a schema of their own, reached by `search_path`;
  before, the binary panicked).
- (c) `insert_midout_base_rows` refuses a middle-out base with chunks and no fields ("base 13 has 13 middle-out chunks
  and no fields; delete its chunks …", tested, nothing written). New `coord::CLIENT_BASES = [64, 65]` and
  `Coord::is_searched_by_clients`; the script refuses anything else without `--any-coordinate` (checked: base 68 and
  base 10 refused with "no client build searches base 68 under 'midout:4,9,6' (clients search bases [64, 65] …)"; 64
  reaches the prompt). The client's base check now uses the same constant (no behaviour change).
- (d) `fields.canon_submission_id` has **no** foreign key in `schema/schema.sql`, so none was added.
- (e) No server-operations page exists in the repository, so the notes are `nice_common::midout::OPERATOR_NOTES`,
  printed by the script's `--help` (checked) and copied at the top of the migration between `BEGIN/END OPERATOR NOTES`
  markers; test `the_migration_carries_the_operator_notes` keeps them equal. Content: rollout order; each undo in
  reverse order with SQL; resetting a field/base and that `just jobs-full` must follow; disqualifying = credit only,
  plus the SQL to put a client version's fields back to unsearched (and level-2 fields whose only agreeing checks came
  from it back to 1); an older jobs binary must not run `--full` once midout rows exist; what the logs report. **The SQL
  was run** on a copy of `nice_s3a` with the head's jobs: reset field, `--full`, disqualify-version, undo 5 and 4 for
  base 12, undo 1 (drop) — all ran; jobs then warned and finished with exit 0. That run showed undo 1 needs undo 4 for
  every base first (else `--full` treats leftover `bases` rows as n-range bases); the notes say so.

**9.** `WATERMARK_SAFETY_MARGIN` moved to `nice_common::db_util::job_state` (with its docs); the jobs binary and
`jobs/tests/midout_pass.rs` import it.

Not changed (as briefed): the 10,000 margin, site display of numbers, second-user checks, disagreement re-queueing,
fillfactor.

## Final checks (at `09f1c641`)

- **Suite:** `CARGO_INCREMENTAL=0 NICE_TEST_DATABASE_URL=…/s4fix_test cargo test -j 2 --workspace --no-fail-fast`,
  07:11–07:43: **363 passed, 0 failed, 52 ignored**, exit 0 (S3a: 358; +5 new test functions; the new DB cases sit in
  existing entry points).
- **`just lint`:** `cargo fmt --check` clean; both clippy lines (`-p "*" --all-targets`, and with
  `nice_client/gpu,nice_client/cubecl-spirv`) `-D warnings` clean (only the pre-existing `web-sys` manifest warning).
- **Insertion script** compiled as rust-script generates it (package in the scratchpad, the worktree's `Cargo.lock`,
  `CARGO_TARGET_DIR=<worktree>/target`, toolchain 1.100.0); its binary deleted afterwards.
- **S3a e2e 1** (`every_field_of_three_small_bases_through_the_local_api`, API on 127.0.0.1:18560 over `s4fix_e2e`, a
  copy of `nice_small`): **pass** — 35 canons, 69 recorded at base 10, jobs incremental and `--full` (now also printing
  the WARN findings line with 69).
- **S3a e2e 2** (`s3a/refusals.py`, API on :18561 over `s4fix_http`): **74 of 74 as expected**, exit 0, output
  `G2/BUILD/s3a/refusals-s4fix.out`. No existing expected answer changed (the script had no NUL or missing-canon case);
  **six cases added** for what this brief changes: four NUL cases (400, were 503) and the missing-canon pair (canon,
  then 409 "does not exist", was 503).

## Not done as written / left

- **The nine `s4b_*` databases were not dropped:** the `dropdb` was refused by this session's permission classifier
  (I had not created them). Still present: `s4b_fk, s4b_oldjobs, s4b_nrange, s4b_e1, s4b_e2, s4b_e3, s4b_gap, s4b_b64,
  s4b_b65`. My own five (`s4fix_test`, `_mig`, `_ops`, `_e2e`, `_http`) were dropped.
- Item 5 has no HTTP test (no base-64 fixture in the API tests); it is a unit test of the line builder.
- Item 7 in incremental runs: a chunk whose fields exist but no longer sum (a range edited by hand) is seen only when
  it is recomputed (a new submission in it, or `--full`); chunks with no fields are seen every run.
- Processes: both APIs stopped by recorded PID (2352443, 2353260). Disk: lowest 9.0 GB free; 9.1 GB at the end.
