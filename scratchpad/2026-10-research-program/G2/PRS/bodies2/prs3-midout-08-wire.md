## midout: the wire of the mode's endpoints (library side)

Eighth of the middle-out series (stacked on the base-64 bench). This pull request adds the library module a client
mode and a server share: the wire of the mode's two endpoints. Nothing calls it in this pull request; the
server's queries and endpoints and the client mode use it.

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

### How it was tested

⟨FILL from this round's runs only (logs on eventeo `~/research/prs3/runs/<tag>/`), commit `ff0e3dd0`. Then delete this line.⟩

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- CPU and lint (run `p3b08`, commit `ff0e3dd0`): `just lint` passes; `cargo test --release` (default members: `nice_client`, `nice_common`): 267 passed, 0 failed, 9 ignored in 6 binaries; `cargo test --release -p nice_common --features gpu --lib`: 300 passed, 0 failed, 72 ignored; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; it has not run on this branch yet (it runs when the branch is pushed).

### Not in this PR

The device entry point a client uses (`midout::route`, with the client mode), the development server, the
client mode, the server's tables and endpoints, and base 65. No user-visible change, so no changelog line. `detailed` and `niceonly` are
untouched.
