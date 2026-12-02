## client: the midout mode (base 64)

Eleventh of the middle-out series (stacked on the development server). This pull request adds the client mode
`nice_client midout`: claim a middle-out field, search it on the GPU, submit it. It speaks the two endpoints of
`midout::wire`; until the API offers them (later in the series), a server answers 404 and the mode stops with one
clear error.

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
  (`signal-hook-registry`, unix only, an optional dependency of the `cubecl` feature).
- **Options**: `--validate` and `--benchmark*` are refused; `--prefetch-*` are ignored with a warning; `--threads`
  sets the sampled check's CPU threads only when given (`--threads 0` counts as not given). On an Apple Metal
  device the mode runs with a warning at start.
- **The other modes**: the command line's mode is now `ClientMode` (`detailed`, `niceonly`, `midout`); the
  n-range code asks it for its `SearchMode`, so `detailed` and `niceonly` behave as before. Their claim now
  refuses an answer that carries a `coordinate` key (`wire::refuse_coordinate_space`), so a middle-out field can
  never be searched as a range of n.
- **Feature `midout-fault`** (test builds only): `NICE_MIDOUT_FAULT=accounts|sample` injects a fault through
  `FieldJoin::set_test_fault`; such a build refuses any `--api-base` not on this machine.
- `client_api_async`: `claim_midout_async`, `submit_midout_async` with their retries; README: the mode.

### How it was tested

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- **Real fields through the real client**, against `scripts/midout_coordinator.py` on 127.0.0.1 (release builds,
  LTO off): base-64 fields t = 77777 and 77778 of `midout:4,8,5` (2^57 n each, 4,096 slices).
  - through CUDA (`--gpu-backend cubecl-cuda`): searched in 67.93 s, survivors 48,216,914,309, checked
    1,384,731,444, no nice numbers, sampled CPU check of slice 759952500 equal (17.7 s of CPU), recorded `canon`;
  - through Vulkan (`--gpu-backend cubecl`, a `gpu,cubecl-spirv` build, `DiscreteGpu(1)`): searched in 61.97 s,
    survivors 48,226,196,659, checked 1,385,012,571, no nice numbers, sampled check of slice 105641102 equal,
    recorded `canon`;
  - a third run found nothing claimable and ended with success; `midout_audit.py` passed (two fields, one canon
    each). These runs shared the machine with CPU test builds, so the times are not a benchmark.
- The mode's 22 tests (options, claim checks, the loop with stand-ins: the stop rule, the overlap, failures,
  panics, refusals, lost replies, telemetry trimming; and four end-to-end runs against the development server on
  127.0.0.1 with the CPU reference on bases 10 and 20) pass in the workspace tests, with `--features gpu`, and
  with `--features gpu,midout-fault`.
- `just lint` is clean, and clippy `-D warnings` with `nice_client/gpu,nice_client/midout-fault`;
  `cargo test --release` over the workspace passes 290 tests; `cargo test --release -p nice_client --features
  gpu` passes 47; `cargo test --release -p nice_common --features gpu --lib` passes 300 (72 ignored);
  `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`.
- Not run: a wgpu device other than the RTX 3060 under Vulkan (a 64-lane card), Metal, Windows.

### Not in this PR

The API's endpoints and tables (next pull requests; until then a real server answers 404), the client loop
against a local API, and base 65. Changelog: none yet (the source has one line per server change; the client
mode's user-visible line would be "Add the `midout` mode to the client, which searches middle-out fields of base
64 on a GPU (#NNN)." if the maintainer wants one). `detailed` and `niceonly` search as before.
