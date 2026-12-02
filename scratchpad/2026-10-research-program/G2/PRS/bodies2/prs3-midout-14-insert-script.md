## midout: the insertion script and the operator's notes

Fourteenth of the middle-out series (stacked on the client mode). This pull request adds the script that makes a
base a middle-out base, the operator's notes for the middle-out tables, and the tests that run the client mode
against a real local stack (API, jobs, PostgreSQL).

### What it changes

- `scripts/insert_midout_fields.rs` (rust-script, like `insert_new_fields.rs`; reads `DATABASE_URL`, asks
  before writing): in one transaction, a base's `bases` and `midout_bases` rows, its progress chunks and one field
  per quantum of its coordinate (every value of the digits the coordinate fixes; base 64: 262,144 fields in 100
  chunks), in batches of 10,000, each checked with `Coord::field_digits` and `Coord::n_count`. It refuses
  overlaps with the base's fields, a base that is already an n-range base, a base that has chunks and no fields,
  a change of coordinate, and, unless given `--any-coordinate`, a base or coordinate no client build searches
  (`Coord::is_searched_by_clients`: base 64 only; base 65 and bases 68–70 have a known coordinate and are
  refused without the flag). `--help` prints the operator's notes.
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
- `db_util::midout::plan_midout_base` and `insert_midout_base_rows` (with their caller, the script): the plan
  of a whole base and its insertion in one transaction.
- The jobs' ERROR line for searched fields without their canon now ends "(see the operator notes)".
- Changelog: "Add `scripts/insert_midout_fields.rs`, which adds a base's middle-out fields and chunks (#NNN)."

### How it was tested

⟨FILL from this round's runs only (logs on eventeo `~/research/prs3/runs/<tag>/`), commit `d52bcd02`. Then delete this line.⟩

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- The real client against the real API (run `p3r14`), all on 127.0.0.1: PostgreSQL 17 from this branch's `schema/schema.sql`, base 64 inserted by the insertion script (a second insertion refused), `nice_api` started, `nice_client midout` once through CUDA and once through Vulkan (one real field each, searched and submitted), then `nice_jobs`: ⟨fields, times, counts, the recorded rows⟩.
- Database: CI has no database and never runs `nice_api`'s or `nice_jobs`' tests. Run by hand (run `p3db14`): PostgreSQL 17, a database built from this branch's `schema/schema.sql`, then `NICE_TEST_DATABASE_URL=postgres://…/db cargo test --release --workspace` ⟨…⟩ and `cargo test --release -p nice_common --features database --test '*'` ⟨…⟩; the migration applied to main's schema ⟨rc⟩, and the schema dumps of the two ⟨equal or not⟩.
- CPU and lint (run `p3b14`): `just lint` ⟨…⟩; `cargo test --release` (default members: `nice_client`, `nice_common`) ⟨…⟩; `cargo test --release -p nice_common --features gpu --lib` ⟨…⟩; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv` ⟨…⟩. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; it has not run on this branch yet (it runs when the branch is pushed).

### Not in this PR

The site, and base 65. `detailed` and `niceonly` are
untouched.
