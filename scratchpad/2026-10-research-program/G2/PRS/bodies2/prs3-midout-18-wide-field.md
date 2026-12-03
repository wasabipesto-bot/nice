## midout: wide fields, and base 65 in the client

Eighteenth of the middle-out series (stacked on the wide kernels' WGSL lint). This pull request runs whole
fields on the wide path and checks them with the sampled CPU check, shares the parents' pass inside a field, and
lets the client's `midout` mode search base 65.

### What it changes

- **Fields** (`gpu_wide::search_field_wide`, `WideOptions`):
  - The field's key comes from its first slice.
  - The slices are queued in groups of up to 256 (the route uses 128), with one synchronisation per group.
  - Every account of every slice is checked, and the slices the device reports done must be the slices queued.
  - The group's per-unit counters are summed into the field's counts. `group_counters`, `F_CNT_WRAP`: a counter
    can wrap, and only a wrap of the survivors word reaches an account. The test checks that it is loud.
- **Shared parents inside a field** (`set_parent_sharing`, on by default). The field's slices take at most
  `ANC_LISTS` values of their digits [f0, k − 2). In that case the roots whose depth-(k − 2) ancestor is valid
  are listed once per value at the field's start (`wanc_kernel`, `build_anc`, `anc_for`; at most `ANC_LISTS`
  lists of `anc_cap` roots, a longer list an error). Each slice's `whist` then runs over its list instead of
  every root. The sharing is exact by containment, as on the base-64 path. It has its own account and fault
  bits (`F_SKIP_ANC`, `F_ANC_SPLIT`, `F_ANC_DROP`), and the slice tests run with and without it
  (`MIDOUT_WIDE_SHARE=1`).
- Two more fault bits reach only the field run's slices (`F_PF_FIELD`) or the check's input (`F_CHECK_N`).
- **The sampled CPU check**, as on the base-64 path (`wide_cpu_slice`, `wide_sample_compare`).
  - One random slice is recomputed by the CPU reference with `u128` masks, on host threads, while the card works.
    The field run's survivors and checked for that slice must equal the CPU's.
  - At the end that slice runs again alone on the device. Its check runs in probe mode, and each entry's
    distinct digits must equal the host's.
