## midout: base 64 on the device, one slice

Fourth of the middle-out series (stacked on the device tops). This pull request completes one slice on the
base-64 device path: after its tops, the parents, the main kernel, the expansion and production's full check,
with an account for every stage.

### What it changes

All kernels of a slice run on one stream with no synchronisation; the host reads the counters once at the end.

- **Parents** (`prep`: `hist2`, `scan16`, `scatter3`, `hsort`): each depth-4 root's parent in the slice,
  counted by (class, key bucket) and listed, then scattered into bucket order and sorted by r4, the CPU
  reference's order.
- **Main kernel** (`g2_kernel`, per batch of classes): for each job (class, unit), every pair (top, child) of
  a chunk as one 64-bit word, with the common-mask skip; records go to plane-private slabs.
- **Expansion** (`expand_kernel`): the survivor bits into production's survivor-list layout, keeping those that
  pass the middle-digit prefilter. The prefilter runs in 32-bit limbs, or 24-bit limbs where the runtime's
  64-bit arithmetic is emulated (`PrefilterForm::for_runtime`).
- **Check**: production's `cubecl_join::check_kernel`, unchanged (`CHECK_CUBES` and `RAN_WORDS` become
  `pub(crate)` so this path launches it with production's grid and reads its `ran` words).
- **Done**: a per-slice done word and the group's slice count.

Every stage adds to the slice's account (`A_*`, listed in the module docs), and `check_slice` compares each word
with what the host queued. Two conservation laws tie the stages together: the children the main kernel saw equal
the children `scatter3` listed, and the survivor bits the expansion read equal the bits the main kernel wrote.
The kernels keep per-lane counts, so a plane that splits after a branch shows up in the accounts.

The kernels read a fault word (`F_*`; zero in production) through which a test can inject a failure that an
account must catch. No test in this pull request sets one: the fault tests need whole fields and the sampled
CPU check, which are not here. The split-plane faults are compiled into the kernels only when asked for
(`set_split_emulation`); production's kernels are the same source with those blocks compiled out.

`run_tops_dev`, `check_tops` and their test from the previous pull request are removed. The slice tests assert
the same thing on every slice they run: device tops equal to host tops.

### How it was tested

**PENDING — the device lines are `runs/v2d04` (on `3db02810`, which differs from this commit only by a
duplicated `#[cfg(test)]` line, removed here); the clippy line and the ⟨…⟩ values must come from `runs/v3b04`,
`runs/v3c04` on eventeo (ref `wip/prs2v3-04`) before this body is used.**

All on one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- Device, tier (b), through CUDA and through Vulkan (SPIR-V), all passing:
  - `cubecl_midout_slice_part_equals_cpu`: slice 712012851, first batch of 4 classes, with each prefilter form.
    Device tops equal the host's (238,813). The device's prefilter survivors equal the CPU reference's n for n
    (21,438).
  - `cubecl_midout_check_rebuilds_the_survivors`: class 0 of slice 712012851, 5,413 survivors, all 5,413
    rebuilt by the check.
- Device, tier (c), `gpu_slices_equal_cpu`: the whole slice 712012851 (63 classes, one batch), passing through
  CUDA (32-bit prefilter) and Vulkan (24-bit prefilter). Children 33,705,647, chunks 528,635, flat
  250,486,772, kept 123,163,397, survivors 11,768,560 and checked 337,904 all equal the CPU reference, and the
  337,904 checked n are equal n for n. On this card the whole slice took about 40 s through each runtime,
  including the CPU reference.
- The Vulkan test processes exit with a segfault (code 139) after printing `test result: ok`. This is a known
  crash of the Vulkan test binary at exit on this machine, not a test failure.
- CPU and lint:
  - `just lint` is clean;
  - `cargo test --release` (default members: `nice_client`, `nice_common`) passes ⟨v3b04: test⟩ tests;
  - `cargo test --release -p nice_common --features gpu --lib` passes ⟨v3b04: gputest⟩ tests;
  - clippy `-D warnings` is clean on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with
    `cubecl-spirv`;
  - `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`.

  The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe (WGSL and SPIR-V) and on
  Metal: here `cubecl_midout_slice_part_equals_cpu` and `cubecl_midout_check_rebuilds_the_survivors`
  (`gpu_slices_equal_cpu` needs minutes of CPU and is tier (c)). It has not run on this branch yet.
- Not yet run at 64 lanes. All of the above ran at plane width 32. A wgpu device of another width compiles the
  same kernels for its width (8, 16, 32 or 64). **A request to the maintainer:** could the tier-(b) tests and
  `gpu_slices_equal_cpu` be run on the RX 9070 XT (64-lane subgroups, Vulkan)?
  `cargo test --release -p nice_common --features cubecl-spirv,midout-box-tests --lib -- --ignored
  --test-threads 1 cubecl_midout_ gpu_slices_equal_cpu`

### Not in this PR

Whole fields, groups of slices, the sampled CPU check and the fault tests; the audit tests; parents shared
across digit 8; kernel lint steps; timing stops and the benches. No user-visible change, so no changelog line.
`detailed` and `niceonly` are untouched.
