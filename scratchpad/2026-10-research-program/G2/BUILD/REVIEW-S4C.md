# S4c review: the fix round `eb4df1fc..09f1c641` on `dev/mo-server` (2026-12-02)

Reviewer started 07:47:56 UTC, finished 07:55 UTC (`date -u`). Six commits read with `git show`, held against
`BRIEF-S4FIX.md`, `REVIEW-S4A.md` and `SOUNDNESS-S4B.md`. Nothing on the branch was changed; the worktree is clean.
Only 127.0.0.1:55432 was contacted.

**Verdict: ready, with no must-fix. There are three should-fixes. Two are in the operator notes (undo 5 reopens
the base to the clients, and undo 4 cannot finish while they run). The third is that the ERROR and WARN lines never
clear and can be spammed.**

## How I checked

- **Tests.** I used the existing build tree (`CARGO_INCREMENTAL=0`, `-j 2`, `nice -n 19`) against a copy of
  `nice_schema` named `s4c_test`. Results, 07:49–07:51:
  - `nice_common --features database --test midout_insert_and_jobs`: 1/1 pass. This one entry point holds the item 1
    race test, the incomplete-chunk test and the findings test. Without `--features database` the file compiles to
    nothing, so the run reports "0 tests".
  - `nice_common --lib midout`: 46/46 pass, including `a_nul_in_any_string_is_malformed`,
    `the_migration_carries_the_operator_notes` and `client_bases`.
  - `nice_jobs --test midout_pass`: 1/1 pass.
  - `nice_api midout`: 4/4 pass.
  - I did not re-run the workspace suite. I did not run any test with a fix reverted, because that would mean editing
    the worktree. Each "fails before" verdict below comes from reading the test.
- **Recipes.** I followed every recipe in the operator notes on `s4c_ops`, a copy of `nice_s3a`, with the head's
  `target/debug/nice_jobs` (built 07:50). Submission ids were shifted by 20,000 and one padding check (id 60,000) was
  added, so that credit gets past the 10,000 margin. I checked the migration's lock timeout on `s4c_mig`, a copy of
  `site_premig`.
- **Chunk sums.** I checked chunk sums and containment on `nice_full`, `s4b_b64`, `s4b_b65`, `nice_small`, `nice_s3a`,
  `site_mo` and others. These were read-only queries.
- **Clean-up.** All three copies were dropped at 07:54. The disk is at 8.5 GB free. No process was left running.

## Q1. The nine items

| item | does what it says | test fails without the fix (by reading) |
|---|---|---|
| 1 `--full` locks the midout cursor first (`cache.rs:95–121`) | yes; `readd_midout_totals` re-adds up to the value read under the lock | yes: `full_rebuild_and_incremental_window` holds the rebuild after its DELETE (lock on `submissions`); before the fix the window for `late` commits and is re-added, so the total doubles |
| 2 NUL → 400 (`validate.rs:83–101,118–126`) | yes: username, client_version, shape, field.coordinate, every telemetry key and string; checked before anything is written. `nice_numbers` and `v_*` are parsed as numbers, so a NUL there already fails to parse | yes: 6 HTTP cases (503 before) and the unit test |
| 3 disagreement ERROR; missing canon → 409 + ERROR (`api/src/midout.rs:104–117,206–237`; `db_util/midout.rs:907–926`) | yes; the line has the field, both ids, both counter sets and both number lists, plus the words for a number the canon lacks | yes: the `CanonMissing` variant and the log lines did not exist |
| 4 numbers WARN on accept, ERROR on refusal (`midout.rs:238–247,268–292`) | yes, read from the raw JSON, so also for a body that does not parse | yes |
| 5 zero counter WARN at base ≥ 64 (`midout.rs:248–264`) | yes; unit test only (no base-64 HTTP fixture) | yes |
| 6 jobs summary line (`midout_jobs.rs:394–526`, `jobs/src/main.rs:519–524`) | yes | yes |
| 7 incomplete chunk → not searched (`midout_jobs.rs:214–233,251–262`) | yes; `minimum_cl` 0; checked counts limited to the range; the base row follows; chunks with no fields are recomputed every incremental run | yes: chunk 3 stayed at `minimum_cl` 2 |
| 8a `lock_timeout` | yes. Reproduced: with another session holding ROW EXCLUSIVE on `bases`, the migration failed after 5 s (07:53:43→:48) with `canceling statement due to lock timeout` at line 113 and nothing was created. It then applied cleanly | no automated test (manual check only) |
| 8b no tables → WARN once, n-range work (`main.rs:82–96`) | yes. `to_regclass` follows `search_path`, so the test's schema trick is valid | yes: the binary panicked before |
| 8c refuse a base with chunks and no fields; refuse bases 68–70 without `--any-coordinate` (`db_util/midout.rs:624–648`, `scripts/insert_midout_fields.rs:65–71`) | yes. `CLIENT_BASES` is shared with the client's `field_of`, with no change in behaviour | the chunk refusal is tested; the script refusal is not (it is a `panic!` in a rust-script) |
| 8d FK | correct: `fields.canon_submission_id` has no FK (`schema/schema.sql:59`), so none was added | — |
| 8e notes | present, with the two copies kept equal by a test. See Q5 for what is wrong in them | — |
| 9 margin constant imported (`jobs/tests/midout_pass.rs:20`) | yes | — |

