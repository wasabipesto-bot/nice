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
- **Fault tests through the group path** (`audit.rs`; list below).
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

<details><summary>The fault tests in <code>audit.rs</code></summary>

Every fault the accounts must see is loud, and a prefilter that drops too much (`F_PF_DROP`) is loud through the
sampled check. The split-plane faults run on the emulation build, and without a fault that build gives
production's counts. Also faults that reach only the field run (`F_PF_FIELD`) or the check's input
(`F_CHECK_N`), and a group counter that wraps (`F_CNT_WRAP`): only a survivor wrap must fail, and it does.
`audit.rs` also holds the coordinate partition tests and the CUDA audits of faults, key and group independence,
and group against single (tier (c); not run for this pull request).

</details>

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

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- Device tests on the RTX 3060 (run `p5d05`, on this branch; test binaries built with `cubecl-cuda,midout-box-tests` and `cubecl-spirv,midout-box-tests`). Each passes through CUDA and through Vulkan (time CUDA / Vulkan): `cubecl_midout_slice_part_equals_cpu`, `cubecl_midout_shared_parents_slice_part_equals_cpu`, `cubecl_midout_check_rebuilds_the_survivors`, `cubecl_midout_faults_are_loud` (126 s / 123 s for the four); `field_parent_sharing_is_exact_and_loud` (30 s / 29 s); `gpu_slices_equal_cpu` (41 s / 38 s); `field_only_defect_is_loud` (41 s / 41 s); `check_input_defect_is_loud` (43 s / 43 s); `transpose_bit_defect_is_loud` (12 s / 9 s); `counter_wrap_is_loud_for_survivors_only` (8 s / 5 s); `accounts_faults_are_loud` (19 s / 18 s); `field_485_equals_496_slice_by_slice` (222 s / 230 s); `group128_equals_group1_and_cpu` (1,364 s / 1,265 s). Three Vulkan test binaries (`field_only_defect_is_loud`, `check_input_defect_is_loud`, `accounts_faults_are_loud`) exited with status 139 after `test result: ok`: a crash at process exit that the Vulkan test binaries show on this machine in many runs, after every test has reported.
- CPU and lint (run `p5b05`, on this branch): `just lint` passes; `cargo test --release` (default members: `nice_client`, `nice_common`): 261 passed, 0 failed, 9 ignored in 6 binaries; `cargo test --release -p nice_common --features gpu --lib`: 294 passed, 0 failed, 70 ignored; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`; clippy `-D warnings` on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with `cubecl-spirv` is clean. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; on this branch both jobs passed (run 47060158129 on the fork, 2026-12-03).
- At 64 lanes, on an AMD RX 9070 XT (Mesa RADV 26.1.6, Vulkan through wgpu, SPIR-V; every log reports plane
  width 64), 2026-12-03. These runs were made with the series' final tree, not on this branch's commit; the tests
  are this branch's, and the final tree's copies differ only in two `GpuOptions` fields that the bench adds
  (`host_threads`, `device_tops`), set to device tops, this branch's only kind. Each passes, and each test binary
  exited 0: `gpu_slices_equal_cpu` on five slices (712012851, 270093339, 116403413, 0, 1073741823) without and
  with shared parents (42 s, 51 s); `field_parent_sharing_is_exact_and_loud` (15 s); `accounts_faults_are_loud`
  (6 s); `transpose_bit_defect_is_loud` (4 s); `check_input_defect_is_loud` (10 s); `field_only_defect_is_loud`
  (10 s); `counter_wrap_is_loud_for_survivors_only` (1 s); `cubecl_midout_check_rebuilds_the_survivors` (1 s);
  `group128_equals_group1_and_cpu` (374 s: 128 slices' counts and 8 lists equal to the CPU's, n for n). Every
  fault is loud with the same messages as this branch's Vulkan run on the RTX 3060 (`p5d05`), line for line with
  the digits masked. Not run there: `cubecl_midout_slice_part_equals_cpu`,
  `cubecl_midout_shared_parents_slice_part_equals_cpu`, `cubecl_midout_faults_are_loud`,
  `field_485_equals_496_slice_by_slice`.

### Not in this PR

Kernel lint steps; timing stops, part-field runs, host-made tops and the bench; the long audit sweeps and the
memory test. No user-visible change, so no changelog line. `detailed` and `niceonly` are untouched.
