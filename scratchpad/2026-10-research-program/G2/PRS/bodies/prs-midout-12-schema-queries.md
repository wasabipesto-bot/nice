## midout: the server's tables and queries

Twelfth of the middle-out series (stacked on the client mode), and the first of the server's pieces. This pull
request adds the middle-out tables, the queries the API and the insertion script will use, and the server's
reading of a submission. No endpoint, job or script uses them yet.

### What it changes

- **Schema** (`schema/schema.sql`, and `schema/migrations/2026-12-02_midout.sql`, which only adds: six tables,
  one sequence, their indexes and read grants for `web_anon`; no existing table gains a column, constraint or
  index). The migration gives up after 5 s waiting for its lock on `bases` instead of queueing behind a jobs
  transaction; nothing is then changed and it can be applied again.
  - `midout_bases`: each base's coordinate id (`midout:K0,K1,Q0`); a composite foreign key from
    `midout_fields` refuses a coordinate change while the base has any field.
  - `midout_chunks`: progress rows with the column names of `chunks` (ranges in v, `range_size` the count of n).
  - `midout_fields`: one row per field, by value (`v_start`, `v_size`, `n_count`), `check_level` 0/1/2, the
    latest claim time and the canon submission.
  - `midout_claims`: ids from 10^15, far above any `claims.id`, so a middle-out claim id posted to `/submit` is
    an unknown claim there, never another field's.
  - `midout_submissions`: accepted submissions, one per claim; `matches_canon` NULL on the canon, false on a
    check that disagrees.
  - `midout_job_state`: the jobs' two cursors (used by a later pull request).
- **`db_util::midout`**: inserting a base, its chunks and its fields (each checked against the coordinate: whole
  quanta, `n_count`; overlaps with the base's fields refused), the plan of a whole base; claiming the lowest
  `(base_id, id)` field at level 0 whose claim has aged out, read from the partial index
  `idx_midout_fields_cl0` so that the walk passes only the live claims at its front; recording a submission in
  one transaction as canon, check or already recorded, with every refusal the endpoint answers.
- **`midout::validate`**: the body as the server parses it, and every check against the claim's field that needs
  no database, in the order of the endpoint's answers: at most 1 MiB and 64 nice numbers, no NUL in a string,
  telemetry an object of at most 16 KiB; the field by value; each number in the field and nice; the counters
  present, a shape that can search the field, the slice count, `checked <= survivors`.
- `db_util` re-exports `PgConnection`.
- Changelog: "Add the middle-out tables to the database schema, with a migration that only adds tables
  (`schema/migrations/2026-12-02_midout.sql`) (#NNN)."

### How it was tested

On one Linux x86_64 machine (Rust 1.100.0), PostgreSQL 17 in a local container on 127.0.0.1 (a database made for
this run).

- `schema/schema.sql` loads into an empty database with no error (beyond `web_anon` existing in that server);
  the base's `schema.sql` plus the migration (with `ON_ERROR_STOP`) loads too, and `pg_dump --schema-only` of the
  two databases is identical.
- Database tests (`NICE_TEST_DATABASE_URL`, `nice_common` with `database`): `midout_queries.rs` — claim order
  across bases 64 and 65, concurrent claims never sharing a field, aged claims freed, the claim's plan bounded by
  the live claims at the front of the index (20,000 fields), overlapping inserts and a coordinate change refused —
  and the existing database tests: `cargo test --release --workspace` with `NICE_TEST_DATABASE_URL` passes 352
  tests (47 ignored), `midout_queries_against_postgres`, `claim_queries_against_postgres`,
  `search_caches_against_postgres` and the API's `field_queue_against_postgres` among them.
- `validate`'s unit tests run in the workspace tests.
- `just lint` is clean; `cargo test --release -p nice_common --features gpu --lib` passes 311 tests (72 ignored);
  `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`. The test builds ran with LTO off.
- `submit_midout` is exercised through the endpoint, in the next pull request.

### Not in this PR

The endpoints (next), the jobs' middle-out pass, the insertion script and the operator's notes, and the site.
`detailed` and `niceonly` are untouched; the n-range tables are not changed.
