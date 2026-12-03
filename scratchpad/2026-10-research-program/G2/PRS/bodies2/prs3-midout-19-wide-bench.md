## midout: the wide bench

Nineteenth of the middle-out series (stacked on wide fields). This pull request adds `midout_wide_bench`, an example of
`nice_common` behind the feature `midout-bench`. It times whole fields on the wide path on one device, with no
server.

### What it changes

- **`common/examples/midout_wide_bench.rs`** (new) and its `[[example]]` entry.
  - Bases 64–70, any known coordinate (`--digits`), and the join's settings: `--group`, `--classes`,
    `--maxpop`, `--ninst`, `--no-share-parents` and `--pf-digits`.
  - With `--narrow` (base 64 only), each field also runs through the 64-bit path, alternating, in the same
    process.
  - Output: one line per field with its wall time in fs per admissible n and its counters.
  - The sampled CPU check is off unless `--cpu-check` is given.
  - `MIDOUT_STOP` (environment, this bench only) times the stages up to a stop. It uses the library's
    `WideJoin::stop_set` and `time_field_wide`, which this pull request adds; `search_field_wide` still refuses a
    join with a stop.
- **Docs.** `support/args.rs`, `midout_bench.rs`, `midout/mod.rs` and the README name the new example.

### How it was tested

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- Device tests on the RTX 3060 (run `p3d19`, on the same `common/` as this branch; test binaries built with `cubecl-cuda,midout-box-tests` and `cubecl-spirv,midout-box-tests`): the nine `cubecl_midout_` tests pass through CUDA (109 s) and through Vulkan (105 s).
- `midout_wide_bench` (run `p3e19`, on the same `common/` as this branch): clippy and builds; base-65 field 13731 with `--cpu-check` through CUDA and Vulkan, `MIDOUT_STOP=3`, `--base 64 --fields 77777 --narrow` (both paths, same field), `--pf-digits`. Every step exits 0 (clippy `-D warnings` and release builds of `midout_wide_bench` and `midout_bench` with `cubecl-cuda,midout-bench` and `cubecl-spirv,midout-bench`, `--help`). Base-65 field 13731 (4,225 slices) with `--cpu-check`: CUDA 100.15 s, Vulkan 95.73 s, both survivors 69,600,528,738, checked 2,222,514,230, no nice number, and the sampled slice equal to the CPU's (slices 964826315 and 768469420). The same field with `--pf-digits` through CUDA: 103.50 s, the same counts. `MIDOUT_STOP=3` through CUDA: the stages up to stop 3 of that field in 77.98 s. `--base 64 --fields 77777 --narrow` through CUDA: the field through the wide path (65.90 s) and through the 64-bit path (62.39 s), both survivors 48,216,914,309, checked 1,384,731,444. One run each, with other jobs using the CPU; not a benchmark.
- CPU and lint (run `p6b19`, on this branch): `just lint` passes; `cargo test --release` (default members: `nice_client`, `nice_common`): 306 passed, 0 failed, 9 ignored in 8 binaries; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`. On the same `common/` as this branch (run `p3b19`): `cargo test --release -p nice_common --features gpu --lib`: 314 passed, 0 failed, 77 ignored; clippy `-D warnings` on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with `cubecl-spirv` is clean; clippy `-D warnings` on the examples with `cubecl,midout-bench` is clean. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; on this branch the lavapipe job passed (run 47074911559 on the fork, 2026-12-03) and the Metal job never got a macOS runner in two attempts; the same device tests passed on Metal on the next branch of the series (run 47082509332).
- At 64 lanes, on an AMD RX 9070 XT (Mesa RADV 26.1.6, Vulkan through wgpu, SPIR-V), 2026-12-03, built from the
  series' final tree, not from this branch's commit: `midout_wide_bench --base 65 --fields 13731,77777
  --cpu-check`, exit 0. Field 77777 (4,225 slices) in 32.07 s, 2.029 fs per admissible n, at 2,906 MHz and 304 W:
  survivors 69,601,522,205, checked 2,222,575,676, no nice number, equal to the RTX 3060's; the sampled slice
  equal to the CPU's, and the host never waited for it. The first field, 13731, took 33.10 s.

### Not in this PR

The long audit sweeps and the memory tests (test-only, behind `midout-box-tests`). No user-visible change in the client, so no changelog line. `detailed` and
`niceonly` are untouched.
