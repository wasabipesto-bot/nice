## client: the midout mode (base 64)

Thirteenth of the middle-out series (stacked on the development server). This pull request adds the client mode
`nice_client midout`: claim a middle-out field, search it on the GPU, submit it. It speaks the API's two
middle-out endpoints (`midout::wire`). A server without them answers 404, and the mode stops with one clear
error; a server with them but no middle-out base answers 204, and the mode ends (or waits, under `--repeat`).

### What it changes

- **The mode** (`client/src/midout_route.rs`): claims a field (`GET /claim/midout`), searches it with
  `midout::route` on a `CubeCL` device (`--gpu-backend auto | cubecl | cubecl-cuda`, `--gpu-device`,
  `--gpu-wgpu-device`), and submits it (`POST /submit/midout`). Under `--repeat` it holds one field ahead and
  one submission in flight; a submission is retried for an hour with the same body, so a reply lost after the
  server recorded it comes back `already_recorded`. "Nothing claimable" ends a single run with success, and under
  `--repeat` waits (1 s doubling to a cap) and asks again. A build without a `CubeCL` backend refuses the mode.
- **Guards**, each stopping the loop (nothing more is submitted, the submission in flight is finished or
  reported, exit non-zero): a claim that does not name a coordinate this build knows, of a base with a device
  path (`coord::CLIENT_BASES = [64]`), in whole quanta with the coordinate's count; a failed account or a
  sampled CPU check that differs; a refused submission; a panic on any thread (a panic hook, installed before
  the device context). SIGTERM and SIGINT stop it the same way after the submission in flight
  (`signal-hook-registry`, unix only, an optional dependency of the `cubecl` feature, so every `gpu` build of
  the client now links it).
- **Options**: `--validate` and `--benchmark*` are refused; `--prefetch-*` are ignored with a warning; `--threads`
  sets the sampled check's CPU threads only when given (`--threads 0` counts as not given). On an Apple Metal
  device the mode runs with a warning at start.
- **The other modes**: the command line's mode is now `ClientMode` (`detailed`, `niceonly`, `midout`); the
  n-range code asks it for its `SearchMode`, so `detailed` and `niceonly` behave as before.
  (`ClientMode::search()` is `unreachable!` for `midout`: `main` dispatches the mode before any n-range code
  runs.) Their claim now refuses an answer that carries a `coordinate` key (`wire::refuse_coordinate_space`), so a middle-out field can
  never be searched as a range of n.
- **`nice_common::midout::route`** (feature `cubecl`), the library's entry point for the mode:
  `FieldJoin::new(client, 64)` and `FieldJoin::search`, a whole field of base 64 with every account checked and,
  by default, the sampled CPU check, 128 slices per group. It returns the outcome and the route's telemetry
  (path, shape, plane width, device counters, sampled slice, timings). Any base but 64 is refused; the client's
  test `claims_are_checked_before_work` also asserts that a base-65 claim is refused.
- **Feature `midout-fault`** (test builds only): `NICE_MIDOUT_FAULT=accounts|sample` injects a fault through
  `FieldJoin::set_test_fault`; such a build refuses any `--api-base` not on this machine.
- `client_api_async`: `claim_midout_async`, `submit_midout_async` with their retries; README: the mode.

### How it was tested

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- The real client against the real API (run `p3r13b`, commit `3c8ca797`), all on 127.0.0.1: PostgreSQL 17 from
  this branch's `schema/schema.sql` (no error); base 64 inserted by the insertion script of the next branch (this one
  has none; 262,144 fields, 100 chunks), a second insertion refused; `nice_api` started; `nice_client midout` once
  through CUDA and once through Vulkan, one claimed field each. CUDA: field t 0, 65.22 s, survivors
  47,956,803,400, checked 1,376,600,006; Vulkan: field t 1, 60.34 s, survivors 48,153,982,105, checked
  1,382,847,834; 4,096 slices and no nice number each; both recorded as canon; both clients exited 0. Then
  `nice_jobs` (exit 0).
- Apple Metal (the warning the mode prints on Metal says the join was checked on an Apple M4 under macOS 27.2,
  through WGSL, by the device tests and whole base-64 fields; these are this branch's runs of that): on an Apple M4
  (macOS 27.2), `nice_client` built at this commit with `--features cubecl` (wgpu, WGSL → Metal; 123 s), run as
  `nice_client midout --api-base http://127.0.0.1:… --gpu-backend cubecl` twice against this branch's `nice_api`
  on the Linux machine (its own PostgreSQL 17 from this branch's `schema/schema.sql`, base 64 inserted by the next
  branch's script, a second insertion refused), reached through ssh forwards bound to loopback at every end (runs
  `p3c13b`, `p3a13b`). Field 1 (t 0): 242.21 s, survivors 47,956,803,400, checked 1,376,600,006, 4,096 slices, no
  nice number; field 2 (t 1): 234.55 s, survivors 48,153,982,105, checked 1,382,847,834, 4,096 slices, none. The
  server recorded both as canon (submissions 1 and 2). These are the counts
  the RTX 3060 gave for the same two fields (p3r13b). The device tests on Metal: run `p3m07` at the bench's branch (07) and `p3m20c` at the last.
- Database: CI has no database and never runs `nice_api`'s or `nice_jobs`' tests. Run by hand (run `p3db13b`): PostgreSQL 17, a database built from this branch's `schema/schema.sql` (no error), then `NICE_TEST_DATABASE_URL=postgres://…/db cargo test --release --workspace`: 358 passed, 0 failed, 47 ignored in 11 binaries, no test skipped for want of a database; `cargo test --release -p nice_common --features database --test '*'`: 4 passed, 0 failed; the migration applies to main's schema without error, and the schema dumps of the two are equal.
- CPU and lint (run `p3b13`, commit `3c8ca797`): `just lint` passes; `cargo test --release` (default members: `nice_client`, `nice_common`): 301 passed, 0 failed, 9 ignored in 7 binaries; `cargo test --release -p nice_common --features gpu --lib`: 311 passed, 0 failed, 72 ignored; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; it has not run on this branch yet (it runs when the branch is pushed).

### Not in this PR

The client loop against a local API (with the insertion script), and base 65. Changelog: "Add the client mode
`nice_client midout`, which searches base 64 in middle-out fields on a GPU (#NNN)." `detailed` and `niceonly`
search as before.
