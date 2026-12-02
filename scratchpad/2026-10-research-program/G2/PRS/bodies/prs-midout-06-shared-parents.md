## midout: share the parents' root pass across digit 8

Sixth of the middle-out series (stacked on whole fields). This pull request lists the roots valid to depth 8 once
per value of digits 4–7 inside a field, so that each slice's parent pass runs over that list instead of every
depth-4 root.

### What it changes

A field of the `(4, 8, 5)` coordinate holds 4,096 slices, 64 for each of its 64 values of digits 4–7. At the
field's start, `anc8_kernel` lists, for each value, the depth-4 roots whose depth-8 ancestor has 16 distinct
digits 0–7 of r² and r³. This takes one synchronisation. Each slice's `hist2` then runs over its value's list
(`anc_for`) instead of all 9,298,544 roots.

The sharing is exact by containment. Digits 0–7 of r² and r³ depend only on r mod 2^48, so every root whose
depth-9 parent passes for some digit 8 is in the list. Sharing is on by default (`set_parent_sharing`). Fields
whose slices do not repeat their digits 4–7, or that would need more than 64 lists, run unshared.

`anc8` has its own account: cubes done, roots examined, roots certified against the list's length, and plane
errors. The account is checked when the lists are built. Each list has a fixed capacity (3,400,000 roots), and a
longer list is an error. There are two new fault bits: `F_SKIP_ANC` (the pass not launched) and `F_ANC_SPLIT`
(certified roots outside lane 0 lost from the plane's ballot; split-plane emulation).

### How it was tested

All on one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060, through CUDA and through Vulkan (SPIR-V).

- Device, tier (b), `cubecl_midout_*` (4 tests, including the new
  `cubecl_midout_shared_parents_slice_part_equals_cpu`), all passing on both runtimes.
- Device, tier (c), all passing on both runtimes:
  - `field_parent_sharing_is_exact_and_loud`: 128 slices of `(4, 8, 5)` field 77777. 64 depth-8 lists hold
    121,087,480 roots in all (20.3 % of 9,298,544 per list). The field is equal slice by slice with and without
    sharing (survivors 1,507,255,587, checked 43,284,600), and the emulation build without a fault is equal to
    production's. `F_SKIP_ANC`, `F_ANC_SPLIT`, `F_SKIP_MAIN`, `F_SKIP_TOPS`, `F_DROP_PROBE` and
    `F_DROP_PARENT` are each loud with sharing on.
  - `gpu_slices_equal_cpu` (slice 712012851 whole, unshared).
- One Vulkan process exited with a segfault (code 139) after printing `test result: ok`. This is a known crash of
  the Vulkan test binary at exit on this machine, not a test failure.
- CPU and lint:
  - `just lint` is clean;
  - `cargo test --release` over the workspace passes 261 tests;
  - `cargo test --release -p nice_common --features gpu --lib` passes 294 tests (70 ignored);
  - clippy `-D warnings` is clean on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with
    `cubecl-spirv`;
  - `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`.

  The test builds ran with LTO off.
- The gain from sharing (−3.1 % per `(4, 8, 5)` field) was measured on an RTX 3080, not here. Not run: lavapipe,
  Metal, a 64-lane device.

### Not in this PR

The kernel lint (next pull request); timing stops and the bench. No user-visible change, so no changelog line.
`detailed` and `niceonly` are untouched.
