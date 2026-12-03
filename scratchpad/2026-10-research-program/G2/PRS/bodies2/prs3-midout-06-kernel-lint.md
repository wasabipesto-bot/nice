## midout: lint the base-64 kernels' WGSL in CI

Sixth of the middle-out series (stacked on whole fields). This pull request puts the base-64 device path's
kernels under CI's Apple-division lint.

### What it changes

- `midout::gpu::tests::wgsl_dump_for_lint` (ignored; does nothing unless `CUBECL_DEBUG_LOG` is set). It runs one
  slice's first batch of 4 classes, compiled for the device's plane width and for widths 32 and 64 (compile-only
  where the device's width differs). It covers the parents with and without the shared depth-8 list, tops on the
  device and on the host, each prefilter form, and production's check. Production's kernels are compiled at every
  width, and the split-fault emulation build at the device's width. The test checks nothing itself: CubeCL logs
  the WGSL.
- `gpu-parity.yml`: the lint step runs this test beside `cubecl_backend`'s dump (`--test-threads 1`), and
  requires each middle-out kernel by name and comptime values (for example `G2Kernel:w=64:emul=false`). Kernels
  with no constant division today are required only to be present (`--require-present`).
- `scripts/wgsl-lint.py`: reads a kernel's comptime values from its block header (`KERNEL[@BASE][:FIELD=VALUE]…`)
  and takes `--require-present`.

### How it was tested

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- Device tests on the RTX 3060 (run `p5d06`, on this branch; test binaries built with `cubecl-cuda,midout-box-tests` and `cubecl-spirv,midout-box-tests`): `cubecl_midout_slice_part_equals_cpu`, `cubecl_midout_shared_parents_slice_part_equals_cpu`, `cubecl_midout_check_rebuilds_the_survivors` and `cubecl_midout_faults_are_loud` pass through CUDA (112 s for the four) and Vulkan (107 s); `gpu_slices_equal_cpu` passes through CUDA (36 s) and Vulkan (35 s).
- The workflow's WGSL lint step as written on this branch (run `p5w06`): the `wgsl_dump_for_lint` tests it names on the RTX 3060 through Vulkan, then its own `wgsl-lint.py` command, on this branch: the two dump tests pass; the lint reads 41 shaders, every kernel the step requires is among them (exit 0), and it flags 0 sites. (This machine runs the dumps through Vulkan on the card, where CI uses lavapipe.)
- CPU and lint (run `p5b06`, on this branch): `just lint` passes; `cargo test --release` (default members: `nice_client`, `nice_common`): 261 passed, 0 failed, 9 ignored in 6 binaries; `cargo test --release -p nice_common --features gpu --lib`: 294 passed, 0 failed, 71 ignored; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`; clippy `-D warnings` on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with `cubecl-spirv` is clean. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; on this branch both jobs passed (run 47060183640 on the fork, 2026-12-03).
- At 64 lanes: `wgsl_dump_for_lint` was not run on a 64-lane device. The device tests this branch carries are the
  previous branch's; that description gives their run at 64 lanes.

### Not in this PR

The wide path's kernels and their lint lines (with base 65, later in the series); timing stops and the bench. No user-visible change, so no changelog line. `detailed` and `niceonly` are untouched.
