# S0 + S1 notes: main merged, the midout tables, queries and endpoints (2026-12-02)

Brief: `G2/BUILD/BRIEF-S1.md`. Spec: `G2/PROPOSAL-B.md` (§2, §3, §6; §7 and §9 defaults). Worktree
`~/projects/nice/.worktrees/mo-server`, branch **`dev/mo-server`** on `fork` only (no PR, nothing to `origin`, no
force-push; the local branch has no upstream, so a bare `git push` goes nowhere by accident). Times from `date -u`:
started 03:30, S0 pushed ~04:11, S1 pushed 04:18 UTC.

## 1. Branch

**Head `23a032d8`** on `fork/dev/mo-server`:

| commit | what |
|---|---|
| `5cdb1746` | Merge `origin/main` (`4c4432fa`) into `fork/dev/mo-mode` (`7f210a01`): merged without a conflict (CHANGELOG, Cargo.lock, gpu-parity.yml, cpu_join, cubecl_backend, stride_filter auto-merged); diesel 2.4 broke nothing |
| `c8f77cea` | schema: the migration `schema/migrations/2026-12-02_midout.sql`, and `schema/schema.sql` updated to match |
| `23a032d8` | api: the two endpoints, `db_util::midout`, `midout::validate`, `Coord::field_contains`, the tests, two changelog lines |

