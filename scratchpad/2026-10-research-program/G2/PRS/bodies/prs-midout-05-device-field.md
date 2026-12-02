## midout: base 64 on the device, whole fields

Fifth of the middle-out series (stacked on one slice). This pull request runs whole base-64 fields on the device
(`midout::gpu::search_field`), checks them with the sampled CPU check, and adds the fault tests that go through
the group path. Later pull requests add parents shared across digit 8, the kernel lint, and the bench.

### What it changes

- **Groups of slices.** `search_field` queues a field's slices with device tops (`queue_dev`) in groups of
  `GpuOptions::group` slices, with one synchronisation per group. When a group ends, `finish_group` reads every
  small buffer in one read, checks each slice's account, and sums the group's per-unit counters into the field's
  counts. The slices the device reports done must be the slices queued. Every nice number the device reports is
  checked to be nice and in the field.
- **The sampled CPU check** (`GpuOptions::cpu_check`). One random slice of the field is recomputed by the CPU
  reference on host threads while the card works (`sample_threads`: the CPUs less one, at most 4). The field
  run's survivors and checked for that slice must equal the CPU's. At the end the slice runs again alone on the
  device, with production's check in its probe and gated modes (`run_slice_dev_with`), and its list must equal
  the CPU's n for n. This is the only check that sees a kernel computing wrongly; the accounts see only work that
  did not run.
- **Fault tests through the group path** (`audit.rs`): every fault the accounts must see is loud, and a
  prefilter that drops too much (`F_PF_DROP`) is loud through the sampled check. The split-plane faults run on
  the emulation build, and without a fault that build gives production's counts. Also faults that reach only the
  field run (`F_PF_FIELD`) or the check's input (`F_CHECK_N`), and a group counter that wraps (`F_CNT_WRAP`):
  only a survivor wrap must fail, and it does.

### How it was tested

All on one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060, through CUDA and through Vulkan (SPIR-V).

- Device, tier (b), `cubecl_midout_*` (3 tests), all passing on both runtimes. The new
  `cubecl_midout_faults_are_loud` runs slice 502136830 at 4 classes per batch. The clean run passes its accounts
  (survivors 11,756,699, checked 338,191), and the emulation build without a fault gives the same counts.
  `F_SKIP_MAIN`, `F_SKIP_TOPS`, `F_DROP_PROBE`, `F_DROP_PARENT`, `F_EXP_SPLIT` and `F_SLAB_SPLIT` are each loud
  through the accounts. `F_PF_DROP` passes the accounts and is loud through the sampled check: checked 337,845
  against the CPU's 338,191.
- Device, tier (c), all passing on both runtimes:
  - `field_only_defect_is_loud`;
  - `check_input_defect_is_loud`;
  - `transpose_bit_defect_is_loud`;
  - `counter_wrap_is_loud_for_survivors_only`;
  - `accounts_faults_are_loud`;
  - `field_485_equals_496_slice_by_slice`: field t 77777 of the (4, 8, 5) coordinate, 4,096 slices, survivors
    48,216,914,309 and checked 1,384,731,444, slice by slice equal to the (4, 9, 6) fields that hold them. The
    production path (group 16, sampled check on) gives the same totals.
  - `group128_equals_group1_and_cpu` (1,357 s through CUDA, 1,270 s through Vulkan). Field t 32574, slices
    3968–4095. One group of 128 equals the sum of 128 groups of one. Each of the 128 slices' survivors and
    checked equal the CPU reference's, and the first 8 slices run alone equal the CPU's n for n.
- Some Vulkan test processes exit with a segfault (code 139) after printing `test result: ok`. This is a known
  crash of the Vulkan test binary at exit on this machine, not a test failure.
- CPU and lint:
  - `just lint` is clean;
  - `cargo test --release` over the workspace passes 261 tests;
  - `cargo test --release -p nice_common --features gpu --lib` passes 294 tests (69 ignored);
  - clippy `-D warnings` is clean on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with
    `cubecl-spirv`;
  - `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`.

  The test builds ran with LTO off.
- Not run: lavapipe, Metal, and a 64-lane device. All of the above ran at plane width 32.

### Not in this PR

Parents shared across digit 8 (next pull request); kernel lint steps; timing stops, part-field runs, host-made
tops and the bench. The host-tops arm of the field run is reachable only from the bench's option. No
user-visible change, so no changelog line. `detailed` and `niceonly` are untouched.
