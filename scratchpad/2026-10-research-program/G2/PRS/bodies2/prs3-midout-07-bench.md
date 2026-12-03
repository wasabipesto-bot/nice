## midout: the base-64 bench

Seventh of the middle-out series (stacked on the kernel lint). This pull request adds the `midout_bench` example
and the library parts that only a bench may use, behind the feature `midout-bench` (in no umbrella set). After
it, `midout::gpu` is complete for base 64.

### What it changes

- `common/examples/midout_bench.rs` (with `common/examples/support/args.rs`, the option reading): times whole
  base-64 fields on one device through the path a client takes (`search_field`: device tops, every account, and
  by default the sampled CPU check). Each field's wall time is reported in fs per admissible n. Local only: no
  API, no claims, no submissions. `--help` lists the options.
- Behind `midout-bench`, all returning results that are not a whole, checked field:
  - timing stops (`set_timing_stop`: queue the stages up to one and skip the accounts). `search_field` refuses a
    join with a stop set, and a tier-(b) test asserts it (`cubecl_midout_timing_stop_is_refused`, also built
    under `cfg(test)`);
  - part-field runs (`search_field_part`, `time_field_part`, `time_field`);
  - tops made on host threads (`GpuOptions::with_host_tops`): the field run's second arm, which queues each
    slice with tops certified on `host_threads` CPU threads instead of by the device, for comparing the two.
- Outside the benches and tests the stop stays at its default (every stage), so production launches what the
  previous pull requests launch.

### How it was tested

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060 and on an Apple M4 (macOS 27.2).

- Device tests on the RTX 3060 (run `p5d07`, on this branch; test binaries built with `cubecl-cuda,midout-box-tests` and `cubecl-spirv,midout-box-tests`): `cubecl_midout_slice_part_equals_cpu`, `cubecl_midout_shared_parents_slice_part_equals_cpu`, `cubecl_midout_check_rebuilds_the_survivors`, `cubecl_midout_faults_are_loud` and `cubecl_midout_timing_stop_is_refused` pass through CUDA (107 s for the five) and through Vulkan (115 s).
- `midout_bench` (run `p5e07`): clippy and release builds with `cubecl-cuda,midout-bench` and `cubecl-spirv,midout-bench`, `--help`; part field 77777 (128 slices) through CUDA, Vulkan, and `--host-tops` through CUDA. All five steps exit 0, and the three runs give the same counts: survivors 1,507,255,587, checked 43,284,600, no nice number, tops 30,589,955 (`--host-tops` tests 268,435,456 tops on the host where the device path tests 51,980,416). Times: 10.80 s CUDA, 10.32 s Vulkan, 17.66 s `--host-tops` (one run each, with CPU builds running on the same machine; not a benchmark).
- Metal: on the Apple M4 the first macOS step of the parity workflow, `cargo test --release --features cubecl -p nice_common -- --ignored --nocapture` (wgpu → Metal, WGSL) (run `p5m07` on the M4, macOS 27.2, on this branch): 47 passed, 0 failed in 5 binaries, 150 s after a 124 s build; device "Apple M4 (Metal, wgpu<wgsl>)". CubeCL's MSL compiler (`cubecl-metal`) was not run.
- CPU and lint (run `p5b07`, on this branch): `just lint` passes; `cargo test --release` (default members: `nice_client`, `nice_common`): 261 passed, 0 failed, 9 ignored in 6 binaries; `cargo test --release -p nice_common --features gpu --lib`: 294 passed, 0 failed, 72 ignored; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`; clippy `-D warnings` on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with `cubecl-spirv` is clean; clippy `-D warnings` on the examples with `cubecl,midout-bench` is clean. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; on this branch both jobs passed (run 47064194883 on the fork, 2026-12-03).
- At 64 lanes, on an AMD RX 9070 XT (Mesa RADV 26.1.6, Vulkan through wgpu, SPIR-V), 2026-12-03, built from the
  series' final tree, not from this branch's commit: `midout_bench` with the sampled CPU check, base-64 fields
  13107 and 131072 after a warm-up field, at `--group` 16, 128 and 256, two rounds, twelve processes, every one
  exit 0. Its times are in the client mode's description, beside the route's group size.
  `cubecl_midout_timing_stop_is_refused` was not run there.

### Not in this PR

The client's mode, its route and wire types, the development server and the server side; the wide bench. No user-visible change, so no changelog line. `detailed` and `niceonly` are untouched.
