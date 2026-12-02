# S2 notes: the jobs' middle-out pass, the insertion script, the site, base 64 at full size (2026-12-02)

Brief: `G2/BUILD/BRIEF-S2.md`. Spec: `G2/PROPOSAL-B.md` (§4, §5 step 4, §6, §7 item 4 (i)). Worktree
`~/projects/nice/.worktrees/mo-server`, branch **`dev/mo-server`** on `fork` only (no PR, no force-push, nothing to
`origin`). Times from `date -u`: started 04:22, first push 04:34, last push 04:43, notes finished 05:18 UTC.

## 1. Branch

**Head `ad3dbac6`** on `fork/dev/mo-server` (on top of S1's `23a032d8`):

| commit | what |
|---|---|
| `7420e2d2` | jobs, scripts: the per-base skip of middle-out bases, the middle-out pass (`common/src/db_util/midout_jobs.rs`), the middle-out re-add inside `cache::rebuild_search_totals`, the insertion core (`db_util::midout::{plan_midout_base, insert_midout_base_rows, insert_midout_field_rows}`), `scripts/insert_midout_fields.rs`, tests `common/tests/midout_insert_and_jobs.rs` and `jobs/tests/midout_pass.rs`, two changelog lines |
| `5a6b2ef1` | web: the `midout_chunks` fetch, the completion chart, the nice-only charts' mode filter; one changelog line |
| `6e98c947` | api: the mid-transaction failure test |
| `ad3dbac6` | jobs: the `--full` progress line says "Every middle-out chunk" |

Every push was preceded by `just lint` (exit 0) on the pushed tree.

## 2. Item 1: the jobs

`jobs/src/main.rs`:
- **Skip.** `midout_base_ids` (`SELECT base_id FROM midout_bases`) is read at the start; the per-base loop `continue`s on
  those bases in both modes, before anything else, and prints `Skipped middle-out bases: [64]`. So `--full` no longer
  rewrites base 64's `bases` row from its (absent) `chunks` as 0 / `minimum_cl` 255.
- **Middle-out pass** (`db_util::midout_jobs`), after the per-base loop:
  1. dirty chunks: `SELECT DISTINCT f.chunk_id FROM midout_submissions s JOIN midout_fields f …
     WHERE s.id > cursor AND s.id <= max` (every middle-out chunk under `--full`);
  2. `recompute_midout_chunks`: one `UPDATE midout_chunks … FROM (SELECT chunk_id, SUM(n_count) FILTER (level >= 1),
     SUM(n_count) FILTER (level >= 2), MIN(check_level) … WHERE chunk_id = ANY($1) GROUP BY chunk_id)`, then
     `UPDATE bases SET checked_niceonly, minimum_cl` from all chunks of the bases touched; only changed rows written;
     one transaction;
  3. credit: `update_midout_totals(up_to = max − 10,000, MAX_CACHE_WINDOW)`: windows, each one transaction that
     locks `midout_job_state` (`FOR UPDATE`), adds `INSERT INTO cache_search_daily_totals … SELECT DATE(submit_time),
     'midout', username, SUM(f.n_count) … WHERE s.id > $1 AND s.id <= $2 AND NOT s.disqualified … ON CONFLICT DO UPDATE
     add`, and moves the cursor (hash and merge joins off, as `cache.rs`).
- **`--full`:** `rebuild_search_totals` (which deletes every daily total) now calls `readd_midout_totals` in its own
  transaction: the middle-out submissions up to the middle-out cursor are added back; the cursor is not moved. Then the
  windows above run as in an incremental run. Lock order: `job_state` then `midout_job_state` (the window transaction
  takes only the latter), so no cycle.
- `refresh_search_caches` is unchanged: the leaderboard and rate tables carry mode `midout` rows.
- **Inert:** with no middle-out rows the pass reads an empty `midout_bases`, `MAX(id)` 0, recomputes 0 chunks, adds no
  window (tested, §6 below).

## 3. Item 2: `scripts/insert_midout_fields.rs`

A rust-script (same header as `insert_new_fields.rs`) over a library core, so the tests run the same code:
- `plan_midout_base(coord)`: the coordinate's enumeration, one field of one quantum for every `t < b^(k1−q0)`,
  grouped into at most 100 chunks of consecutive quanta (`t0 = i·nq/C`); every field checked with
  `Coord::field_digits` (`== t..t+1`) and `Coord::n_count` (> 0), each chunk's count equal to its fields', the total
  equal to the base's range.
- `insert_midout_base_rows(base, coordinate)`, one transaction: refuses a changed coordinate (a `midout_bases` row with
  another coordinate), an existing `bases` row that is not middle-out; writes `bases` (the n range), `midout_bases`,
  the chunks, then the fields through `insert_midout_field_rows` (S1's helper generalised to a chunk per field: the
  `midout_bases` lock, `n_count` from the coordinate, field inside its chunk, overlap refused within the list and
  against the base's fields by the `LATERAL` query, inserts in batches of 10,000). A second run gets as far as the
  fields and is refused as overlapping; nothing is written.
- The script: `--base B [--coordinate midout:K0,K1,Q0] [--any-coordinate]`; default coordinate `coord_digits(B)`; a
  coordinate no device path searches (`!is_known`, e.g. the small bases) needs `--any-coordinate`; prints the plan and
  asks `[y/N]` as `insert_new_fields` does; exit 1 with "Refused, nothing written: …" on a refusal.

## 4. Item 3: the site (`web/index.html`)

- One more fetch beside `chunks`: `/midout_chunks?select=id,base_id,range_start,range_end,range_size,minimum_cl&order=id.asc`.
- `buildCompletionChart` takes both lists, marks middle-out chunks, sorts by base (stable), and colours a middle-out
  chunk at level 2 "Searched (Double-Checked)", 1 "Searched (Nice Only)", 0 "Unsearched" (its scale has no detailed
  level); with any middle-out chunk the chart gets a caption "Base 64 is searched middle-out, by slices of the middle
  digits, not in n order." If the middle-out fetch fails, the chart shows the n-range chunks alone.
- §7 item 4 (i): `buildRateChart` / `buildLeaderboardChart` take a list of modes; the nice-only charts use
  `["niceonly", "midout"]` (a user's two modes add up per user and day), the detailed ones `["detailed"]`.
- **No build, lint or test exists for the site** (a static page; `just` has no web recipe; CI only copies the wasm
  client into `web/search`). Checked here: `npx prettier@3.3.3 --tab-width 4 --check` passes on the original and on the
  new file (the file is Prettier-formatted). The page's module was run under Node 24 with a recording `Plot` stub and
  local data only (harness in the session scratchpad, `site/harness.mjs`; no network): fills
  `[[35,0,"Searched (Double-Checked)"],[35,1,"Searched (Detailed)"],[36,0,"Searched (Nice Only)"],[64,0,"Searched (Double-Checked)"],[64,1,"Searched (Nice Only)"],[64,2,"Unsearched"]]`,
  caption as above; nice-only rate and leaderboard rows `a` = niceonly 7 + midout 2^57 summed, `b` = midout 3;
  detailed rows unchanged; with the middle-out fetch rejected (404) the chart is the plot alone with the 3 n-range
  chunks. Not rendered in a real browser (none on this host), and the vendor Plot bundle was not loaded.

## 5. Items 4 and 5: tests (all against `midout-dev-pg`, database `nice`)

`NICE_TEST_DATABASE_URL=postgres://nice:nice@127.0.0.1:55432/nice`, `CARGO_TARGET_DIR=<worktree>/target
CARGO_BUILD_JOBS=2 nice -n 19`:

```
cargo test -p nice_jobs                                                     # midout_pass: 1 passed (3.5 s)
cargo test -p nice_common --features database --test midout_insert_and_jobs # 1 passed
cargo test -p nice_api                                                      # 6 passed (incl. the failure test)
cargo test -p nice_common --features database --test midout_queries         # 1 passed (S1's, after the helper change)
just lint                                                                   # exit 0
```

- `jobs/tests/midout_pass.rs` runs the **jobs binary itself** (`CARGO_BIN_EXE_nice_jobs`, `DATABASE_URL` = the test
  database). Fixture: an n-range base 10 (chunk, field, a nice-only submission); then base 64 with 20,000 one-quantum
  fields in five chunks, 12,000 canons + 1,000 agreeing checks (four users, three days, every 97th disqualified), more
  than the 10,000-id margin. Checks: (a) no middle-out rows: "0 chunks recomputed", no skip line, cursor 0, no `midout`
  totals, incremental and `--full` alike; (b) incremental: `Skipped middle-out bases: [64]`, "added middle-out
  submissions 1 through 3000", cursor = max − 10,000, `midout` totals = a direct `SUM(n_count)` reference over
  qualified ids ≤ cursor, every chunk = a direct `GROUP BY` over the fields (the margin's submissions included), base
  64's row = `SUM(n_count)` at level ≥ 1 / `MIN(level)`, base 10's row the n-range pass's (`10 53 53 0 1`);
  (c) **`--full` gives the identical snapshot** (totals, chunks, every `bases` row, cursor): credit and base 64's row
  kept; (d) 3,000 more (canons and checks): incremental adds 3001–6000, all references hold; a second incremental adds
  nothing and changes nothing; `--full` again identical: **each submission counted once across runs and windows**;
  (e) a level changed by hand in a chunk without submissions: incremental does not see it, `--full` does.
  Mutation check: with the skip disabled, or the re-add removed, the test fails.
- `common/tests/midout_insert_and_jobs.rs`: **insertion on small bases** 10 (`midout:0,1,0`), 13 (`midout:1,2,1`),
  25 (`midout:2,4,3`): rows written = the coordinate's own enumeration computed independently by visiting every n of
  the range (v_start, v_size, n_count per field, in order); chunks tile `[start, v_end)` and hold their fields' counts;
  `bases` row = the n range; **a second run is refused ("overlaps") and writes nothing**; a changed coordinate, an
  n-range base and an invalid coordinate refused, nothing written. **Windows:** `update_midout_totals(7, 3)` =
  `[(0,3),(3,6),(6,7)]`, repeated calls add nothing, `(40, 11)` three windows, totals = reference each time;
  `rebuild_search_totals` deletes an n-range row and keeps the middle-out credit to cursor 40. **Progress:** partial
  recompute touches only the chunks given (base row 15 / level 0), the full one equals the fields (53 / level 1), a
  repeat updates nothing.
- **Item 5, a write failing mid-transaction** (`api/src/midout.rs`, `a_write_failing_mid_transaction`): a
  `BEFORE UPDATE OF check_level` trigger raising an exception makes the field update fail after the submission row is
  inserted: **503**, `midout_submissions` has **0 rows**, the field stays `(0, NULL)`, the claim remains; trigger
  dropped, the same body → 200 `canon`, field `(1, id)`, 1 row. (The fixture's reset drops the trigger first, so a
  failed run cannot leave it behind.)
- **Whole workspace at the final head `ad3dbac6`:** `CARGO_INCREMENTAL=0 NICE_TEST_DATABASE_URL=… cargo test --workspace --no-fail-fast` (no card; the test database set, so the database tests ran): **355 passed, 0 failed, 52 ignored** (the GPU tiers), exit 0, 04:43–05:15 UTC (S1 on the merge commit: 341 passed).

## 6. Item 6: base 64 at full size, and the small bases

Databases (all in `midout-dev-pg`): **`nice_full`** = pre-change `schema.sql` + the migration, with base 64 only;
**`nice_small`** = the same, with bases 10, 12, 13; `nice` stays the tests' database (tests truncate it).

The script was compiled as rust-script generates it (`rust-script -p --pkg-path …`, the worktree's `Cargo.lock`
copied in, `cargo build --release`, target `<worktree>/target/rust-script`, 2 min 27 s) and run as
`echo y | DATABASE_URL=…/nice_full insert_midout_fields --base 64`:

```
Base 64, coordinate midout:4,8,5:
  n range:  [37778931862957161709568, 75557863725914323419136), 37778931862957161709568 n
  quantum:  144115188075855872 of v
  fields:   262144 (one quantum each; every one checked)
  chunks:   100
Add to database? [y/N] Inserted base 64: 100 chunks, 262144 fields, in 8.7s.
(second run) Refused, nothing written: middle-out field at v_start 37778931862957161709568 overlaps the field [37778931862957161709568, +144115188075855872) of base 64
```

262,144 fields, 100 chunks (2,621 or 2,622 fields each), `SUM(n_count)` = the range (2^75), 0 padded.

**Sizes, fresh (after `ANALYZE`), against §4's 32 MB heap + 25 MB indexes = 57 MB ("about 55 MB"):**

| relation | rows | size |
|---|---|---|
| `midout_fields` (heap) | 262,144 | 29 MB (30,679,040 B; 117 B/row) |
| `midout_fields_base_id_v_start_key` | 262,144 | 10 MB |
| `idx_midout_fields_cl0` | 262,144 | 8,096 kB |
| `midout_fields_pkey` | 262,144 | 5,776 kB |
| `idx_midout_fields_chunk` | 262,144 | 2,416 kB |
| **`midout_fields` total** | | **55 MB** (58,056,704 B: 29 MB heap, 26 MB indexes) |
| `midout_chunks` | 100 | 24 kB (+16 kB pkey) |
| `midout_bases`, `midout_job_state` | 1 each | 8 kB each |

**With half the base searched once** (131,072 claims and canon submissions inserted by SQL, ~60 B of telemetry each,
fields 1–131,072 at level 1) and 8,000 more claims: `midout_fields` 85 MB total (heap 47 MB, unique key 18 MB, cl0
8,648 kB, pkey 8,672 kB, chunk 3,424 kB): updates are not HOT (`check_level` is in the partial index's predicate), so
two updates per field grow the table by half again until `VACUUM FULL` (back to 55 MB after the reset).
`midout_submissions` 27 MB heap for 131,072 rows (216 B/row, avg row 202 B) + 3 × 2,888 kB indexes = 35 MB total;
this telemetry is small, so §4's 1.7 kB/row (0.45 GB/base), which is the development client's telemetry, is neither
confirmed nor refuted here. `midout_claims` 8,776 kB for 139,072 rows (65 B/row; §4: ~60) + 3,056 kB pkey.

**The claim, `EXPLAIN (ANALYZE, BUFFERS)`** (the API's statement, prepared, inside `BEGIN … ROLLBACK`; the custom plan
and, with `plan_cache_mode = force_generic_plan`, the generic one; `shared_buffers` 128 MB, all cached):

(A) at the start (262,144 fields at level 0, no claims): **0.668 ms / 0.277 ms**, Index Scan on
`idx_midout_fields_cl0`, 4 buffers in the scan.
```
--- custom plan
 Update on midout_fields f  (cost=0.92..8.96 rows=1 width=46) (actual time=0.461..0.465 rows=1 loops=1)
   Buffers: shared hit=56
   CTE c
     ->  Limit  (cost=0.42..0.50 rows=1 width=18) (actual time=0.059..0.060 rows=1 loops=1)
           Buffers: shared hit=5
           ->  LockRows  (cost=0.42..20574.74 rows=262144 width=18) (actual time=0.057..0.058 rows=1 loops=1)
                 Buffers: shared hit=5
                 ->  Index Scan using idx_midout_fields_cl0 on midout_fields  (cost=0.42..17953.30 rows=262144 width=18) (actual time=0.043..0.043 rows=1 loops=1)
                       Filter: (((last_claim_time IS NULL) OR (last_claim_time <= '2026-12-02 03:38:31.606395+00'::timestamp with time zone)) AND (check_level = 0))
                       Buffers: shared hit=4
   ->  Nested Loop  (cost=0.42..8.46 rows=1 width=46) (actual time=0.106..0.108 rows=1 loops=1)
         Buffers: shared hit=9
         ->  CTE Scan on c  (cost=0.00..0.02 rows=1 width=40) (actual time=0.092..0.093 rows=1 loops=1)
               Buffers: shared hit=5
         ->  Index Scan using midout_fields_pkey on midout_fields f  (cost=0.42..8.44 rows=1 width=14) (actual time=0.011..0.011 rows=1 loops=1)
               Index Cond: (id = c.id)
               Buffers: shared hit=4
 Planning:
   Buffers: shared hit=185
 Planning Time: 1.330 ms
 Execution Time: 0.668 ms
--- generic plan
 Update on midout_fields f  (cost=0.92..8.96 rows=1 width=46) (actual time=0.179..0.184 rows=1 loops=1)
   Buffers: shared hit=28
   CTE c
     ->  Limit  (cost=0.42..0.50 rows=1 width=18) (actual time=0.037..0.038 rows=1 loops=1)
           Buffers: shared hit=5
           ->  LockRows  (cost=0.42..20574.74 rows=262144 width=18) (actual time=0.036..0.037 rows=1 loops=1)
                 Buffers: shared hit=5
                 ->  Index Scan using idx_midout_fields_cl0 on midout_fields  (cost=0.42..17953.30 rows=262144 width=18) (actual time=0.027..0.028 rows=1 loops=1)
                       Filter: (((last_claim_time IS NULL) OR (last_claim_time <= $1)) AND (check_level = 0))
                       Buffers: shared hit=4
   ->  Nested Loop  (cost=0.42..8.46 rows=1 width=46) (actual time=0.070..0.072 rows=1 loops=1)
         Buffers: shared hit=9
         ->  CTE Scan on c  (cost=0.00..0.02 rows=1 width=40) (actual time=0.044..0.045 rows=1 loops=1)
               Buffers: shared hit=5
         ->  Index Scan using midout_fields_pkey on midout_fields f  (cost=0.42..8.44 rows=1 width=14) (actual time=0.023..0.023 rows=1 loops=1)
               Index Cond: (id = c.id)
               Buffers: shared hit=4
 Planning:
   Buffers: shared hit=8
 Planning Time: 0.423 ms
 Execution Time: 0.277 ms
```

(B) 10,000 live claims at the front (fields 1–10,000 claimed now; `VACUUM ANALYZE` before): **7.569 ms / 6.590 ms**,
Rows Removed by Filter 10,000, 2,612 buffers.
```
--- custom plan
 Update on midout_fields f  (cost=0.92..8.96 rows=1 width=46) (actual time=7.357..7.362 rows=1 loops=1)
   Buffers: shared hit=2651
   CTE c
     ->  Limit  (cost=0.42..0.50 rows=1 width=18) (actual time=6.911..6.913 rows=1 loops=1)
           Buffers: shared hit=2614
           ->  LockRows  (cost=0.42..20679.77 rows=252628 width=18) (actual time=6.909..6.910 rows=1 loops=1)
                 Buffers: shared hit=2614
                 ->  Index Scan using idx_midout_fields_cl0 on midout_fields  (cost=0.42..18153.49 rows=252628 width=18) (actual time=6.874..6.874 rows=1 loops=1)
                       Filter: (((last_claim_time IS NULL) OR (last_claim_time <= '2026-12-02 03:39:01.253037+00'::timestamp with time zone)) AND (check_level = 0))
                       Rows Removed by Filter: 10000
                       Buffers: shared hit=2612
   ->  Nested Loop  (cost=0.42..8.46 rows=1 width=46) (actual time=6.979..6.981 rows=1 loops=1)
         Buffers: shared hit=2618
         ->  CTE Scan on c  (cost=0.00..0.02 rows=1 width=40) (actual time=6.953..6.955 rows=1 loops=1)
               Buffers: shared hit=2614
         ->  Index Scan using midout_fields_pkey on midout_fields f  (cost=0.42..8.44 rows=1 width=14) (actual time=0.019..0.020 rows=1 loops=1)
               Index Cond: (id = c.id)
               Buffers: shared hit=4
 Planning:
   Buffers: shared hit=193
 Planning Time: 1.688 ms
 Execution Time: 7.569 ms
--- generic plan
 Update on midout_fields f  (cost=0.92..8.96 rows=1 width=46) (actual time=6.497..6.503 rows=1 loops=1)
   Buffers: shared hit=2620
   CTE c
     ->  Limit  (cost=0.42..0.50 rows=1 width=18) (actual time=6.346..6.347 rows=1 loops=1)
           Buffers: shared hit=2613
           ->  LockRows  (cost=0.42..20711.49 rows=255800 width=18) (actual time=6.344..6.345 rows=1 loops=1)
                 Buffers: shared hit=2613
                 ->  Index Scan using idx_midout_fields_cl0 on midout_fields  (cost=0.42..18153.49 rows=255800 width=18) (actual time=6.308..6.309 rows=1 loops=1)
                       Filter: (((last_claim_time IS NULL) OR (last_claim_time <= $1)) AND (check_level = 0))
                       Rows Removed by Filter: 10000
                       Buffers: shared hit=2612
   ->  Nested Loop  (cost=0.42..8.46 rows=1 width=46) (actual time=6.410..6.412 rows=1 loops=1)
         Buffers: shared hit=2617
         ->  CTE Scan on c  (cost=0.00..0.02 rows=1 width=40) (actual time=6.358..6.359 rows=1 loops=1)
               Buffers: shared hit=2613
         ->  Index Scan using midout_fields_pkey on midout_fields f  (cost=0.42..8.44 rows=1 width=14) (actual time=0.046..0.046 rows=1 loops=1)
               Index Cond: (id = c.id)
               Buffers: shared hit=4
 Planning:
   Buffers: shared hit=8
 Planning Time: 0.383 ms
 Execution Time: 6.590 ms
```

(C) half the base at level 1, (C1) immediately after the 131,072 updates, before any vacuum (152,069 dead tuples):
the first execution **40.171 ms** (36,850 buffers, 502 dirtied: it visits every dead index entry of the 131,072
updated rows and marks them dead), the next **1.018 ms** (575 buffers), a third 612 buffers.
```
--- custom plan
 Update on midout_fields f  (cost=0.92..8.96 rows=1 width=46) (actual time=39.927..39.931 rows=1 loops=1)
   Buffers: shared hit=36379 read=508 dirtied=502
   CTE c
     ->  Limit  (cost=0.42..0.50 rows=1 width=18) (actual time=39.457..39.458 rows=1 loops=1)
           Buffers: shared hit=36347 read=504 dirtied=502
           ->  LockRows  (cost=0.42..29859.85 rows=399134 width=18) (actual time=39.455..39.455 rows=1 loops=1)
                 Buffers: shared hit=36347 read=504 dirtied=502
                 ->  Index Scan using idx_midout_fields_cl0 on midout_fields  (cost=0.42..25868.51 rows=399134 width=18) (actual time=39.432..39.433 rows=1 loops=1)
                       Filter: (((last_claim_time IS NULL) OR (last_claim_time <= '2026-12-02 03:41:38.707471+00'::timestamp with time zone)) AND (check_level = 0))
                       Buffers: shared hit=36346 read=504 dirtied=502
   ->  Nested Loop  (cost=0.42..8.46 rows=1 width=46) (actual time=39.536..39.539 rows=1 loops=1)
         Buffers: shared hit=36351 read=504 dirtied=502
         ->  CTE Scan on c  (cost=0.00..0.02 rows=1 width=40) (actual time=39.512..39.513 rows=1 loops=1)
               Buffers: shared hit=36347 read=504 dirtied=502
         ->  Index Scan using midout_fields_pkey on midout_fields f  (cost=0.42..8.44 rows=1 width=14) (actual time=0.019..0.019 rows=1 loops=1)
               Index Cond: (id = c.id)
               Buffers: shared hit=4
 Planning:
   Buffers: shared hit=189 read=7
 Planning Time: 1.684 ms
 Execution Time: 40.171 ms
--- generic plan
 Update on midout_fields f  (cost=0.92..8.96 rows=1 width=46) (actual time=0.954..0.957 rows=1 loops=1)
   Buffers: shared hit=583
   CTE c
     ->  Limit  (cost=0.42..0.50 rows=1 width=18) (actual time=0.873..0.874 rows=1 loops=1)
           Buffers: shared hit=576
           ->  LockRows  (cost=0.42..29909.96 rows=404145 width=18) (actual time=0.872..0.873 rows=1 loops=1)
                 Buffers: shared hit=576
                 ->  Index Scan using idx_midout_fields_cl0 on midout_fields  (cost=0.42..25868.51 rows=404145 width=18) (actual time=0.865..0.865 rows=1 loops=1)
                       Filter: (((last_claim_time IS NULL) OR (last_claim_time <= $1)) AND (check_level = 0))
                       Buffers: shared hit=575
   ->  Nested Loop  (cost=0.42..8.46 rows=1 width=46) (actual time=0.904..0.906 rows=1 loops=1)
         Buffers: shared hit=580
         ->  CTE Scan on c  (cost=0.00..0.02 rows=1 width=40) (actual time=0.878..0.879 rows=1 loops=1)
               Buffers: shared hit=576
         ->  Index Scan using midout_fields_pkey on midout_fields f  (cost=0.42..8.44 rows=1 width=14) (actual time=0.024..0.024 rows=1 loops=1)
               Index Cond: (id = c.id)
               Buffers: shared hit=4
 Planning:
   Buffers: shared hit=10
 Planning Time: 0.377 ms
 Execution Time: 1.018 ms
```
(C2) the same after `VACUUM ANALYZE midout_fields`: **0.424 ms / 0.134 ms**, 4 buffers in the scan.
```
--- custom plan
 Update on midout_fields f  (cost=0.99..9.03 rows=1 width=46) (actual time=0.289..0.292 rows=1 loops=1)
   Buffers: shared hit=43
   CTE c
     ->  Limit  (cost=0.42..0.57 rows=1 width=18) (actual time=0.059..0.060 rows=1 loops=1)
           Buffers: shared hit=6
           ->  LockRows  (cost=0.42..20473.64 rows=130347 width=18) (actual time=0.058..0.058 rows=1 loops=1)
                 Buffers: shared hit=6
                 ->  Index Scan using idx_midout_fields_cl0 on midout_fields  (cost=0.42..19170.17 rows=130347 width=18) (actual time=0.041..0.041 rows=1 loops=1)
                       Filter: (((last_claim_time IS NULL) OR (last_claim_time <= '2026-12-02 03:41:44.795303+00'::timestamp with time zone)) AND (check_level = 0))
                       Buffers: shared hit=4
   ->  Nested Loop  (cost=0.42..8.46 rows=1 width=46) (actual time=0.098..0.100 rows=1 loops=1)
         Buffers: shared hit=10
         ->  CTE Scan on c  (cost=0.00..0.02 rows=1 width=40) (actual time=0.085..0.086 rows=1 loops=1)
               Buffers: shared hit=6
         ->  Index Scan using midout_fields_pkey on midout_fields f  (cost=0.42..8.44 rows=1 width=14) (actual time=0.010..0.010 rows=1 loops=1)
               Index Cond: (id = c.id)
               Buffers: shared hit=4
 Planning:
   Buffers: shared hit=185
 Planning Time: 1.021 ms
 Execution Time: 0.424 ms
--- generic plan
 Update on midout_fields f  (cost=0.99..9.03 rows=1 width=46) (actual time=0.079..0.082 rows=1 loops=1)
   Buffers: shared hit=12
   CTE c
     ->  Limit  (cost=0.42..0.57 rows=1 width=18) (actual time=0.019..0.020 rows=1 loops=1)
           Buffers: shared hit=5
           ->  LockRows  (cost=0.42..20473.64 rows=130347 width=18) (actual time=0.018..0.019 rows=1 loops=1)
                 Buffers: shared hit=5
                 ->  Index Scan using idx_midout_fields_cl0 on midout_fields  (cost=0.42..19170.17 rows=130347 width=18) (actual time=0.013..0.013 rows=1 loops=1)
                       Filter: (((last_claim_time IS NULL) OR (last_claim_time <= $1)) AND (check_level = 0))
                       Buffers: shared hit=4
   ->  Nested Loop  (cost=0.42..8.46 rows=1 width=46) (actual time=0.038..0.039 rows=1 loops=1)
         Buffers: shared hit=9
         ->  CTE Scan on c  (cost=0.00..0.02 rows=1 width=40) (actual time=0.023..0.023 rows=1 loops=1)
               Buffers: shared hit=5
         ->  Index Scan using midout_fields_pkey on midout_fields f  (cost=0.42..8.44 rows=1 width=14) (actual time=0.014..0.014 rows=1 loops=1)
               Index Cond: (id = c.id)
               Buffers: shared hit=4
 Planning:
   Buffers: shared hit=8
 Planning Time: 0.244 ms
 Execution Time: 0.134 ms
```

**8 threads × 1,000 claims** through `try_claim_midout_field` (release build of a 60-line program over the library, `/tmp/claude-1000/-home-claude/324735b8-5439-5545-8cc9-5971228cc742/scratchpad/claimbench/src/main.rs`,
each thread on its own connection, started together behind a barrier; latency per claim including its transaction):

| state | wall | rate | p50 / p90 / p99 / max (ms) | fields |
|---|---|---|---|---|
| (A) start, no claims (the live claims grow 0 → 8,000 during the run) | **5.767 s** | 1,387/s | 5.169 / 8.849 / 12.461 / 20.601 | 8,000 distinct, ids 1–8,000 |
| (B) 10,000 live claims at the front (→ 18,000) | **11.519 s** | 695/s | 10.978 / 16.081 / 22.191 / 41.766 | 8,000 distinct, ids 10,001–18,000 |
| (C2) half at level 1, vacuumed (→ 8,000 live) | **5.659 s** | 1,414/s | 5.111 / 8.774 / 12.574 / 19.206 | 8,000 distinct, ids 131,073–139,072 |

**Jobs on (C)** (release `nice_jobs`, `DATABASE_URL=…/nice_full`; times are the binary's own "Done in"):

```
### nice_jobs            (first incremental: middle-out cursor 0, 131,072 submissions)
Skipped middle-out bases: [64]
Middle-out submissions 1 through 131072: 50 chunks recomputed, 50 updated, 1 bases updated.
Search totals: added middle-out submissions 1 through 121072.
Done in 0.7s: 0 fields evaluated (0 updated), 0 chunks updated, 50 middle-out chunks updated.
### nice_jobs            (again, nothing new)
Middle-out submissions 121073 through 131072: 4 chunks recomputed, 0 updated, 0 bases updated.
Done in 0.1s: …, 0 middle-out chunks updated.
### nice_jobs --full
Skipped middle-out bases: [64]
Middle-out submissions 121073 through 131072: 100 chunks recomputed, 0 updated, 0 bases updated.   (line reworded since: "Every middle-out chunk")
Search totals rebuilt through submission 0.
Done in 0.3s: …, 0 middle-out chunks updated.
```
After them: base 64 `checked_niceonly` = 18,889,465,931,478,580,854,784 (exactly half the range), `minimum_cl` 0; 50
chunks at level 1, 50 at 0; cursor 121,072; `midout` totals of the five users sum to 17,448,314,050,720,022,134,784 =
the direct `SUM(n_count)` over submissions ≤ 121,072; unchanged by `--full`.

The container (1 GB limit) held all of this; no error, no restart; `podman stats` reported 7.65 MB / 1.074 GB after
the runs. The limit was not raised.

**The small bases** (`nice_small`, by the same script with `--any-coordinate`; without it the script refuses them):

| base | coordinate | n range | fields | chunks |
|---|---|---|---|---|
| 10 | `midout:0,1,0` | [47, 100), 53 n | 10 | 10 |
| 12 | `midout:1,2,1` | [144, 330), 186 n | 12 | 12 |
| 13 | `midout:1,2,1` | [398, 610), 212 n | 13 | 13 |

These are the three smallest bases with a range (11 has none), under the coordinates the CPU reference is checked
with against brute force (`midout::cpu` tests `whole_base_{10,12,13}`). **Base 10, whose nice number is 69, is one of
them** (69 is in its field of last digit 9, id 10). **But the mode as built supports only bases 64 and 65:** the
client's `field_of` refuses any other base ("no device path") and any coordinate that is not `is_known`; the server
and the script accept any valid coordinate. So stage 3 needs a client route that searches small bases with the CPU
reference before base 10 can go through the real path. Base 12 has no survivors under its shape `(1,3)` (the CPU test
says so), so it tests only that nothing is found.

**State of the databases at the end** (05:18 UTC):
- `nice_full`: base 64's `bases` row (checked 0, `minimum_cl` 0), `midout_bases` (`midout:4,8,5`), 100 chunks (zeros),
  262,144 fields all at level 0 with no claim time; no claims, no submissions; `cache_*` empty; `job_state` (0, 0),
  `midout_job_state` 0; claim sequence restarted at 10^15, submission sequence at 1; `VACUUM FULL` done (55 MB).
- `nice_small`: bases 10, 12, 13 as above, unsearched, no claims.
- `nice`: whatever the last test run left (tests truncate it).
- `nice_schema`: S1's, untouched.

## 7. Choices where the proposal is silent

1. **Dirty chunks** are those of every middle-out submission since the credit cursor up to the newest, not only the
   credited window, so progress is current; the credit stays behind the 10,000-id margin as §4 says. Recomputing a
   chunk twice is a read and no write.
2. **`--full` and the middle-out credit:** the rebuild re-adds the middle-out totals up to the middle-out cursor in
   its own transaction (the cursor is not reset); the later windows continue from it.
3. **Base row:** only `checked_niceonly` and `minimum_cl` are written (§4 step 3); `checked_detailed` stays 0;
   `checked_twice` exists only in the chunks.
4. **Chunks:** at most 100 per base, consecutive quanta, `t0 = i·nq/C` (2,621–2,622 fields at base 64), as
   `generate_chunks`' target.
5. **The script's core lives in the library** (`db_util::midout`), so the tests run it; S1's `insert_midout_fields`
   is now a wrapper over `insert_midout_field_rows`, which takes a chunk per field and also checks that each field lies
   inside its chunk.
6. **Script options:** `--coordinate` (default the base's), `--any-coordinate` for coordinates no device path searches;
   one quantum per field (§7.1 default; no option); the `[y/N]` prompt of `insert_new_fields`.
7. **Refusal order:** a changed coordinate and an existing n-range base are refused before the plan is computed; a
   second run with the same coordinate is refused by the overlap check (S1's helper), all in one transaction.
8. **Site:** caption worded generically ("Base 64 is searched middle-out, by slices of the middle digits, not in n
   order.") instead of §4's "slices of digits 5–7", since the coordinate is data, not code; a failed `midout_chunks`
   fetch leaves the completion chart as it was; the nice-only charts' headings are unchanged.
9. **Separate local databases** for base 64 (`nice_full`) and the small bases (`nice_small`): the claim serves the
   lowest base first, so in one database the small bases would stand in front of base 64.
10. `nice_jobs` gained a dev-dependency on `diesel` (already in the lock) for its test.

## 8. Deviations and findings for the director

- **No deviation from §4's SQL or steps**, beyond the caption wording (choice 8).
- **Credit lag (as written):** credit is counted up to `MAX(midout_submissions.id) − 10,000`, so the first 10,000
  middle-out submissions earn no visible credit until 10,000 more exist; afterwards the lag is 10,000 submissions
  (about 17 min at §4's 10/s; at §5 step 5's single machine, ~30 s a field, days). Progress (chunks, `bases`) is not
  delayed (choice 1). A smaller margin for the middle-out cursor would be a one-constant change if wanted.
- **Dead index entries:** right after many fields leave level 0, the first claim walks their dead entries in
  `idx_midout_fields_cl0` once (40 ms for 131,072); after that, or after autovacuum, the claim is back under 1 ms. In
  production fields leave level 0 one at a time, each paid once by the next claim; not a defect, worth a look in S4
  (autovacuum settings for `midout_fields`).
- **Table growth:** two non-HOT updates per field (claim, submit) grow `midout_fields` from 55 MB to about 85 MB per
  base over its search (measured at half: 85 MB).
- **Submission size** measured at 216 B/row with small telemetry; §4's 1.7 kB/row depends on the real client's
  telemetry (S3 will have real rows).
- **Small bases need a client route** (above).

## 9. For stage 3

- **Database:** container `midout-dev-pg` (running), `127.0.0.1:55432`, `nice`/`nice`. Base 64: `nice_full`; bases
  10, 12, 13: `nice_small`; tests: `nice` (truncated by every DB test).
- **API:** `DATABASE_URL=postgres://nice:nice@127.0.0.1:55432/nice_full ROCKET_ADDRESS=127.0.0.1 ROCKET_PORT=18500
  <worktree>/target/debug/nice_api` (build with `cargo build -p nice_api`; release with `-r`).
- **Jobs:** `DATABASE_URL=postgres://nice:nice@127.0.0.1:55432/nice_full <worktree>/target/release/nice_jobs [--full]`
  (built at `ad3dbac6` minus the last print change; rebuild with `cargo build -r -p nice_jobs`). Credit appears only
  past 10,000 middle-out submissions (§8); progress at once.
- **Insertion script:** `rust-script scripts/insert_midout_fields.rs --base B [--coordinate …] [--any-coordinate]`,
  (the release build used here was deleted at 04:45 to keep the disk above 8 GB; rebuild as in §6, 2.5 min). New database: `CREATE DATABASE x`; `git show c8f77cea~1:schema/schema.sql
  | psql …/x` (ignore "role web_anon already exists"); `psql -v ON_ERROR_STOP=1 …/x -f schema/migrations/2026-12-02_midout.sql`.
- **Reset a base to unsearched** (keeps its rows; `B` the base):
  ```sql
  BEGIN;
  DELETE FROM midout_submissions WHERE field_id IN (SELECT id FROM midout_fields WHERE base_id = B);
  DELETE FROM midout_claims WHERE field_id IN (SELECT id FROM midout_fields WHERE base_id = B);
  UPDATE midout_fields SET check_level = 0, canon_submission_id = NULL, last_claim_time = NULL WHERE base_id = B;
  UPDATE midout_chunks SET checked_niceonly = 0, checked_twice = 0, minimum_cl = 0 WHERE base_id = B;
  UPDATE bases SET checked_niceonly = 0, minimum_cl = 0 WHERE id = B;
  COMMIT;   -- then nice_jobs --full to rebuild the credit (or DELETE FROM cache_search_daily_totals WHERE search_mode = 'midout'
            -- and reset midout_job_state when no other base has submissions)
  ```
  **Remove a base entirely:** the two deletes above, then `DELETE FROM midout_fields WHERE base_id = B; DELETE FROM
  midout_chunks WHERE base_id = B; DELETE FROM midout_bases WHERE base_id = B; DELETE FROM bases WHERE id = B;`.
- **Build dirs:** `<worktree>/target` (debug; `incremental` was deleted once for disk), `target/release` (jobs),
  `target/rust-script` deleted (see above). Disk: 11G free on / at 05:18 UTC. It fell to 7.8 GB at 04:45 during the suite's build; I deleted `target/debug/incremental` (4 kB) and `target/rust-script` (478 MB, my own builds) to get back to 8.2 GB. **Also:** at 05:15 a shell-quoting mistake of mine (backticks inside an unquoted heredoc while writing these notes) started `cargo test --workspace --no-fail-fast` in the **main checkout** `~/projects/nice` (no `-j 2`, no `nice`); I killed it by PID (2217533, then its shells 2217532 and 2217526) after about two minutes, still compiling, no test run. It created `~/projects/nice/target` (4.0 GB, the directory did not exist before 05:15). I did not delete it, since the rules allow deleting nothing outside the worktree: it can be removed safely.
- Processes: none left running by this stage (the test suite finished; no API was started).
