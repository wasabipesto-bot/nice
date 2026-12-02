## midout: wide fields, and base 65 in the client

Seventeenth of the middle-out series (stacked on the wide path's single slice). This pull request runs whole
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
  - `coord::CLIENT_BASES` becomes `[64, 65]`.
  - `set_test_fault` maps each fault name to both paths.
  - The client's claim checks gain their base-65 cases.
  - README and `--help` say "bases 64 and 65".
  - In the operator's notes, which appear both in `midout::OPERATOR_NOTES` and the migration's header, base 64
    is inserted first, then 65. A test keeps the two copies equal.

### How it was tested

All on one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060 at plane width 32.

**PENDING — confirm every device and real-client line against `runs/v2d17`, `v2d17s`, `v2r17` (on `348ef3ef`, a
tree that differs from this commit's only in `common/src/db_util/midout.rs` and an attribute in
`common/examples/support/args.rs`, neither compiled into the device tests or the client) and the ⟨…⟩ values
against `runs/v3b17`, `v3c17` before this body is used. The table's times and sampled slices below are the
earlier run's and must be replaced by `v2r17`'s.**

- **The real client** (release, LTO off) against the development server on 127.0.0.1. Two base-65 fields under
  `(4, 8, 5)`, t = 13731 and 13732, 4,225 slices each, both on the wide path with group 128.

  | runtime | field | time | sampled check | survivors | checked |
  |---|---|---|---|---|---|
  | CUDA | t = 13731 | 98.4 s | slice 1071930054, CPU 37.4 s, equal | 69,600,528,738 | 2,222,514,230 |
  | Vulkan (SPIR-V) | t = 13732 | 91.0 s | slice 232950767, CPU 32.4 s, equal | 69,615,174,526 | 2,223,031,147 |

  Both submissions were accepted as canon. A third run found nothing to claim and exited with success. The
  server's audit was OK: every field searched, one canon each, no nice numbers.
- **Device tests**, through CUDA and through Vulkan, all passing:
  - Tier (b):
    - `cubecl_midout_wide_b40_faults_are_loud`.
    - `cubecl_midout_wide_b10_sampled_nice_reported_once`: 69 found once, in field 9, with and without the
      sampled check.
    - `cubecl_midout_wide_timing_stop_is_refused`.
    - `cubecl_midout_wide_b40_slice_equals_cpu`.
  - Tier (c), `wide_faults_are_loud`, base 65, slice 717171717:
    - Loud through the accounts: `F_SKIP_TOPS`, `F_DROP_PROBE`, `F_DROP_PARENT`, `F_T5_SPLIT`, `F_EXP_SPLIT`
      and `F_SLAB_SPLIT`.
    - `F_BAD_PARENT` and `F_PF_DROP` pass the accounts, and the sampled check catches both.
    - With no fault, the emulation build's sampled slice equals the CPU's.
  - Tier (c), `wide_slices_equal_cpu` with `MIDOUT_WIDE_SHARE=1`: base-65 slice 717171717, the parents from a
    list of 2,276,934 of the 10,892,331 roots, equal to the CPU reference n for n.
  - Tier (c), `wide_field_parent_sharing_is_exact_and_loud`: 130 slices of base-65 `(4, 8, 5)` field 77777, 65
    shared lists holding 20.9 % of the 10,892,331 roots each.
    - Equal slice by slice with and without sharing: survivors 2,140,313,671, checked 68,333,436.
    - Loud: `F_SKIP_ANC`, `F_ANC_SPLIT` and the account faults. `F_ANC_DROP` is caught by the sampled check.
- **CPU and lint:**
  - `just lint` is clean;
  - `cargo test --release` (default members: `nice_client`, `nice_common`) passes ⟨v3b17⟩ tests;
  - `cargo test --release -p nice_common --features gpu --lib` passes ⟨v3b17⟩ tests;
  - clippy `-D warnings` is clean on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with
    `cubecl-spirv`;
  - `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`.

  These builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the tier-(b) tests on lavapipe (WGSL and SPIR-V) and on Metal; it
  has not run on this branch yet.
- **Not run:** the longer box tests (`wide_group128_equals_group1_and_cpu`,
  `wide_field_485_equals_496_slice_by_slice`, the remaining defect tests). Not yet run at 64 lanes.

  What a wgpu device should expect: the Vulkan row's counts (its times are this card's). A device of another
  width compiles the same kernels for its width.

### Not in this PR

The wide bench (`midout_wide_bench`, `time_field_wide`). No server code changes here. Because `CLIENT_BASES` now
includes 65, `insert_midout_fields.rs` accepts base 65 without `--any-coordinate`; that was not run against a
database for this pull request.

Changelog: "Search base 65 in the `midout` mode (#NNN)." `detailed` and `niceonly` are untouched.