`09f1c641` contains only rustfmt changes and renamed variables. I checked it with `git show -w --word-diff`.

## Q2. New wrong results, lock order, new refusals, semantics

- **Lock order of `--full` (no deadlock found).**
  - The rebuild takes `job_state`, then `midout_job_state`, then the `cache_search_daily_totals` rows (DELETE).
  - An incremental n-range window takes `job_state`, then the totals rows. An incremental midout window
    (`update_midout_totals`) takes `midout_job_state`, then the `midout` totals rows.
  - No transaction takes `midout_job_state` before `job_state`, and none takes a totals row before a cursor. The order
    is therefore total, so no cycle is possible.
  - The deadlock that S4a described for a key the DELETE held is now a plain wait, because the incremental window
    cannot reach the row before the rebuild commits.
  - Two `--full` runs serialize on `job_state`. The API, the migration and the notes' SQL never touch either cursor.
- **Waiting forever.** The rebuild now waits, with no timeout, on any session that holds `midout_job_state`. The only
  such session would be an operator's `BEGIN; ... midout_job_state ...` left idle in a transaction. The rebuild also
  holds that row for its whole duration (minutes in production), which delays an incremental run's midout credit
  but nothing else. This is acceptable.
- **No new wrong result found.**
  - The chunk statistics compare NUMERIC values exactly. Each cap only lowers a count. The base row's
    `checked_niceonly` is still the sum over its chunks (for example `base 48 0` in the test after a field was
    removed).
  - The rebuild reads the midout cursor earlier than before, but under the lock, so the value is the same.
- **New refusals.**
  - The 409 replaces a 503 that also refused, and it is reachable only after an operator's edit. Under the field lock,
    a level ≥ 1 field always has its canon row (`db_util/midout.rs:907–926`).
  - The NUL check refuses only bodies that PostgreSQL could not store anyway.
  - **Note:** a NUL in *telemetry* (for example a device name from a driver) now refuses the whole search, and the
    client stops. Telemetry is optional and never read, so dropping it would keep the search. Today the device names
    come through `cudarc`'s `get_name` or wgpu as Rust strings, and I found no path that adds a NUL. The brief asked
    for a refusal, so I list this as a note.
- **Semantics.** Unchanged: claim, canon, check, levels, `agrees` (a different shape still agrees on equal numbers,
  `validate.rs:307–312`), the credit margin, and the site.

## Q3. Can a healthy chunk trip the guard?

No, not on any database here.

