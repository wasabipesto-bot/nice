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

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- Device tests on the RTX 3060 (run `p5d04`, on this branch; test binaries built with `cubecl-cuda,midout-box-tests` and `cubecl-spirv,midout-box-tests`), each passing through CUDA and through Vulkan: `cubecl_midout_slice_part_equals_cpu` and `cubecl_midout_check_rebuilds_the_survivors` (77 s CUDA, 74 s Vulkan, for the two), and `gpu_slices_equal_cpu` (42 s CUDA, 39 s Vulkan): the whole slice 712012851 on the device, every count equal to the CPU reference's (tops 238,813, survivors 11,768,560, checked 337,904). Every test binary exited 0.
- CPU and lint (run `p5b04`, on this branch): `just lint` passes; `cargo test --release` (default members: `nice_client`, `nice_common`): 261 passed, 0 failed, 9 ignored in 6 binaries; `cargo test --release -p nice_common --features gpu --lib`: 293 passed, 0 failed, 68 ignored; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`; clippy `-D warnings` on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with `cubecl-spirv` is clean. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; on this branch both jobs passed (run 47056233172 on the fork, 2026-12-03).
- At 64 lanes, on an AMD RX 9070 XT (Mesa RADV 26.1.6, Vulkan through wgpu, SPIR-V; every log reports plane
  width 64), 2026-12-03. These runs were made with the series' final tree, not on this branch's commit; the two
  tests are this branch's, and the final tree's `gpu_slices_equal_cpu` adds only the next branch's
  `MIDOUT_SHARE8` switch, left off here. `gpu_slices_equal_cpu` on slices 712012851, 270093339, 116403413, 0 and
  1073741823, every count equal to the CPU reference's (42 s), and `cubecl_midout_check_rebuilds_the_survivors`
  (1 s) pass; both test binaries exited 0. `cubecl_midout_slice_part_equals_cpu` was not run there.

### Not in this PR

Whole fields, groups of slices, the sampled CPU check and the fault tests; the audit tests; parents shared
across digit 8; kernel lint steps; timing stops and the benches. No user-visible change, so no changelog line.
`detailed` and `niceonly` are untouched.
