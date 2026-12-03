## midout: the wire and the device route (library side)

Eighth of the middle-out series (stacked on the base-64 bench). This pull request adds the two library modules a
client mode and a server share: the wire of the mode's two endpoints, and one entry point that searches a field
on the device. Nothing calls either in this pull request: `wire` is used by the server's queries and endpoints
and by the client mode, `route` by the client mode only.

### What it changes

- `nice_common::midout::wire` names every path, key and status of the mode, and only it does:
  - `GET /claim/midout`: 200 with a `CoordClaim` (`claim_id`, `base`, `coordinate` as an id `midout:K0,K1,Q0`,
    `range_start`/`range_end` in the coordinate, `range_size` = the field's count of n), 204 nothing claimable,
    503 retried, 404 "this server does not offer middle-out fields", anything else an error (`claim_answer`).
  - `POST /submit/midout`: a `Submission` that repeats the claim's field by value (`FieldId`), the nice numbers,
    the join's shape and its three counters, and telemetry. Integers that can pass 2^64 are canonical decimal
    strings (no sign, no leading zero, no exponent). The reply is `{"submission_id", "status": "canon" | "check" |
    "already_recorded"}`; 409 and 422 stop a client (it and the server disagree about a field), 400/413/404 are
    errors, 5xx retried (`submit_answer`).
  - `coordinate_id` / `parse_coordinate_id`, and `refuse_coordinate_space`: the guard by which a route that
    searches ranges of n refuses a claim that carries the `coordinate` key (its range is a range of `v`).
- `nice_common::midout::route` (feature `cubecl`): `FieldJoin::new(client, 64)` and `FieldJoin::search`, a whole
  field of base 64 with every account checked and, by default, the sampled CPU check, 128 slices per group. It
  returns the outcome and the route's telemetry (path, shape, plane width, device counters, sampled slice,
  timings). Any base but 64 is refused.

### How it was tested

On one Linux x86_64 machine (Rust 1.100.0).

- `wire`'s six unit tests (an example claim and submission read and written back, decimal strings and their
  refusals, replies, claim answers, coordinate ids, the coordinate marker) are ordinary CPU tests.
- `just lint` is clean; `cargo test --release` (default members: `nice_client`, `nice_common`) passes ⟨v2b08:
  test⟩ tests; `cargo test --release -p nice_common --features gpu --lib` passes ⟨v2b08: gputest⟩ tests; clippy `-D warnings` is clean on `nice_common`
  lib and tests with `cubecl-cuda,midout-box-tests` and with `cubecl-spirv`; `nice_client` builds with `gpu` and
  with `gpu,cubecl-spirv`. The test builds ran with LTO off.
- `route` has no test of its own: it is a thin wrapper over `gpu::search_field` (fixed options, base check,
  telemetry), whose device tests are in the earlier pull requests. Its first caller and its first run on a card
  are the client mode's.
- The fork's GPU Device Parity workflow has not run on this branch yet; the branch adds no device test.

### Not in this PR

The development server, the client mode, the server's tables and endpoints, and base 65 (the route's second arm
and the wide path). No user-visible change, so no changelog line. `detailed` and `niceonly` are
untouched.
