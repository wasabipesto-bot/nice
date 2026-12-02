## api: GET /claim/midout and POST /submit/midout

Thirteenth of the middle-out series (stacked on the tables and queries). This pull request adds the two
middle-out endpoints to the API. They share no table, queue or claim id with the n-range modes; with no
middle-out base in the database the claim answers 204.

### What it changes

- `GET /claim/midout`: the lowest unsearched field whose claim has aged out (the other modes' claim duration),
  as a `wire::CoordClaim`; 204 when none is claimable; 503 when the database cannot serve.
- `POST /submit/midout`: the body read with `midout::validate`, recorded with `db_util::midout::submit_midout`:
  - 400 a body that does not parse, or a NUL in its username, client version, shape or coordinate (PostgreSQL
    cannot store it; a NUL in the telemetry drops the telemetry with a warning and records the search);
  - 413 a body over 1 MiB or telemetry over 16 KiB (refused, not dropped);
  - 404 an unknown claim (a middle-out claim id posted to the old `/submit` is unknown there too);
  - 409 the same claim submitted with another body, or a field whose canon row is missing (logged at ERROR);
  - 422 a body that is not a search of the claim's field, or more than 64 nice numbers;
  - otherwise 200 `canon`, `check` (compared with the canon) or `already_recorded`.
- Logging, as named fields after the message, copying at most 8 nice numbers and 64 characters of a string from
  a request: at ERROR a check that disagrees with its canon (both results and any nice number the canon lacks), a
  missing canon, and a refused body that reports nice numbers; at WARN every recorded submission with nice
  numbers and every canon with a zero counter at base 64 or above.
- The 404 text lists the two new paths; `helpers` gains 409 and 413 answers. The API's database tests that
  truncate tables now take a lock, so they run one at a time.
- Changelog (one line each, `#NNN` to fill):
  - Add `GET /claim/midout` and `POST /submit/midout` to the API, which hand out and record middle-out fields and
    check each submission against its claim's field.
  - Refuse a middle-out submission with a NUL character in its username, client version, shape or coordinate
    with 400, instead of answering 503 and having the client retry; a NUL in its telemetry drops the telemetry
    with a warning and records the search.
  - Refuse a middle-out submission that reports more than 64 nice numbers with 422.
  - Log at ERROR a middle-out check that disagrees with its canon (both results, and any nice number the canon
    lacks) and a refused middle-out body that reports nice numbers; log at WARN every recorded middle-out
    submission with nice numbers and every base-64-or-above canon with a zero counter; these lines copy at most
    64 characters of a string and 8 nice numbers from a request, as named fields.
  - Answer 409, not 503, a middle-out submission for a field whose canon submission is missing, and log it at
    ERROR.

  (The second and fifth lines describe the endpoint's behaviour as a change from an earlier draft of it; for a
  first release they can be folded into the first line.)

### How it was tested

On one Linux x86_64 machine (Rust 1.100.0), PostgreSQL 17 in a local container on 127.0.0.1 (a database made for
this run from this branch's `schema.sql`).

- The endpoint tests against PostgreSQL (`api/src/midout.rs`, through Rocket's local client): 204 then fields in
  order; each refusal row (unparsable and oversized bodies, a NUL in the telemetry, an unknown claim, another
  field, numbers outside the field or not nice, counters and slices, resubmission, a late canon, checks agreeing
  and disagreeing); a middle-out claim id on the old `/submit`; a write failing mid-transaction; the ERROR/WARN
  lines; a missing canon. Without a database both endpoints answer 503. With the earlier database tests:
  `cargo test --release --workspace` with `NICE_TEST_DATABASE_URL` passes 357 tests (47 ignored), among them
  `midout_endpoints_against_postgres`, `midout_queries_against_postgres` and `field_queue_against_postgres`.
- `just lint` is clean; `cargo test --release -p nice_common --features gpu --lib` passes 311 tests (72 ignored);
  `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`. The test builds ran with LTO off.
- A full client run against this API is in the insertion script's pull request (its stack test).

### Not in this PR

The jobs' middle-out pass (next), the insertion script and the operator's notes, and the site. `detailed`,
`niceonly` and the existing endpoints answer as before (only the 404 text names the new paths).
