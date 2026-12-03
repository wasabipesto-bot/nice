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
  the device context). SIGTERM and SIGINT stop it the same way after the submission in flight; the process
  then ends by the signal itself (its default action put back and the signal raised again), so no library's
  exit handler runs while the search is still on the device, a shell sees 143 (130 for SIGINT) and a
  supervisor sees the process terminated by the signal (`signal-hook-registry` and `libc`, unix only,
  optional dependencies of the `cubecl` feature, so every `gpu` build of the client now links them).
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

- The real client against the real API (run `p6r13`, on this branch), all on 127.0.0.1: PostgreSQL 17 from
  this branch's `schema/schema.sql` (no error); base 64 inserted by the insertion script of the next branch (this one
  has none; 262,144 fields, 100 chunks), a second insertion refused; `nice_api` started; `nice_client midout` once
  through CUDA and once through Vulkan, one claimed field each. CUDA: field t 0, 67.24 s, survivors
  47,956,803,400, checked 1,376,600,006; Vulkan: field t 1, 61.47 s, survivors 48,153,982,105, checked
  1,382,847,834; 4,096 slices and no nice number each; both recorded as canon. The CUDA client exited 0, the
  Vulkan client with status 139 after its field was recorded (the driver's exit crash below). Then
  `nice_jobs` (exit 0).
- Stops (runs `p6s`, `p6s2`, with a client built from a tree whose `client/src/midout_route.rs` and
  `client/Cargo.toml` are this branch's), on the RTX 3060 against a local API with base 64: stopped 30 s
  into a field, through Vulkan and through CUDA, 10 times each by SIGTERM and 3 times each by SIGINT: all 26 ended
  by the signal (a shell's 143 and 130), none with 139, no core; each logged its two stop lines last and left its
  claim without a submission, to expire on the server. Under `--repeat`, stopped by SIGTERM 95 s in (2 per
  runtime): the first field recorded as canon, then the stop lines, ended by SIGTERM. At a normal end NVIDIA's
  Vulkan driver (550.163.01 here) can crash in its own exit handler after the field is recorded (status 139):
  in 1 to 2 of 10 normal ends here (10 of 10 while the machine was busy building), and in 1 of 10 with `main`'s
  client in its benchmark mode. Nothing is lost: the server recorded every field. CUDA never crashed.
- Apple Metal (the warning the mode prints on Metal says the join was checked on an Apple M4 under macOS 27.2,
  through WGSL, by the device tests and whole base-64 fields; these are this branch's runs of that): on an Apple M4
  (macOS 27.2), `nice_client` built on this branch with `--features cubecl` (wgpu, WGSL → Metal; 123 s), run as
  `nice_client midout --api-base http://127.0.0.1:… --gpu-backend cubecl` twice against this branch's `nice_api`
  on the Linux machine (its own PostgreSQL 17 from this branch's `schema/schema.sql`, base 64 inserted by the next
  branch's script, a second insertion refused), reached through ssh forwards bound to loopback at every end (runs
  `p6c13`, `p6a13`). Field 1 (t 0): 242.22 s, survivors 47,956,803,400, checked 1,376,600,006, 4,096 slices, no
  nice number; field 2 (t 1): 234.68 s, survivors 48,153,982,105, checked 1,382,847,834, 4,096 slices, none. The
  server recorded both as canon (submissions 1 and 2). These are the counts
  the RTX 3060 gave for the same two fields (p6r13). The device tests on Metal: run `p5m07` at the bench's branch (07) and `p3m20c` at the last.
- AMD RX 9070 XT at 64 lanes (Mesa RADV 26.1.6, Vulkan through wgpu, SPIR-V), 2026-12-03, with the series' final
  tree, not this branch's commit (the client's code differs from this branch's only in its help text):
  `nice_client midout` against a `nice_api` and PostgreSQL on another Linux machine, reached through a loopback
  forward, beside an RTX 3060 client (CUDA) on the same server. Twenty base-64 fields, each searched by both
  cards: ten RTX 3060 canons checked by the RX 9070 XT and ten RX 9070 XT canons checked by the RTX 3060. All 20
  checks agree with their canons counter for counter (survivors, checked, 4,096 slices), none disagrees, and the
  server's rows equal the client's log. On the RX 9070 XT a field took 17.63 s median (17.45–18.39 s over its
  20; 0.963 fs per admissible n) at 2,819 MHz median and 303 W; the RTX 3060 took 59.1–63.5 s on the same fields.
  Exit statuses on RADV: 0 at a normal end; after SIGTERM, under `--repeat` 1.64 s after a recorded submission and
  without it 8 s into a field, ended by the signal (143) with both stop lines last; no 139, no core file. Then
  `nice_jobs`, incremental and `--full`: exit 0.
- Slices per group on that card (the route's 128 against 16 and 256): `midout_bench`, base 64, the sampled CPU
  check on as on the route, fields 13107 and 131072 after a warm-up, one process per run, two rounds; "busy" is ten
  spinning shell loops on the host, whose desktop was in use throughout. Fs per admissible n, mean of the two
  rounds (relative to 128):

  | host | 16 | 128 | 256 |
  |---|---|---|---|
  | quiet | 1.0721 (1.100) | 0.9750 | 0.9733 (0.998) |
  | ten busy threads | 1.2860 (1.076) | 1.1948 | 1.1091 (0.928) |

  The quiet group-16 run of the first round (1.1355) was mostly off the card's operating point.
- Database: CI has no database and never runs `nice_api`'s or `nice_jobs`' tests. Run by hand (run `p3db13b`, on the same `api/`, `jobs/`, `common/` and `schema/` as this branch): PostgreSQL 17, a database built from this branch's `schema/schema.sql` (no error), then `NICE_TEST_DATABASE_URL=postgres://…/db cargo test --release --workspace`: 358 passed, 0 failed, 47 ignored in 11 binaries, no test skipped for want of a database; `cargo test --release -p nice_common --features database --test '*'`: 4 passed, 0 failed; the migration applies to main's schema without error, and the schema dumps of the two are equal.
- CPU and lint (run `p6b13`, on this branch): `just lint` passes; `cargo test --release` (default members: `nice_client`, `nice_common`): 301 passed, 0 failed, 9 ignored in 7 binaries; `cargo test --release -p nice_client --features gpu,midout-fault`: 47 passed, 0 failed; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`. `cargo test --release -p nice_common --features gpu --lib`: 311 passed, 0 failed, 72 ignored (run `p3b13`, on the same `common/` as this branch). The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; it was not dispatched on this branch, which changes no device code; it passed on the device branches of this series (run ids in their descriptions).

### Not in this PR

The client loop against a local API (with the insertion script), and base 65. Changelog: "Add the client mode
`nice_client midout`, which searches base 64 in middle-out fields on a GPU (#NNN)." `detailed` and `niceonly`
search as before.
