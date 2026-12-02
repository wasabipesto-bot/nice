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

All on one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- The lint step as the workflow at this commit writes it. A `--features cubecl` (WGSL) test binary ran the two
  `wgsl_dump_for_lint` tests the step names (both passed) on the RTX 3060 through Vulkan at plane width 32, so the
  forced widths were 64 only. Then the step's own `wgsl-lint.py` command, read out of the workflow, ran on the
  log: ⟨v2w06b: shaders⟩ shaders, every `--require` and `--require-present` found, ⟨v2w06b⟩ flagged sites. CI
  runs the step on lavapipe, which was not run here.
- CPU and lint:
  - `just lint` is clean;
  - `cargo test --release` (default members: `nice_client`, `nice_common`) passes ⟨v2b06b: test⟩ tests;
  - `cargo test --release -p nice_common --features gpu --lib` passes ⟨v2b06b: gputest⟩ tests;
  - `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`.

  The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs this lint step and the ignored device tests on lavapipe, and the
  device tests on Metal; it has not run on this branch yet.
- Not yet run at 64 lanes (the step compiles the kernels for width 64 but runs them at 32).

### Not in this PR

The wide path's kernels and their lint lines (with base 65, later in the series); timing stops and the bench. No user-visible change, so no changelog line. `detailed` and `niceonly` are untouched.