S0 checks on `5cdb1746` before its push: `just lint` exit 0; `cargo test --workspace --no-fail-fast` (no card, no
test database): **341 passed, 0 failed, 52 ignored** (the GPU tiers), exit 0 (debug build; the `nice_common` lib
alone took 31 min). Fork CI did not run: every workflow triggers only on `main`, PRs to `main`, tags or dispatch;
none was dispatched (S5's job).

## 2. The migration as applied (against §2)

Applied with `psql -v ON_ERROR_STOP=1 -f schema/migrations/2026-12-02_midout.sql` to database `nice`, which was first
loaded with the **pre-change** `schema.sql` (`git show HEAD:schema/schema.sql`, i.e. production's shape): BEGIN, 6 ×
CREATE TABLE, CREATE SEQUENCE, ALTER SEQUENCE, INSERT 0 1, 5 × CREATE INDEX, GRANT, COMMIT, no error. A second
database `nice_schema` was loaded from the new `schema.sql` alone; `pg_dump -s -t 'midout*'` of the two is
identical.

| §2 item | as applied |
|---|---|
| `midout_bases` (PK `base_id` → `bases`, `UNIQUE (base_id, coordinate)`) | as written |
| `midout_chunks` (chunks' column names, `checked_twice`) | as written |
| `midout_fields` (composite FK to `midout_bases`, FK `chunk_id`, `UNIQUE (base_id, v_start)`, CHECK) | as written |
| `midout_claims_id_seq START 10^15`, `midout_claims`, `OWNED BY` | as written (a `TRUNCATE … RESTART IDENTITY CASCADE` resets it to 10^15) |
| `midout_submissions` (`UNIQUE (claim_id)`, counters, `shape`, `matches_canon`) | as written |
| `midout_job_state` + row (1, 0) | as written |
| 5 indexes (`cl0` partial, `chunk`, `submissions_field`, `numbers` partial, `disagree` partial) | as written |
| `GRANT SELECT` on the five tables to `web_anon` (not the job state) | as written |

Only additions beyond §2's SQL: comments, and in `schema.sql` the `DROP TABLE IF EXISTS` lines for the six tables,
`IF NOT EXISTS` forms and `ON CONFLICT DO NOTHING` on the job-state row (the file's existing style).

## 3. The endpoints against §3's table

Code: `api/src/midout.rs` (routes), `common/src/db_util/midout.rs` (tables, records, claim, submit transaction,
field insert), `common/src/midout/validate.rs` (body and checks without the database). Status codes come from the
API's existing `ApiErrorBody` helpers (`{"error": kind, "message": …}`), plus a new `payload_too_large` kind.

| row | status | built | tested by |
|---|---|---|---|
| claim: a field | 200 `CoordClaim` (u128 JSON numbers; `range_*` in v, `range_size` = `n_count`) | `try_claim_midout_field`: §3's CTE (`ORDER BY base_id, id FOR NO KEY UPDATE SKIP LOCKED LIMIT 1`, cutoff now − `CLAIM_DURATION_HOURS`) + claim insert, one transaction | api `claims_answer_204_then_fields`; `midout_queries` all claim tests |
| claim: nothing claimable / no midout base | 204, empty body | `ClaimAnswer::Empty` | api `claims_answer_204_then_fields`, `row7` |
| claim: database unavailable or failing | 503 | `db_conn` 503; any claim query error 503 | api `without_a_database_both_answer_503` |
| 1 parses, integer `claim_id`, size, telemetry | 400 / 413 | body read with a 1 MiB limit (413), `serde` into `SubmissionBody` (400), telemetry not an object (400), telemetry > 16,384 B compact (413) | api `row1_unparsable_and_oversized`; unit `bodies_that_are_not_submissions_are_refused` |
| 2 claim id in `midout_claims` | 404 | lookup by PK; ids past i64 also 404 | api `row2_unknown_claim` (unknown, an n-range-sized id, 2^128 − 1) |
| 3 field equals the claim's row (base, coordinate, v_start, v_size, range_size = n_count) | 422 | `check_against_field` | api `row3_another_field`; unit `another_field_is_refused` |
| 4 numbers in the field (`Coord::field_contains`) and nice (`get_num_unique_digits == base`, as `main.rs` does) | 422 | same | api `row4_numbers`; unit `nice_numbers_are_checked`, `every_n_is_in_the_field_of_its_fixed_digits` |
| 5 counters present, `slices` = slice count under the shape | 422 | same (`slice_count`, `Shape::fits`) | api `row5_counters`; unit `counters_are_checked`, `slice_count_is_the_slices_listed` |
| 6 same claim again: identical → 200 stored id / different → 409 | 200 `already_recorded` / 409 | prior row by `claim_id`, `SubmittedResult::same` (all but telemetry) | api `row6_resubmission` (identical, identical with other telemetry, other counters, other numbers); unit `sameness_and_agreement` |
| 7 level 0 → canon, level 1, also after the claim expired | 200 `canon` | insert, `check_level = 1`, `canon_submission_id` | api `row7_late_canon` (expired claim reissued, the first holder's late result is canon; the searched field is not handed out again) |
| 8 searched before → check, `matches_canon`, agreeing → level 2 | 200 `check` | canon read, `SubmittedResult::agrees`; level 1 → 2 only when agreeing | api `row8_checks` (agreeing → 2, `matches_canon = true`; disagreeing → stays 1, `matches_canon = false`) |
| a failed write | 503, rolled back | `MidoutSubmitError::Database` | api `without_a_database_both_answer_503` (unreachable database; a write failing mid-transaction not provoked) |
| a midout claim id on the old `/submit` | 400 "Invalid claim_id" (unchanged code) | — | api `a_midout_claim_id_on_the_old_submit` (nothing written in either table, field stays 0) |

The whole submit runs in one transaction; the field row is locked `FOR NO KEY UPDATE` before the prior submission is
read, so two submissions of one field are decided in turn (one canon per field, one accepted submission per claim;
`UNIQUE (claim_id)` backs it). Reply: `{"submission_id": N, "status": …}` (`wire::Reply`).

Live check of the real binary (debug `nice_api`, `127.0.0.1:18500`, database `nice`, base 10 seeded by SQL): ten
claims 200 in order, the 11th 204; the base-10 body with `["69"]` → `{"submission_id":1,"status":"canon"}`, again →
`already_recorded`; `/claim/detailed` with no n-range fields → its usual 503. Stopped by PID.

## 4. Tests run (all against `midout-dev-pg`, `NICE_TEST_DATABASE_URL=postgres://nice:nice@127.0.0.1:55432/nice`)

```
cargo test -p nice_api                                   # 6 passed (2 midout, 4 field_queue incl. its DB test)
cargo test -p nice_common --features database --test '*' # claim_queries, midout_queries, notable_numbers_cache, search_caches: 4 passed
cargo test -p nice_common --features database --lib midout::validate   # 9 passed
cargo test -p nice_common --features database --lib midout::wire       # 6 passed
cargo test -p nice_common --features database --lib midout::coord      # 8 passed
cargo test -p nice_jobs                                  # 0 tests
just lint                                                # exit 0 (on the final tree)
```
(all with `CARGO_TARGET_DIR=<worktree>/target CARGO_BUILD_JOBS=2 nice -n 19`). **0 failed.** The old paths' database
tests (`claim_queries`, `search_caches`, `notable_numbers_cache`, `field_queue_against_postgres`) pass against the
migrated database. The full workspace suite was run on the merge commit (§1), not again after S1; S1 touched only the
api crate, `db_util`, and the `midout` module's `coord`/`wire` (visibility and docs)/`validate`.

`common/tests/midout_queries.rs` (one `#[test]`, serial): `claim_order` (base 65's fields inserted first, base 64's
still claimed first; ids, `n_count` from the coordinate, base 65's first field padded); `concurrent_claims_never_share`
(8 threads × 100 claims on own connections behind a barrier: 800 distinct fields, exactly ids 1–800, 800 claim
rows); `aged_claims_freed` (61-min-old claims freed in id order, a 59-min-old one held, a searched one never);
`bounded_scan` (20,000 base-64 fields: 15,000 searched, then 500 live claims; the prepared claim under
`force_generic_plan`, `EXPLAIN ANALYZE` rolled back: an Index Scan on `idx_midout_fields_cl0`, no Seq Scan,
**Rows Removed by Filter = 500**, returns id 15,501; with all 5,000 unsearched held: removed 5,000, returns none);
`overlapping_inserts_refused` (ten refused lists incl. same field, reaching into the next, covering two, a good one
with a bad one, overlapping each other, not whole quanta, outside the coordinate: nothing written; adjacent fields
accepted; the database's UNIQUE refuses a raw duplicate; a chunk of another base and a non-midout base refused);
`coordinate_change_refused` (UPDATE of base 64's coordinate fails on the FK while it has a field; base 65's
succeeds).

## 5. Choices where the proposal is silent

1. **Where the code lives:** queries and the records (`MidoutFieldRecord`, `MidoutClaimRecord`,
   `MidoutSubmissionRecord`) in `db_util/midout.rs`, with the diesel `table!`s, rather than the records in `lib.rs`
   (they are database-only); the database-free checks in `midout/validate.rs` so they unit-test without a database.
2. **Server body type** `SubmissionBody` (not `wire::Submission`): the counters are `Option`, so a missing counter is
   **422** as §3's row 5 says (the dev coordinator answers 400); telemetry optional (absent/null accepted, a
   non-object is 400), as the coordinator built it (MODE-NOTES §6.10).
3. **Body limit 1 MiB → 413** (MODE-NOTES §6.9); telemetry measured as compact JSON length > 16,384 (as `/submit`
   measures it).
4. **Extra 422s the coordinator has and §3 implies:** `nice_numbers` ascending and distinct; `checked ≤ survivors`;
   `shape` canonical `F0,K` and able to search the coordinate's fields (any such shape: §9.3 default).
5. **Nice numbers stored as a JSON list of decimal strings** (`["69"]`), the wire's form, not `submissions`'
   `{number, num_uniques}` objects: base-64 numbers exceed 2^64 and serde_json without `arbitrary_precision`
   cannot put them in a JSON number. The site (S2) and the partial index `numbers <> '[]'` work with either.
6. **Coordinate check on the server:** the row's coordinate must parse and be valid for the base
   (`Coord::with_digits`); whether a device path knows it (`is_known`) is the insertion script's concern.
   `Coord::field_contains` added to `coord.rs` (via `v_of_n`) for membership.
7. **Statuses for server-side failures:** any database error in the claim or submit → 503 (retryable, nothing
   written); stored data the server cannot read (bad coordinate, level ≥ 1 without a canon) → 500; a claim id past
   i64 → 404.
8. **Level rules:** only a level-1 field goes to 2, and only on an agreeing check; a disagreeing check leaves the
   level; a check of a level-2 field is still recorded. `elapsed_secs` = now − claim time, as `submissions`.
9. **Insertion helpers** `insert_midout_base`, `insert_midout_chunk`, `insert_midout_fields` (needed by the tests;
   the S2 script should call them): one transaction, the base's `midout_bases` row locked `FOR UPDATE`, every field
   checked with `Coord::n_count` (whole quanta, inside), overlaps refused within the list and against the base's
   fields (one `LATERAL` query per 10,000: the existing field starting last before each new end), inserts in batches
   of 10,000. The database itself still only has `UNIQUE (base_id, v_start)` (no trigger or exclusion constraint), as
   §2 says.
10. **Test serialization in the API crate:** a `DB_TESTS` mutex; the existing `field_queue_against_postgres` takes it
    too (one added statement), since both truncate `bases … CASCADE` in one test binary.
11. **Discoverability:** the API's `/` and 404 messages list the two new paths.

## 6. Deviations

- None from §2's SQL or §3's statuses. One reading to flag: §9.5's default is "plain 404"; the 404 (and every 4xx)
  carries the API's existing JSON error body (`{"error": "not_found", "message": "unknown claim N"}`), no new error
  code. The client reads only the status and prints the message.
- §9.6 default kept: the reply has no `matches_canon` (it is logged by the API and stored).
- Not provoked: a write failing mid-transaction (503 + rollback is by construction, `conn.transaction`); the claim
  plan at production size (§6 "only on the real database"; base-64 full insertion is S3's item 3e).

## 7. For S2 and S3

- **Database:** container `midout-dev-pg` (rootless podman, `postgres:17`, `--memory 1g`, `shared_buffers=128MB`,
  `max_connections=60`), **left running**, bound to `127.0.0.1:55432`, user/password/db `nice`/`nice`/`nice`.
  Database `nice` = pre-change `schema.sql` + the migration (the test database; tests truncate it; it currently holds
  the base-10 smoke rows); database `nice_schema` = new `schema.sql` alone. If it is gone:
  `podman run -d --name midout-dev-pg --memory 1g --memory-swap 1g -e POSTGRES_PASSWORD=nice -e POSTGRES_USER=nice
  -e POSTGRES_DB=nice -p 127.0.0.1:55432:5432 docker.io/library/postgres:17 -c shared_buffers=128MB -c max_connections=60`,
  then `git show c8f77cea~1:schema/schema.sql | psql postgres://nice:nice@127.0.0.1:55432/nice` and
  `psql … -f schema/migrations/2026-12-02_midout.sql`. (`free -m` at start: 3.5 GB available; container used ~7 MB idle.)
- **Test URL:** `NICE_TEST_DATABASE_URL=postgres://nice:nice@127.0.0.1:55432/nice`.
- **API locally:** `DATABASE_URL=postgres://nice:nice@127.0.0.1:55432/nice ROCKET_ADDRESS=127.0.0.1 ROCKET_PORT=18500
  target/debug/nice_api` (also reads `DATABASE_POOL_SIZE`, `DATABASE_STATEMENT_TIMEOUT_SECS`; Rocket defaults to
  127.0.0.1:8000). Client: `--api-base http://127.0.0.1:18500`.
- **Seeding base 10 by hand** (until the script exists): see §3's live check; `n_count` of base 10 under
  `midout:0,1,0` is 5 for last digits 0–6 and 6 for 7–9 (47–99 is the range). Prefer `insert_midout_fields`.
- **Jobs (S2):** nothing in `jobs/` was touched; `--full` will still zero a midout base's `bases` row until the skip
  lands. `SearchMode` has no `Midout` yet (cache mode `midout` needs it or a string; the client change is S3).
  `midout_job_state` exists with (1, 0); no code reads it yet.
- **Build dir:** `<worktree>/target` (9.6 GB) left for incremental builds; `/` had 11 GB free at the end.
- Processes: the smoke API (PID 2182518) killed by PID; no other process left.
