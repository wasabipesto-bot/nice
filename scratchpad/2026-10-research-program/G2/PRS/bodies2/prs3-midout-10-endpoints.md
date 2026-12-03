## api: GET /claim/midout and POST /submit/midout

Tenth of the middle-out series (stacked on the tables and queries). This pull request adds the two
middle-out endpoints to the API, with the server's reading of a submission and the query that records it. They share no table, queue or claim id with the n-range modes; with no
middle-out base in the database the claim answers 204.

### What it changes

- `GET /claim/midout`: the lowest unsearched field whose claim has aged out (the other modes' claim duration),
  as a `wire::CoordClaim`; 204 when none is claimable; 503 when the database cannot serve.
- `POST /submit/midout`: the body read with `midout::validate`, recorded with `db_util::midout::submit_midout`:
  - 400 a body that does not parse, or a NUL in its username, client version, shape or coordinate (PostgreSQL
    cannot store it; a NUL in the telemetry drops the telemetry with a warning and records the search);
  - 413 a body over 1 MiB or telemetry over 16 KiB (refused, not dropped);
  - 404 an unknown claim (a middle-out claim id posted to the n-range `/submit` is unknown there too);
  - 409 the same claim submitted with another body, or a field whose canon row is missing (logged at ERROR);
  - 422 a body that is not a search of the claim's field, or more than 64 nice numbers;
  - otherwise 200 `canon`, `check` (compared with the canon) or `already_recorded`.
- Logging, as named fields after the message, copying at most 8 nice numbers and 64 characters of a string from
  a request: at ERROR a check that disagrees with its canon (both results and any nice number the canon lacks), a
  missing canon, and a refused body that reports nice numbers; at WARN every recorded submission with nice
  numbers and every canon with a zero counter at base 64 or above.
- The 404 text lists the two new paths; `helpers` gains 409 and 413 answers. The API's database tests that
  truncate tables now take a lock, so they run one at a time.
- **`midout::validate`** (moved here with its only caller): the body as the server parses it, and every check
  against the claim's field that needs no database, in the order of the endpoint's answers: at most 1 MiB and 64
  nice numbers, no NUL in a string, telemetry an object of at most 16 KiB; the field by value; each number in the
  field and nice; the counters present, a shape that can search the field, the slice count,
  `checked <= survivors`.
- **`db_util::midout::submit_midout`**: records a submission in one transaction as canon, check or already
  recorded, with every refusal the endpoint answers.
- Changelog: "Add `GET /claim/midout` and `POST /submit/midout` to the API, and the database tables behind them
  (#NNN)."

### How it was tested

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- Database: CI has no database and never runs `nice_api`'s or `nice_jobs`' tests. Run by hand (run `p5db10`): PostgreSQL 17, a database built from this branch's `schema/schema.sql` (no error), then `NICE_TEST_DATABASE_URL=postgres://…/db cargo test --release --workspace`: 334 passed, 0 failed, 47 ignored in 10 binaries, no test skipped for want of a database; `cargo test --release -p nice_common --features database --test '*'`: 4 passed, 0 failed; the migration applies to main's schema without error, and the schema dumps of the two are equal.
- CPU and lint (run `p5b10`, on this branch): `just lint` passes; `cargo test --release` (default members: `nice_client`, `nice_common`): 278 passed, 0 failed, 9 ignored in 7 binaries; `cargo test --release -p nice_common --features gpu --lib`: 311 passed, 0 failed, 72 ignored; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; it was not dispatched on this branch, which changes no device code; it passed on the device branches of this series (run ids in their descriptions).

### Not in this PR

The jobs' middle-out pass, the insertion script and the operator's notes, and the site. `detailed`,
`niceonly` and the existing endpoints answer as before (only the 404 text names the new paths).
