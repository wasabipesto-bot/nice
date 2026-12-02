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

- [ST15]
- Database tests: [DB15]
- `just lint` is clean; `cargo test --release -p nice_common --features gpu --lib` passes [GPU15] tests (72
  ignored); `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`.

### Not in this PR

The site (next) and base 65 (the notes' rollout then reads "64, then 65"). `detailed` and `niceonly` are
untouched.
