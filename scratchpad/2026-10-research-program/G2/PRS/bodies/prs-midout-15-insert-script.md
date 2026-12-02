## midout: the insertion script and the operator's notes

Fifteenth of the middle-out series (stacked on the jobs' pass). This pull request adds the script that makes a
base a middle-out base, the operator's notes for the middle-out tables, and the tests that run the client mode
against a real local stack (API, jobs, PostgreSQL).

### What it changes

- `scripts/insert_midout_fields.rs` (rust-script, like `insert_new_fields.rs`; reads `DATABASE_URL`, asks
  before writing): in one transaction, a base's `bases` and `midout_bases` rows, its progress chunks and one field
  per quantum of its coordinate (every value of the digits the coordinate fixes; base 64: 262,144 fields in 100
  chunks), in batches of 10,000, each checked with `Coord::field_digits` and `Coord::n_count`. It refuses
  overlaps with the base's fields, a base that is already an n-range base, a base that has chunks and no fields,
  a change of coordinate, and, unless given `--any-coordinate`, a base or coordinate no client build searches
  (`Coord::is_searched_by_clients`: base 64 for now). `--help` prints the operator's notes.
- `midout::OPERATOR_NOTES`: the rollout in order, each undo in reverse order (closing a base to claims first),
  resetting fields, disqualifying submissions (and putting a faulty client version's fields back), and what the
  API and the jobs log. The migration's header carries the same text; a test keeps the two equal.
- Tests:
  - `common/tests/midout_insert_and_jobs.rs`: the insertion and the jobs' middle-out functions against
    PostgreSQL;
  - `client/src/midout_route/tests/local_api.rs`: the mode's own loop and HTTP code against a running API, jobs
    binary and database on this machine, searching every field of bases 10, 12 and 13 with the CPU reference and
    comparing each field's counts with a brute force written in plain integers; and the API killed and restarted
    in the middle of a run. Skipped unless `NICE_TEST_MIDOUT_*` name such a stack (every address must be local).
- Changelog (`#NNN` to fill):
  - Add `scripts/insert_midout_fields.rs`, which writes a middle-out base's rows: one checked field per quantum of
    its coordinate, and its chunks.
  - Make `scripts/insert_midout_fields.rs` refuse a base whose chunks exist without fields, and a base no client
    searches (68–70) unless given `--any-coordinate`, and print the operator's notes (rollout, undo, resets) with
    `--help`; the middle-out migration carries the same notes and gives up after 5 s waiting for its lock.

  (The second line describes the script as a change from an earlier draft; for a first release it can be folded
  into the first.)

### How it was tested

On one Linux x86_64 machine (Rust 1.100.0), PostgreSQL 17 in a local container on 127.0.0.1 (databases made for
these runs from this branch's `schema.sql`), API and jobs release builds (LTO off).

- The stack run: the insertion script built as rust-script builds it (a package around the script, release);
  `--help` prints the operator's notes; bases 10 (`midout:0,1,0`), 12 and 13 (`midout:1,2,1`) inserted with
  `--any-coordinate` (10, 12 and 13 fields); base 10 again refused ("overlaps the field [47, +6) of base 10",
  nothing written); base 68 without `--any-coordinate` refused ("no client build searches base 68"); base 64
  under its own coordinate without the flag inserted into a second database: 100 chunks, 262,144 fields in
  11.7 s. Then the three `local_api` tests against `nice_api` on 127.0.0.1 over the small bases and the
  `nice_jobs` binary: every field of bases 10, 12 and 13 searched through the API with the CPU reference and equal
  to the brute force (69 found at base 10), the jobs run incrementally and with `--full`; the API killed and
  restarted mid-run; the brute force against the CPU reference on bases 20 and 24: 3 passed (84 s).
- Database tests: `cargo test --release --workspace` with `NICE_TEST_DATABASE_URL` passes 364 tests (47
  ignored) in 12 binaries, among them `midout_insertion_and_jobs_against_postgres`, `midout_queries_against_postgres`,
  the API's `midout_endpoints_against_postgres` and the jobs' `midout_pass_of_the_jobs_binary`;
  `nice_common`'s integration tests with `--features database` pass (5). `schema.sql` and the base's schema plus
  the migration give identical `pg_dump --schema-only`, and the migration's header equals `OPERATOR_NOTES`
  (a unit test).
- `just lint` is clean; `cargo test --release -p nice_common --features gpu --lib` passes 313 tests (72
  ignored); `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`.

### Not in this PR

The site (next) and base 65 (the notes' rollout then reads "64, then 65"). `detailed` and `niceonly` are
untouched.
