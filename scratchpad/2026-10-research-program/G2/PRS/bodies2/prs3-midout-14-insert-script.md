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
  API and the jobs log, and a section "Running the tests that need a database" (the variables
  `NICE_TEST_DATABASE_URL` and `NICE_TEST_MIDOUT_*`, the command with `--workspace`, and that CI's test job runs
  the default members only). The migration's header carries the same text; a test keeps the two equal.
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

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- The real client against the real API (run `p6r14`, on this branch), all on 127.0.0.1: PostgreSQL 17 from this
  branch's `schema/schema.sql` (no error); base 64 inserted by this branch's script (262,144 fields, 100 chunks,
  coordinate `midout:4,8,5`); a second insertion refused (exit 1); `nice_api` started; `nice_client midout` once
  through CUDA (`--gpu-backend cubecl-cuda`) and once through Vulkan (`cubecl-spirv` build, `--gpu-backend
  cubecl`), each one claimed field, searched and submitted. CUDA: field t 0, 65.99 s, survivors 47,956,803,400,
  checked 1,376,600,006; Vulkan: field t 1, 60.83 s, survivors 48,153,982,105, checked 1,382,847,834; 4,096
  slices and no nice number each; both recorded as canon; both clients exited 0. Then `nice_jobs` (exit 0): one
  middle-out chunk updated, 0 fields whose check disagrees, 0 submissions with nice numbers, 0 searched fields
  without their canon; the two fields at check level 1, 262,142 at 0. (At a normal end the Vulkan client can
  exit with status 139 on this machine's NVIDIA driver after its field is recorded: a crash in the driver's
  own exit handler that `main`'s client shows too, nothing lost; see 13.) The counts of both fields equal those of
  the same two fields searched on an Apple M4 through Metal at 13.
- Database: CI has no database and never runs `nice_api`'s or `nice_jobs`' tests. Run by hand (run `p3db14b`, on the same `api/`, `jobs/`, `common/` and `schema/` as this branch): PostgreSQL 17, a database built from this branch's `schema/schema.sql` (no error), then `NICE_TEST_DATABASE_URL=postgres://…/db cargo test --release --workspace`: 364 passed, 0 failed, 47 ignored in 12 binaries, no test skipped for want of a database; `cargo test --release -p nice_common --features database --test '*'`: 5 passed, 0 failed; the migration applies to main's schema without error, and the schema dumps of the two are equal.
- CPU and lint (run `p6b14`, on this branch): `just lint` passes; `cargo test --release` (default members: `nice_client`, `nice_common`): 306 passed, 0 failed, 9 ignored in 8 binaries; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`. `cargo test --release -p nice_common --features gpu --lib`: 313 passed, 0 failed, 72 ignored (run `p3b14`, on the same `common/` as this branch). The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; it was not dispatched on this branch, which changes no device code; it passed on the device branches of this series (run ids in their descriptions).

### Not in this PR

The site, and base 65. `detailed` and `niceonly` are
untouched.