- On `nice_full` (b64, 100 chunks), `s4b_b65` (b65, 100 chunks, padded), `s4b_b64` (b40 + b64),
  `nice_small`, `nice_s3a`, `nice_s3a_http`, `s4b_e3`, `s4b_oldjobs` and `site_mo`, every chunk's `SUM(n_count)`
  equals its `range_size`, and no chunk is without fields. The only exception is `s4b_gap` (1 chunk), which S4b made
  by deleting a field. That is the case the guard is for.
- On `nice_full`, `s4b_b64`, `s4b_b65` and `nice_small`:
  - **Straddling fields:** none. Every field's `[v_start, v_start+v_size)` lies inside its chunk's v range.
  - **Wrong base:** no field belongs to another base's chunk.
  - **Last chunk:** the chunks' sizes sum to `bases.range_size`, so the last chunk of each base (b65's padded one
    included) adds up.
- **Rounding:** none is possible, because the columns are NUMERIC and the sums are exact.
- **Older script:** `plan_midout_base` is unchanged in these commits. Bases 64 and 65 above were written by the
  pre-fix script (S2 and S4b), and they pass.
- **Insertion in progress:** one insertion is one transaction, so the jobs never see a chunk before its fields.
- The guard cannot see compensating errors (a field missing and another duplicated within one chunk). That is beyond
  what was asked.

## Q4. Log lines

Should-fixes:

**SF1. The jobs' findings line is a whole-table report that never clears**
(`midout_jobs.rs:494–526`, `main.rs:519–524`):
- Once any check has ever disagreed, or any number has ever been found, every hourly run prints the line again at
  ERROR or WARN, forever.
- Reproduced on `s4c_ops`. The base-10 number 69 (submission 20427) produced the same
  `WARN: Middle-out findings: ... 1 submissions with nice numbers [...]` on each of six runs, including after its
  field was reset.
- The notes' own reset recipe leaves the `matches_canon = false` rows in place, so a disagreement the operator has
  dealt with stays at ERROR. This is exactly the "fires in normal operation and gets ignored" pattern.
- Fix:
  - report only what is new since the previous run (the submissions in the window the run already uses), and keep the
    whole-table count as a plain number; **or**
  - give the operator a documented way to acknowledge a finding (a column or table), with that way written in the
    notes.
- The numbers list is also unbounded. That is fine while finds are rare, but it is another reason to report only new
  ones.

**SF2. Anyone can write ERROR lines of up to about 1 MiB** (`refusal_alert`, `api/src/midout.rs:272–292`):
- The line lists *every* element of `nice_numbers` from the raw JSON of any refused body, even one that does not
  parse as a submission.
- Example: a body of `{"nice_numbers":[1,2,3,...]}` with 100k elements is refused with 400 and gives one huge ERROR
  line. It can be repeated at will, without a claim.
- If alerting is ever set on ERROR (the observability survey proposes alerting), this is a way to page the operator
  with junk.
- Fix: list at most about 20 numbers plus the count. Possibly also log at ERROR only when `claim_id` names an
  existing midout claim, and at WARN otherwise.

Notes:
- **Normal operation is otherwise quiet.**
  - The disagreement ERROR needs a faulty or late check.
  - The 409 ERROR needs an operator's edit.
  - **Zero counters:** real base-64 fields have survivors of about 4.8e10 and checked of about 1.38e9
    (`G2/BUILD-NOTES-CLIENT.md:134`), so the zero-counter WARN fires only on a real fault. NOTES-S4FIX's remark
    "expect this WARN often" is mistaken: only the proposal's illustrative example has zeros.
  - The missing-tables WARN appears only before the migration.
- **Duplicate lines:** a missing canon with numbers gives two ERROR lines (the `CanonMissing` line and the refusal
  line, `midout.rs:104–117` and `:85–90`). This is harmless.
