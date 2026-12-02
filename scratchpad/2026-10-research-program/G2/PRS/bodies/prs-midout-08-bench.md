## midout: the base-64 bench

Eighth of the middle-out series (stacked on the kernel lint). This pull request adds the `midout_bench` example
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
  - tops made on host threads (`GpuOptions::with_host_tops`).
- Outside the benches and tests the stop stays at its default (every stage), so production launches what the
  previous pull requests launch.

### How it was tested

All on one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- `midout_bench` passes clippy `-D warnings` and builds (release) with `cubecl-cuda,midout-bench` and with
  `cubecl-spirv,midout-bench`, and `--help` runs.
- One part field (`--fields 77777 --slices 128`) passed through CUDA and through Vulkan (SPIR-V), with equal
  results: survivors 1,507,255,587, checked 43,284,600, no nice numbers, accounts and sampled check passing.
  These runs shared the card with other tests, so their times are not quoted. The fs per admissible n the bench
  prints for a part field divides by the whole field's n.
- `cubecl_midout_timing_stop_is_refused` (tier b) passed on the RTX 3060 through CUDA and through Vulkan: a join
  with timing stop 2 is refused by `search_field` before any work.
- CPU and lint:
  - `just lint` is clean;
  - `cargo test --release` over the workspace passes 261 tests;
  - `cargo test --release -p nice_common --features gpu --lib` passes 294 tests (72 ignored);
  - clippy `-D warnings` is clean on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with
    `cubecl-spirv`;
  - `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`.

  The test builds ran with LTO off.
- Not run: lavapipe, Metal.

### Not in this PR

The client's mode, its route and wire types, the development server, and the server side follow. The wide bench
comes with base 65. No user-visible change, so no changelog line. `detailed` and `niceonly` are untouched.
