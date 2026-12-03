## midout: the server's tables and queries

Ninth of the middle-out series (stacked on the wire and the route), and the first of the server's pieces. This
pull request adds the middle-out tables, with a migration, and the queries that insert and claim middle-out
fields, each with a database test. Recording a submission comes with the endpoints; planning and inserting a
whole base comes with the insertion script.

**Do not apply the migration on its own.** Nothing reads or writes these tables until the endpoints and the jobs
exist, and the operator's notes (how to apply it, fill it and undo it) come with the insertion script. The
migration is additive, so applying it later loses nothing.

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
  - `midout_job_state`: the jobs' two cursors. Nothing uses it in this pull request; it is in this migration so
    that the schema arrives in one piece.
- **`db_util::midout`**: inserting a base, its chunks and its fields (each checked against the coordinate: whole
  quanta, `n_count`; overlaps with the base's fields refused); reading a field; claiming the lowest
  `(base_id, id)` field at level 0 whose claim has aged out, read from the partial index
  `idx_midout_fields_cl0` so that the walk passes only the live claims at its front.
- `db_util` re-exports `PgConnection`.

### How it was tested

**PENDING — confirm against `runs/v2b09` and `runs/v2db09` on eventeo (run on `1539dd91`, the same tree) before
this body is used.**

On one Linux x86_64 machine (Rust 1.100.0), PostgreSQL 17 in a local container on 127.0.0.1 (a database made for
this run).

- `schema/schema.sql` loads into an empty database with no error (beyond `web_anon` existing in that server);
  the base's `schema.sql` plus the migration (with `ON_ERROR_STOP`) loads too, and `pg_dump --schema-only` of the
  two databases is identical.
- Database tests: `common/tests/midout_queries.rs` — claim order across bases 64 and 65, concurrent claims never
  sharing a field, aged claims freed, the claim's plan bounded by the live claims at the front of the index
  (20,000 fields), overlapping inserts and a coordinate change refused — with the existing ones.
  `NICE_TEST_DATABASE_URL=postgres://…/<scratch db> cargo test --release --workspace` passes ⟨v2db09⟩ tests, and
  `cargo test --release -p nice_common --features database --test '*'` with the same variable passes ⟨v2db09⟩.
- CI has no database and its test job runs only the default members, so it never runs these tests or the
  API's and the jobs' tests; every PostgreSQL test skips without `NICE_TEST_DATABASE_URL`. They ran by hand with
  the two commands above.
- `just lint` is clean; `cargo test --release` (default members: `nice_client`, `nice_common`) passes ⟨v2b09⟩
  tests; `cargo test --release -p nice_common --features gpu --lib` passes ⟨v2b09⟩; `nice_client` builds with
  `gpu` and with `gpu,cubecl-spirv`. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow has not run on this branch yet; the branch adds no device test.

### Not in this PR

Recording a submission and the server's reading of it (with the endpoints); the endpoints; the jobs' middle-out
pass; planning and inserting a whole base, the insertion script and the operator's notes; the site. No
changelog line: nothing a user or operator sees changes until the endpoints. `detailed` and `niceonly` are
untouched; the n-range tables are not changed.