- **Base 65 in the client.**
  - `route::FieldJoin` gets a `Wide` arm for base 65. Bases 66–70 stay refused: the path computes them, but only
    base 65 has been run end to end.
  - `coord::CLIENT_BASES` becomes `[64, 65]`. The tests that asserted a base-65 claim refused (the client's
    `claims_are_checked_before_work`, `coord`'s `client_bases`) now assert it accepted, with its own quantum and
    padded count, under both coordinates. `coord.rs`'s docs say that clients search base 65 and that bases
    68–70 have a coordinate only for the wide path's measurements.
  - `set_test_fault` maps each fault name to both paths.
  - The client's claim checks gain their base-65 cases.
  - README and `--help` say "bases 64 and 65".
  - In the operator's notes, which appear both in `midout::OPERATOR_NOTES` and the migration's header, base 64
    is inserted first, then 65. A test keeps the two copies equal.

### How it was tested

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- Device tests on the RTX 3060 (run `p3d18b`, on the same `common/` as this branch; test binaries built with `cubecl-cuda,midout-box-tests` and `cubecl-spirv,midout-box-tests`), each passing through CUDA and through Vulkan (time CUDA / Vulkan): the nine `cubecl_midout_` tests (108 s / 105 s); `wide_faults_are_loud` (35 s / 36 s); `wide_field_parent_sharing_is_exact_and_loud` (102 s / 100 s); `wide_slices_equal_cpu` (126 s / 125 s); `wide_field_only_defect_is_loud` (98 s / 99 s); `wide_check_input_defect_is_loud` (99 s / 99 s); `wide_transpose_bit_defect_is_loud` (14 s / 12 s); `wide_counter_wrap_is_loud_for_survivors_only` (8 s / 8 s); `wide_field_485_equals_496_slice_by_slice` (17 s / 15 s); `wide_whole_small_bases_vs_brute_force` (1,954 s / 2,480 s); `wide_sampled_rerun_with_clipping_equals_cpu` (186 s / 228 s). The Vulkan binary of `wide_check_input_defect_is_loud` exited with status 139 after `test result: ok`: a crash at process exit that the Vulkan test binaries show on this machine in many runs, after every test has reported.
- The real client against the real API (run `p6r18`, on this branch), all on 127.0.0.1: PostgreSQL 17 from this
  branch's `schema/schema.sql` (no error); base 65 inserted by the insertion script (274,625 fields, 100 chunks); a
  second insertion refused (exit 1); `nice_api` started; `nice_client midout` once through CUDA and once through
  Vulkan, one claimed field each. CUDA: field t 0, 102.00 s, survivors 69,504,455,263, checked 2,219,452,781;
  Vulkan: field t 1, 96.01 s, survivors 69,609,136,709, checked 2,222,831,066; 4,225 slices and no nice number
  each; both recorded as canon, both clients exited 0. Then `nice_jobs` (exit 0): one middle-out chunk updated, 0
  disagreeing checks, 0 submissions with nice numbers, 0 searched fields without their canon.
- Apple Metal (runs `p6c18`, `p6a18`): on an Apple M4 (macOS 27.2), `nice_client` built on this branch with
  `--features cubecl` (wgpu, WGSL → Metal; 134 s), one run of `nice_client midout --gpu-backend cubecl` against
  this branch's `nice_api` on the Linux machine (its own PostgreSQL 17 from this branch's `schema/schema.sql`,
  base 65 inserted by this branch's script: 274,625 fields, 100 chunks; a second insertion refused), through ssh
  forwards bound to loopback at every end. Base-65 field 1 (t 0): 310.25 s, survivors 69,504,455,263, checked
  2,219,452,781, 4,225 slices, no nice number; recorded as canon (the first reply did not arrive within the
  client's timeout; its retry was answered "already recorded", one submission on the server, as designed). Its counts equal those of
  the RTX 3060's CUDA run of the same field (p6r18). The device tests on Metal: run `p3m20c` at the last branch of the series.
- CPU and lint (run `p6b18`, on this branch): `just lint` passes; `cargo test --release` (default members: `nice_client`, `nice_common`): 306 passed, 0 failed, 9 ignored in 8 binaries; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`. `cargo test --release -p nice_client --features gpu,midout-fault`: 50 passed, 0 failed. On the same `common/` as this branch (run `p3b18`): `cargo test --release -p nice_common --features gpu --lib`: 314 passed, 0 failed, 77 ignored; clippy `-D warnings` on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with `cubecl-spirv` is clean. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; on this branch both jobs passed (run 47074882445 on the fork, 2026-12-03; the Metal job on its second attempt, the first never got a macOS runner).
- At 64 lanes, on an AMD RX 9070 XT (Mesa RADV 26.1.6, Vulkan through wgpu, SPIR-V; every log reports plane
  width 64), 2026-12-03, with the series' final tree, not this branch's commit (these tests are this branch's,
  unchanged there). Each passes, and each test binary exited 0: `wide_slices_equal_cpu` with shared parents
  (`MIDOUT_WIDE_SHARE=1`, 37 s); `wide_faults_are_loud` (13 s); `wide_field_parent_sharing_is_exact_and_loud`
  (41 s); `wide_transpose_bit_defect_is_loud` (4 s); `wide_check_input_defect_is_loud` (28 s);
  `wide_field_only_defect_is_loud` (27 s); `wide_counter_wrap_is_loud_for_survivors_only` (3 s);
  `cubecl_midout_wide_b10_sampled_nice_reported_once` (1 s); `wide_sampled_rerun_with_clipping_equals_cpu` (61 s).
  Every fault is loud with the same messages as on the RTX 3060 through Vulkan, line for line with the digits
  masked. Not run there: `wide_field_485_equals_496_slice_by_slice`, `wide_whole_small_bases_vs_brute_force`, the
  real client at base 65. A whole base-65 field at 64 lanes is in the next description.

### Not in this PR

The wide bench (`midout_wide_bench`, `time_field_wide`). No server code changes here. Because `CLIENT_BASES` now
includes 65, `insert_midout_fields.rs` accepts base 65 without `--any-coordinate` (run above).

Changelog: "Search base 65 in the `midout` mode (#NNN)." `detailed` and `niceonly` are untouched.