- **Escaping:**
  - User text is always escaped: `username` and `client_version` with `{:?}`, and the raw JSON values with
    `Value::to_string`.
  - `shape` is printed with `{}` only after `parse_shape` has accepted it (digits and a comma).
  - serde error messages quote input with `{:?}`.
  - No secret, IP or token is logged; the claim ids were already in the INFO line.

## Q5. The operator notes, followed on a copy

Each recipe ran as written on `s4c_ops` (exit 0, and the results were as the notes say):
- reset a field, then `--full`: chunk 10 went from `1 6` to `0 0`, and base 10 from `53 1` to `47 0`;
- the client-version SQL: a level-2 field whose only agreeing check came from V went back to 1;
- undo 5 for base 12, then `--full`: midout credit went from 451 to 265 = 451 − 186;
- undo 4 for each base;
- undo 1, the DROP, then `--full` and an incremental run.

The migration's 5 s timeout also worked (see 8a). What is wrong or missing:

**SF3. Undo 5 reopens the base to the clients, and undo 4 cannot finish while they run** (`common/src/midout/mod.rs`
OPERATOR_NOTES, "Undo" 5 and 4; the same text is in the migration's header):
- **Undo 5 reopens every field.** It sets every field of B to `check_level = 0, last_claim_time = NULL`. The claim
  query (`db_util/midout.rs:736–742`) hands out the lowest `(base_id, id)` at level 0 first, so the very next claims
  are B's fields: the clients search the base again at once. When the reason for the undo is a faulty client
  release, this is the opposite of what is wanted.
- **Undo 4 cannot complete.** It says "once it has no claim", but the API is undone only at step 2, after 4. While
  clients run, new claims keep arriving, and `DELETE FROM midout_fields` fails on `midout_claims_field_id_fkey`.
  Reproduced: one claim inserted after undo 5 gave `ERROR: update or delete on table "midout_fields" violates
  foreign key constraint "midout_claims_field_id_fkey"`. Nothing is damaged, because the transaction rolls back, but
  there is no way through.
- **Missing step: make B unclaimable first.** For example,
  `UPDATE midout_fields SET last_claim_time = 'infinity' WHERE base_id = B AND check_level = 0` (the claim filter is
  `last_claim_time <= now − 1 h`), or stop the API or clients first.
- **Undo 5 itself:** it should leave `last_claim_time` alone (or set it to `'infinity'`) when the base is to stay
  closed.
- **Undo 4:** it should delete claims and submissions in the same transaction (as my run did), and say so.

Notes on the recipes:
- **Credit on reset:** resetting a field keeps the old canon's credit, and the re-search earns credit again. The
  notes do not say whether to disqualify the old canon, so a reset field is credited twice unless that is done.
- **The client-version SQL is broad:** it also sends back to 0 the level-2 fields whose canon is V's but whose
  agreeing check came from a good version. This is conservative, and it makes good work be redone. Old non-V checks
  keep `matches_canon` measured against the deleted canon, which feeds SF1.
- **`--help` only:** `after_long_help` prints the notes with `--help` but not with `-h` (clap). The notes say
  `--help`, so they are correct, but an operator who types `-h` sees nothing.
- **Running the script:** rollout step 4 does not say how the script is run (`DATABASE_URL`, the prompt).
- **Undo 3:** it is correct that the old binary is allowed only once no midout rows remain. The warning against an
  old `--full` is in both the notes and the jobs' docs (`main.rs:41–43`).

## Other notes

- The CHANGELOG adds seven lines. The `insert_midout_fields.rs` line is about 60 words, long by this repository's
  habit. Item 1 has no line, which is reasonable for an unreleased feature.
- Each jobs run now does a pass over the searched fields for the missing-canon count. On `nice_full` that is a
  parallel seq scan of 262,144 rows, 67 ms. This is fine.

## Left

My databases `s4c_test`, `s4c_ops` and `s4c_mig` were dropped. The nine `s4b_*` databases are still there; they are
not mine and not in my brief. No build tree was created, and no process is running.
