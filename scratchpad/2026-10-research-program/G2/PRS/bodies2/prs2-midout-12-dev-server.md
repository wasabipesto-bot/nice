## midout: a development server for the mode's two endpoints

Twelfth of the middle-out series (stacked on the jobs). This pull request adds a development server that speaks
the mode's two endpoints on one machine, its audit, and an example that cuts its work list. Nothing in production
calls or reads any of it. It comes before the client mode because the mode's tests run against it.

### What it changes

- `scripts/midout_coordinator.py` (standard library only, binds 127.0.0.1): serves `GET /claim/midout`, `POST
  /submit/midout` and `GET /status` from a JSON work list and a state directory instead of a database. Every
  other path is 404, so a client in another mode gets no work.
  - A submission passes the server's checks in order, the first failing one answering: parse and sizes (body
    at most 1 MiB, telemetry at most 16 KiB: 400/413), a claim it issued (404), the claim's field by value
    (422), each number in the field and nice (422), a shape that can search the field with the right slice
    count (422), the same claim again (`already_recorded`, or 409 for another body), then `canon` for a field
    not searched yet or `check`, compared with the canon.
  - Claims expire after `--claim-duration` seconds (default 3600); a field is handed out once at a time,
    across restarts too. Every claim and every answered submission is written durably (JSON lines) before the
    reply; one server per state directory (a lock file).
  - At start every field of the work list is checked with the script's port of `midout::coord` (whole quanta,
    inside the coordinate, `range_size` equal to the n it holds), so a start also tests the port against the
    Rust that cut the list; overlapping fields are refused.
  - Test switches: `--legacy-path` hands the same marked fields to `/claim/niceonly` and `/claim/detailed` (to
    show that the client's other modes refuse them); `--drop-replies N` closes the connection after recording
    each of the first N accepted submissions (a lost reply).
- `scripts/midout_audit.py`: checks a state directory against its work list (read only; may run while the
  server runs): one canon per field, checks agreeing, claims and bodies consistent, coverage, nice numbers
  reported. Exit 0 only if every field has exactly one canon and there is no problem.
- `common/examples/midout_fields.rs`: a work list cut by the library's own coordinate (`--t` or `--spread`,
  `--quanta`, `--digits` for another coordinate). No feature and no device.

### How it was tested

**PENDING — the ⟨…⟩ values and the smoke run come from `runs/v3b12`, `v3k12`, `v3e12` on eventeo (commit
`52c94276`'s tree, ref `wip/prs2v3-12`).**

On one Linux x86_64 machine (Rust 1.100.0, Python 3).

- A smoke run on 127.0.0.1: `midout_fields --base 64 --spread 1` (one field of `midout:4,8,5`, `range_size`
  2^57), the server started on it (the start-up check of the field passed), a claim (200), a submission of that
  field with no numbers, shape `4,10` and 4,096 slices (200 `canon`), the same body again (200
  `already_recorded`, the same id), a second claim (204), `GET /claim/niceonly` (404), `/status` (1 field, 1
  searched, 0 disagreed), and `midout_audit.py` (exit 0, every field one canon).
- `just lint` is clean (it builds and lints `midout_fields`); `cargo test --release` (default members:
  `nice_client`, `nice_common`) passes ⟨v3b12⟩ tests; `cargo test --release -p nice_common --features gpu --lib`
  passes ⟨v3b12⟩; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`. The test builds ran with LTO off.
- `cargo clippy -p nice_common --examples --features cubecl,midout-bench` (the two examples sharing
  `support/args.rs`): ⟨v3e12⟩ warnings.
- The fork's GPU Device Parity workflow has not run on this branch yet; the branch adds no device test.

### Not in this PR

The client mode that talks to it, and the real server's tables and endpoints. A development tool only, so no
changelog line. `detailed` and `niceonly` are untouched.
