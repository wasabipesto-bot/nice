## midout: base 64 on the device, whole fields, parents shared across digit 8

Fifth of the middle-out series (stacked on one slice). This pull request runs whole base-64 fields on the device
(`midout::gpu::search_field`), checks them with the sampled CPU check, shares each slice's parent pass across
digit 8 inside a field, and adds the fault tests that go through the group path.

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
  only a survivor wrap must fail, and it does. `audit.rs` also holds the coordinate partition tests and the
  CUDA audits of faults, key and group independence, and group against single (tier (c); not run for this
  pull request).
- **Parents shared across digit 8.** A field of the `(4, 8, 5)` coordinate holds 4,096 slices, 64 for each of its
  64 values of digits 4–7. At the field's start, `anc8_kernel` lists, for each value, the depth-4 roots whose
  depth-8 ancestor has 16 distinct digits 0–7 of r² and r³ (one synchronisation). Each slice's `hist2` then runs
  over its value's list (`anc_for`) instead of all 9,298,544 roots. The sharing is exact by containment: digits
  0–7 of r² and r³ depend only on r mod 2^48, so every root whose depth-9 parent passes for some digit 8 is in
  the list. It is on by default (`set_parent_sharing`); fields whose slices do not repeat their digits 4–7, or
  that would need more than 64 lists, run unshared. `anc8` has its own account (cubes done, roots examined,
  roots certified against the list's length, plane errors), checked when the lists are built. Each list has a
  fixed capacity of 3,400,000 roots, and a longer list is an error; the 64 lists take about 870 MB of card
  memory, allocated on first use. Two more fault bits: `F_SKIP_ANC` (the pass not launched) and `F_ANC_SPLIT`
  (certified roots outside lane 0 lost from the plane's ballot; split-plane emulation).

### What sharing is for, and what it was measured to give

Without sharing, each of a field's 4,096 slices tests all 9.30 M depth-4 roots for its parents, although 64
slices in a row ask the same question of digits 0–7. Sharing does that work once per value of digits 4–7.
Measured on one RTX 3080 (240 W cap, a rented machine), at base 64 only, in one session: the parent stage fell
from 0.728 to 0.525 ms per slice (−28 %, the 64 list builds included), the whole slice from 7.766 to 7.568 ms
(−2.5 %), and ten fields with the sampled CPU check from 1.6706 to 1.6189 fs per admissible n (−3.1 %), with the
same survivors and checked field for field. That is a small change on one card, not a speed-up to rely on; it is
here because it removes repeated work from the parent stage at the cost of the lists' memory, and because its
account and fault tests are part of this path's checks. It has not been measured on the RTX 3060.

### How it was tested

All on one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060, through CUDA and through Vulkan (SPIR-V).

**PENDING — every device line below is the expected result and must be confirmed against `runs/v2d05b` on
eventeo before this body is used.**

- Device, tier (b), `cubecl_midout_*` (4 tests, including `cubecl_midout_shared_parents_slice_part_equals_cpu`),
  all passing on both runtimes. The new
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
  - `field_parent_sharing_is_exact_and_loud`: 128 slices of `(4, 8, 5)` field 77777. 64 depth-8 lists hold
    121,087,480 roots in all (20.3 % of 9,298,544 per list). The field is equal slice by slice with and without
    sharing (survivors 1,507,255,587, checked 43,284,600), and the emulation build without a fault is equal to
    production's. `F_SKIP_ANC`, `F_ANC_SPLIT`, `F_SKIP_MAIN`, `F_SKIP_TOPS`, `F_DROP_PROBE` and
    `F_DROP_PARENT` are each loud with sharing on.
  - `gpu_slices_equal_cpu` (slice 712012851 whole, unshared).
  - `group128_equals_group1_and_cpu` (⟨v2d05b: CUDA s⟩ through CUDA, ⟨v2d05b: Vulkan s⟩ through Vulkan). Field t 32574, slices
    3968–4095. One group of 128 equals the sum of 128 groups of one. Each of the 128 slices' survivors and
    checked equal the CPU reference's, and the first 8 slices run alone equal the CPU's n for n.
- Some Vulkan test processes exit with a segfault (code 139) after printing `test result: ok`. This is a known
  crash of the Vulkan test binary at exit on this machine, not a test failure.
- CPU and lint:
  - `just lint` is clean;
  - `cargo test --release` (default members: `nice_client`, `nice_common`) passes ⟨v2b05b: test⟩ tests;
  - `cargo test --release -p nice_common --features gpu --lib` passes ⟨v2b05b: gputest⟩ tests;
  - clippy `-D warnings` is clean on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with
    `cubecl-spirv`;
  - `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`.

  The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored tier-(b) tests on lavapipe (WGSL and SPIR-V) and on
  Metal; it has not run on this branch yet. Tier (c) needs `midout-box-tests`, which no CI job builds or lints.
- Not yet run at 64 lanes. All of the above ran at plane width 32. **A request to the maintainer:** could
  `group128_equals_group1_and_cpu` and `field_parent_sharing_is_exact_and_loud` be run on the RX 9070 XT
  (64-lane subgroups, Vulkan)? `cargo test --release -p nice_common --features cubecl-spirv,midout-box-tests
  --lib -- --ignored --test-threads 1 group128_equals_group1_and_cpu field_parent_sharing_is_exact_and_loud`

### Not in this PR

Kernel lint steps; timing stops, part-field runs, host-made tops and the bench; the long audit sweeps and the
memory test. No user-visible change, so no changelog line. `detailed` and `niceonly` are untouched.
