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

⟨FILL from this round's runs only (logs on eventeo `~/research/prs3/runs/<tag>/`), commit `c6449451`. Then delete this line.⟩

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060 and on an Apple M4 (macOS 27.2).

- Device tests on the RTX 3060 through CUDA and through Vulkan (run `p3d07`): ⟨each test, result, time⟩.
- `midout_bench` (run `p3e07`): clippy and release builds with `cubecl-cuda,midout-bench` and `cubecl-spirv,midout-bench`, `--help`; part field 77777 (128 slices) through CUDA, Vulkan, and `--host-tops` through CUDA: ⟨counts, times⟩.
- Metal: on the Apple M4 the first macOS step of the parity workflow, `cargo test --release --features cubecl -p nice_common -- --ignored --nocapture` (wgpu → Metal, WGSL) (run `p3m07` on the M4): ⟨passed/failed/ignored, time⟩. CubeCL's MSL compiler (`cubecl-metal`) was not run.
- CPU and lint (run `p3b07`, commit `c6449451`): `just lint` passes; `cargo test --release` (default members: `nice_client`, `nice_common`): 261 passed, 0 failed, 9 ignored in 6 binaries; `cargo test --release -p nice_common --features gpu --lib`: 294 passed, 0 failed, 72 ignored; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`; clippy `-D warnings` on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with `cubecl-spirv` is clean; clippy `-D warnings` on the examples with `cubecl,midout-bench` is clean. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; it has not run on this branch yet (it runs when the branch is pushed).
- Not yet run at 64 lanes.

### Not in this PR

The client's mode, its route and wire types, the development server and the server side; the wide bench. No user-visible change, so no changelog line. `detailed` and `niceonly` are untouched.
